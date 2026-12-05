from __future__ import annotations

import base64
import json
import logging
import time
from pathlib import Path
from typing import Any

import httpx
from cryptography.hazmat.primitives import hashes, serialization
from cryptography.hazmat.primitives.asymmetric import padding

from ..config import Settings
from ..schemas import DeviceTokenRecord, FcmDispatchReport, VideoEventLog

logger = logging.getLogger("aquasense.fcm")

FCM_SCOPE = "https://www.googleapis.com/auth/firebase.messaging"


def _b64url(data: bytes) -> str:
    return base64.urlsafe_b64encode(data).rstrip(b"=").decode("ascii")


class GoogleFcmService:
    """
    Production Google Firebase Cloud Messaging (FCM HTTP v1 API) client.
    - Signs OAuth2 Service Account JWTs (RS256) and exchanges them at `https://oauth2.googleapis.com/token`.
    - Sends platform-tuned Android (high-priority channel) & iOS APNs (`time-sensitive`) payloads
      to `POST https://fcm.googleapis.com/v1/projects/{project_id}/messages:send`.
    - Supports clean `dryRun` payload preview mode when Google Service Account credentials are not configured yet.
    """

    def __init__(
        self,
        settings: Settings,
        http_client: httpx.AsyncClient | None = None,
    ) -> None:
        self._settings = settings
        self._http_client = http_client
        self._cached_access_token: str | None = None
        self._token_expires_at: float = 0.0
        self._service_account: dict[str, Any] | None = self._load_service_account()

    def _load_service_account(self) -> dict[str, Any] | None:
        if self._settings.fcm_service_account_json.strip():
            try:
                return json.loads(self._settings.fcm_service_account_json)
            except Exception as exc:
                logger.warning("Invalid AQUASENSE_FCM_SERVICE_ACCOUNT_JSON: %s", exc)
        if self._settings.fcm_service_account_json_path.strip():
            path = Path(self._settings.fcm_service_account_json_path)
            if path.exists():
                try:
                    return json.loads(path.read_text(encoding="utf-8"))
                except Exception as exc:
                    logger.warning("Failed reading FCM service account file: %s", exc)
        return None

    @property
    def project_id(self) -> str:
        if self._settings.fcm_project_id:
            return self._settings.fcm_project_id
        if self._service_account and self._service_account.get("project_id"):
            return str(self._service_account["project_id"])
        return ""

    @property
    def is_configured(self) -> bool:
        return bool(
            self.project_id
            and self._service_account
            and self._service_account.get("client_email")
            and self._service_account.get("private_key")
        )

    def build_fcm_v1_payload(
        self,
        *,
        device_token: str,
        title: str,
        body: str,
        severity: str,
        aquarium_id: str,
        deep_link_route: str,
        event_id: str = "",
    ) -> dict[str, Any]:
        """Builds an exact Google FCM HTTP v1 `messages:send` JSON request payload."""
        channel_id = {
            "critical": "aquasense_critical",
            "warning": "aquasense_warning",
        }.get(severity, "aquasense_info")

        ios_interruption = "time-sensitive" if severity == "critical" else "active"
        android_priority = "HIGH" if severity in ("critical", "warning") else "NORMAL"

        return {
            "message": {
                "token": device_token,
                "notification": {
                    "title": title,
                    "body": body,
                },
                "data": {
                    "aquariumId": aquarium_id,
                    "eventId": event_id,
                    "severity": severity,
                    "deepLinkRoute": deep_link_route,
                },
                "android": {
                    "priority": android_priority,
                    "notification": {
                        "channel_id": channel_id,
                        "sound": "default",
                        "click_action": "FLUTTER_NOTIFICATION_CLICK",
                    },
                },
                "apns": {
                    "headers": {
                        "apns-priority": "10" if severity == "critical" else "5",
                        "apns-push-type": "alert",
                    },
                    "payload": {
                        "aps": {
                            "alert": {
                                "title": title,
                                "body": body,
                            },
                            "sound": "default",
                            "badge": 1,
                            "interruption-level": ios_interruption,
                        }
                    },
                },
            }
        }

    def _build_signed_oauth_jwt(self) -> str:
        assert self._service_account is not None
        now = int(time.time())
        header = {"alg": "RS256", "typ": "JWT"}
        claims = {
            "iss": self._service_account["client_email"],
            "scope": FCM_SCOPE,
            "aud": self._settings.fcm_oauth_token_url,
            "iat": now,
            "exp": now + 3600,
        }
        signing_input = (
            f"{_b64url(json.dumps(header, separators=(',', ':')).encode())}."
            f"{_b64url(json.dumps(claims, separators=(',', ':')).encode())}"
        )
        private_key = serialization.load_pem_private_key(
            self._service_account["private_key"].encode("utf-8"),
            password=None,
        )
        signature = private_key.sign(
            signing_input.encode("ascii"),
            padding.PKCS1v15(),
            hashes.SHA256(),
        )
        return f"{signing_input}.{_b64url(signature)}"

    async def _get_oauth_access_token(self, client: httpx.AsyncClient) -> str:
        now = time.time()
        if self._cached_access_token and now < self._token_expires_at - 60:
            return self._cached_access_token

        assertion = self._build_signed_oauth_jwt()
        resp = await client.post(
            self._settings.fcm_oauth_token_url,
            data={
                "grant_type": "urn:ietf:params:oauth:grant-type:jwt-bearer",
                "assertion": assertion,
            },
        )
        resp.raise_for_status()
        body = resp.json()
        self._cached_access_token = str(body["access_token"])
        self._token_expires_at = now + int(body.get("expires_in", 3600))
        return self._cached_access_token

    async def send_to_devices(
        self,
        *,
        devices: list[DeviceTokenRecord],
        title: str,
        body: str,
        severity: str,
        aquarium_id: str,
        deep_link_route: str,
        event_id: str = "",
    ) -> FcmDispatchReport:
        endpoint = (
            f"{self._settings.fcm_api_base_url.rstrip('/')}"
            f"/v1/projects/{self.project_id or '<FCM_PROJECT_ID>'}/messages:send"
        )

        if not devices:
            return FcmDispatchReport(
                endpoint=endpoint,
                configured=self.is_configured,
                dryRun=not self.is_configured,
                attempted=0,
                sent=0,
                failed=0,
            )

        payloads = [
            self.build_fcm_v1_payload(
                device_token=d.token,
                title=title,
                body=body,
                severity=severity,
                aquarium_id=aquarium_id,
                deep_link_route=deep_link_route,
                event_id=event_id,
            )
            for d in devices
        ]

        if not self.is_configured:
            return FcmDispatchReport(
                endpoint=endpoint,
                configured=False,
                dryRun=True,
                attempted=len(payloads),
                sent=0,
                failed=0,
                samplePayload=payloads[0],
            )

        sent = 0
        failed = 0
        errors: list[str] = []

        owns_client = self._http_client is None
        client = self._http_client or httpx.AsyncClient(timeout=10.0)
        try:
            access_token = await self._get_oauth_access_token(client)
            headers = {
                "Authorization": f"Bearer {access_token}",
                "Content-Type": "application/json; charset=UTF-8",
            }
            for payload in payloads:
                try:
                    resp = await client.post(endpoint, headers=headers, json=payload)
                    if 200 <= resp.status_code < 300:
                        sent += 1
                    else:
                        failed += 1
                        errors.append(f"HTTP {resp.status_code}: {resp.text[:160]}")
                except Exception as exc:
                    failed += 1
                    errors.append(str(exc))
        finally:
            if owns_client:
                await client.aclose()

        return FcmDispatchReport(
            endpoint=endpoint,
            configured=True,
            dryRun=False,
            attempted=len(payloads),
            sent=sent,
            failed=failed,
            errors=errors,
            samplePayload=payloads[0],
        )

    async def dispatch_event_alert(
        self,
        event: VideoEventLog,
        devices: list[DeviceTokenRecord],
    ) -> FcmDispatchReport | None:
        if event.severity == "info":
            return None
        route = "/advisor" if event.eventType == "diseaseSuspected" else "/video"
        return await self.send_to_devices(
            devices=devices,
            title=event.titlePl,
            body=event.summaryPl,
            severity=event.severity,
            aquarium_id=event.aquariumId,
            deep_link_route=route,
            event_id=event.id,
        )
