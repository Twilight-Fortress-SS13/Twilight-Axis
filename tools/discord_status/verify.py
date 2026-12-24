"""Forward only Discord account-link challenges from one channel to the local game."""

import logging
import os
from pathlib import Path
import re
import socket
import struct
import time
from urllib.error import URLError
from urllib.parse import urlencode

from status import DiscordError, discord_request


def challenge(message, channel):
    author = message.get("author", {})
    if (message.get("channel_id") != channel or message.get("type") != 0
            or author.get("bot") or "webhook_id" in message
            or not re.fullmatch(r"[1-9][0-9]{16,19}", author.get("id", ""))):
        return
    match = re.fullmatch(r"!verify ([0-9a-f]{16})",
                         message.get("content", "").strip().lower())
    if match:
        return {"nd_verify": match[1], "author": author["id"]}


def verify(fields, port, secret):
    query = b"\x00" * 5 + b"?" + urlencode({**fields, "secret": secret}).encode("ascii") + b"\x00"
    with socket.create_connection(("127.0.0.1", port), timeout=8) as sock:
        sock.sendall(b"\x00\x83" + struct.pack(">H", len(query)) + query)
        with sock.makefile("rb") as stream:
            header = stream.read(4)
            if len(header) != 4 or header[:2] != b"\x00\x83":
                raise ValueError("Invalid BYOND header")
            size = struct.unpack(">H", header[2:])[0]
            if not 2 <= size <= 64:
                raise ValueError("Invalid response size")
            payload = stream.read(size)
            if len(payload) != size or payload[:1] != b"\x06" or payload[-1:] != b"\x00":
                raise ValueError("Invalid BYOND reply")
            return payload[1:-1]


def main():
    channel = os.environ["DISCORD_VERIFY_CHANNEL_ID"]
    port = int(os.getenv("BYOND_STATUS_PORT", "1340"))
    creds = Path(os.environ["CREDENTIALS_DIRECTORY"])
    token = (creds / "discord-token").read_text().strip()
    secret = (creds / "verify-key").read_text().strip()
    if not re.fullmatch(r"[0-9]{17,20}", channel) or not token or not re.fullmatch(r"[0-9a-f]{64}", secret):
        raise ValueError("Invalid verification configuration")
    path = f"/channels/{channel}/messages"
    # Ignore old posts on startup. Discord snowflakes remain strings outside Python.
    cursor = max(0, (int(time.time() * 1000) - 1420070400000) << 22)
    while True:
        try:
            messages = discord_request(token, "GET", f"{path}?after={cursor}&limit=50", None)
            for message in sorted(messages, key=lambda item: int(item["id"])):
                cursor = max(cursor, int(message["id"]))
                fields = challenge(message, channel)
                if not fields:
                    continue
                result = verify(fields, port, secret)
                reply = {
                    b"linked": "Привязка подтверждена.",
                    b"invalid": "Проверь Discord ID и код. Запрос действует 5 минут.",
                }.get(result, "Привязка недоступна. Обратись к администрации.")
                discord_request(token, "POST", path, {
                    "content": reply, "allowed_mentions": {"parse": [], "replied_user": False},
                    "message_reference": {"message_id": message["id"], "fail_if_not_exists": False},
                })
        except (DiscordError, URLError, OSError, ValueError, KeyError) as error:
            logging.warning("Discord verification unavailable (%s)", type(error).__name__)
            time.sleep(20)
        time.sleep(5)


if __name__ == "__main__":
    main()
