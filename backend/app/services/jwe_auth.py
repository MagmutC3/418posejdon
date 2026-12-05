from __future__ import annotations

import hashlib
import hmac
import json
import os
import time
import uuid
from dataclasses import dataclass

from joserfc import jwe
from joserfc.jwk import OctKey


@dataclass(frozen=True)
class JweClaims:
    sub: str
    email: str
    display_name: str
    token_type: str  # "access" or "refresh"
    iat: int
    exp: int
    jti: str


class JweAuthError(ValueError):
    """Raised when a JWE token cannot be decrypted, is expired, or has an invalid type."""


def hash_password(password: str) -> str:
    """Hashes a password using scrypt with a 16-byte random salt."""
    salt = os.urandom(16)
    dk = hashlib.scrypt(password.encode("utf-8"), salt=salt, n=2**14, r=8, p=1, dklen=32)
    return f"scrypt${salt.hex()}${dk.hex()}"


def verify_password(password: str, stored_hash: str) -> bool:
    """Verifies a plaintext password against a stored scrypt hash in constant time."""
    try:
        scheme, salt_hex, dk_hex = stored_hash.split("$", 2)
        if scheme != "scrypt":
            return False
        salt = bytes.fromhex(salt_hex)
        expected = bytes.fromhex(dk_hex)
        actual = hashlib.scrypt(password.encode("utf-8"), salt=salt, n=2**14, r=8, p=1, dklen=32)
        return hmac.compare_digest(actual, expected)
    except Exception:
        return False


class JweTokenService:
    """
    RFC 7516 JSON Web Encryption (JWE) token issuer and verifier.
    Uses AES-256 Key Wrap (`A256KW`) + AES-256-GCM authenticated content encryption (`A256GCM`),
    keeping user claims fully encrypted in transit and at rest on mobile clients.
    """

    def __init__(
        self,
        secret: str,
        access_ttl_minutes: int = 60,
        refresh_ttl_days: int = 30,
    ) -> None:
        derived_key = hashlib.sha256(secret.encode("utf-8")).digest()
        self._key = OctKey.import_key(derived_key)
        self._access_ttl_sec = access_ttl_minutes * 60
        self._refresh_ttl_sec = refresh_ttl_days * 86400

    def create_token_pair(
        self,
        user_id: str,
        email: str,
        display_name: str,
    ) -> tuple[str, str, int]:
        """Returns `(access_jwe, refresh_jwe, expires_in_seconds)`."""
        access = self._encrypt_token(
            user_id=user_id,
            email=email,
            display_name=display_name,
            token_type="access",
            ttl_seconds=self._access_ttl_sec,
        )
        refresh = self._encrypt_token(
            user_id=user_id,
            email=email,
            display_name=display_name,
            token_type="refresh",
            ttl_seconds=self._refresh_ttl_sec,
        )
        return access, refresh, self._access_ttl_sec

    def _encrypt_token(
        self,
        user_id: str,
        email: str,
        display_name: str,
        token_type: str,
        ttl_seconds: int,
    ) -> str:
        now = int(time.time())
        payload = {
            "sub": user_id,
            "email": email,
            "name": display_name,
            "typ": token_type,
            "iat": now,
            "exp": now + ttl_seconds,
            "jti": uuid.uuid4().hex,
        }
        protected = {"alg": "A256KW", "enc": "A256GCM", "cty": "JWT"}
        return jwe.encrypt_compact(
            protected,
            json.dumps(payload, separators=(",", ":")).encode("utf-8"),
            self._key,
        )

    def decrypt_and_verify(
        self,
        token: str,
        expected_type: str = "access",
    ) -> JweClaims:
        try:
            obj = jwe.decrypt_compact(token, self._key)
            if obj.plaintext is None:
                raise JweAuthError("Pusty ładunek tokena JWE.")
            data = json.loads(obj.plaintext.decode("utf-8"))
        except JweAuthError:
            raise
        except Exception as exc:
            raise JweAuthError("Nieprawidłowy lub uszkodzony token JWE.") from exc

        now = int(time.time())
        exp = int(data.get("exp", 0))
        if exp <= now:
            raise JweAuthError("Token JWE wygasł — odśwież sesję.")

        token_type = str(data.get("typ", ""))
        if token_type != expected_type:
            raise JweAuthError(f"Nieprawidłowy typ tokena JWE (oczekiwano '{expected_type}').")

        return JweClaims(
            sub=str(data["sub"]),
            email=str(data["email"]),
            display_name=str(data.get("name", "")),
            token_type=token_type,
            iat=int(data.get("iat", now)),
            exp=exp,
            jti=str(data.get("jti", "")),
        )
