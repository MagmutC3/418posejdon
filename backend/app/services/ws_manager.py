from __future__ import annotations

from collections import defaultdict

from fastapi import WebSocket

from ..schemas import VideoEventLog


class TankWebSocketManager:
    """Manages active 24/7 WebSocket subscribers grouped by aquariumId."""

    def __init__(self) -> None:
        self._connections: dict[str, set[WebSocket]] = defaultdict(set)

    @property
    def total_connections(self) -> int:
        return sum(len(sockets) for sockets in self._connections.values())

    async def connect(self, tank_id: str, websocket: WebSocket) -> None:
        await websocket.accept()
        self._connections[tank_id].add(websocket)

    def disconnect(self, tank_id: str, websocket: WebSocket) -> None:
        sockets = self._connections.get(tank_id)
        if sockets is not None:
            sockets.discard(websocket)
            if not sockets:
                self._connections.pop(tank_id, None)

    async def broadcast_event(self, event: VideoEventLog) -> None:
        sockets = list(self._connections.get(event.aquariumId, ()))
        if not sockets:
            return
        payload = event.model_dump(mode="json")
        dead: list[WebSocket] = []
        for ws in sockets:
            try:
                await ws.send_json(payload)
            except Exception:
                dead.append(ws)
        for ws in dead:
            self.disconnect(event.aquariumId, ws)
