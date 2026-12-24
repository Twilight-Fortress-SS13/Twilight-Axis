"""Publish a single live BYOND status message using the existing Discord bot."""

import argparse
import hashlib
import json
import os
import socket
import struct
import sys
import tempfile
import time
from pathlib import Path
from urllib.error import HTTPError, URLError
from urllib.parse import parse_qs
from urllib.request import Request, urlopen


class DiscordError(Exception):
    def __init__(self, status, code):
        self.status = status
        self.code = code
        super().__init__(f"Discord HTTP {status}, API code {code}")


def query_status(host, port):
    # BYOND Topic requests and replies use a two-byte signature and length.
    query = b"\x00" * 5 + b"?status\x00"
    with socket.create_connection((host, port), timeout=5) as connection:
        connection.sendall(b"\x00\x83" + struct.pack(">H", len(query)) + query)
        with connection.makefile("rb") as response:
            header = response.read(4)
            if len(header) != 4 or header[:2] != b"\x00\x83":
                raise ValueError("Invalid BYOND reply header")
            size = struct.unpack(">H", header[2:])[0]
            payload = response.read(size)

    if len(payload) != size or not payload.startswith(b"\x06") or not payload.endswith(b"\x00"):
        raise ValueError("Invalid BYOND status reply")
    parsed = parse_qs(payload[1:-1].decode("utf-8").replace(";", "&"))
    status = {key: values[0] for key, values in parsed.items()}
    for key in ("map_name", "players", "gamestate", "round_duration"):
        if key not in status:
            raise ValueError(f"Missing BYOND status field: {key}")
    return status


def format_duration(seconds):
    hours, remainder = divmod(max(0, seconds), 3600)
    minutes, seconds = divmod(remainder, 60)
    return f"{hours:02d}:{minutes:02d}:{seconds:02d}"


def render_status(status, title):
    if status:
        state = int(status["gamestate"])
        duration = format_duration(int(status["round_duration"])) if state >= 3 else "—"
        round_id = status.get("round_id")
        round_label = f"#{round_id}" if round_id and round_id != "0" else "—"
        details = (
            f"Карта: {status['map_name']}\n"
            f"Игроков: {int(status['players'])}\n"
            f"Раунд: {round_label}\n"
            f"Длительность: {duration}"
        )
        if state < 3:
            details += "\nСостояние: ожидание начала раунда"
        elif state == 4:
            details += "\nСостояние: завершение раунда"
    else:
        details = "Карта: —\nИгроков: —\nРаунд: —\nДлительность: —"
    return f"**{title}**\n\n{details}\n\nОбновлено: <t:{int(time.time())}:R>"


def discord_request(token, method, path, body):
    request = Request(
        "https://discord.com/api/v10" + path,
        data=json.dumps(body).encode("utf-8") if body is not None else None,
        headers={
            "Authorization": f"Bot {token}",
            "Content-Type": "application/json",
            "User-Agent": "DiscordBot (https://github.com/ghostezlarin/NewDawn-Twilight, 1.0)",
        },
        method=method,
    )
    try:
        with urlopen(request, timeout=10) as response:
            return json.load(response)
    except HTTPError as error:
        try:
            code = json.load(error).get("code")
        except (ValueError, OSError):
            code = None
        raise DiscordError(error.code, code) from None


def save_message_id(path, channel_id, message_id):
    # Replace the state atomically so an interrupted update cannot corrupt it.
    with tempfile.NamedTemporaryFile(
        mode="w", encoding="utf-8", dir=path.parent, delete=False
    ) as temporary:
        json.dump({"channel_id": channel_id, "message_id": message_id}, temporary)
        temp_path = Path(temporary.name)
    try:
        os.replace(temp_path, path)
    finally:
        temp_path.unlink(missing_ok=True)


def publish_status(token, channel_id, state_path, content):
    state = json.loads(state_path.read_text(encoding="utf-8")) if state_path.exists() else {}
    message_id = state.get("message_id") if state.get("channel_id") == channel_id else None
    path = f"/channels/{channel_id}/messages"
    body = {"content": content, "allowed_mentions": {"parse": []}}

    if message_id:
        try:
            discord_request(token, "PATCH", f"{path}/{message_id}", body)
            return message_id
        except DiscordError as error:
            if error.status != 404 or error.code != 10008:
                raise

    # Discord deduplicates recent creation retries with the same nonce.
    nonce = hashlib.sha256(f"{channel_id}:{message_id or 'initial'}".encode()).hexdigest()[:24]
    result = discord_request(token, "POST", path, {**body, "nonce": nonce, "enforce_nonce": True})
    message_id = result["id"]
    save_message_id(state_path, channel_id, message_id)
    return message_id


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--host", default=os.getenv("BYOND_STATUS_HOST", "127.0.0.1"))
    parser.add_argument("--port", type=int, default=os.getenv("BYOND_STATUS_PORT", "1340"))
    parser.add_argument("--channel-id", default=os.getenv("DISCORD_STATUS_CHANNEL_ID"))
    parser.add_argument("--token-file", type=Path)
    parser.add_argument("--state", type=Path)
    parser.add_argument("--dry-run", action="store_true", help="Only query and print the game status")
    args = parser.parse_args()
    if not args.dry_run and (not args.channel_id or not args.channel_id.isdecimal()
                             or not args.token_file or not args.state):
        parser.error("A numeric channel ID, token file and state file are required")

    try:
        status = query_status(args.host, args.port)
        content = render_status(status, "🟢 New Dawn — Online")
    except ConnectionRefusedError:
        content = render_status(None, "🔴 New Dawn — Offline")
    except (OSError, ValueError) as error:
        print(f"BYOND status unavailable: {error}", file=sys.stderr)
        content = render_status(None, "⚪ New Dawn — Нет ответа")

    if args.dry_run:
        print(content)
        return
    try:
        token = args.token_file.read_text(encoding="utf-8").strip()
        if not token:
            raise ValueError("Empty Discord token file")
        message_id = publish_status(token, args.channel_id, args.state, content)
        print(f"Updated Discord status message {message_id}")
    except (DiscordError, URLError, OSError, ValueError, KeyError) as error:
        print(f"Discord status update failed: {error}", file=sys.stderr)
        sys.exit(1)


if __name__ == "__main__":
    main()
