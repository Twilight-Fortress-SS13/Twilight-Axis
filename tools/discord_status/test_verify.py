from unittest import TestCase
from unittest.mock import patch
import io
import struct
from urllib.parse import parse_qs

from verify import challenge, verify


class VerificationTests(TestCase):
    def setUp(self):
        self.message = {
            "type": 0, "channel_id": "22", "author": {"id": "100000000000000001"},
            "content": "!verify 0123456789abcdef",
        }

    def test_only_verification_and_real_author(self):
        fields = challenge(self.message, "22")
        self.assertEqual(fields, {"nd_verify": "0123456789abcdef",
                                  "author": "100000000000000001"})
        self.assertIsNone(challenge(self.message, "23"))
        for override in ({"webhook_id": "123"}, {"author": {"bot": True}},
                         {"author": {"id": "test"}}, {"type": 19},
                         {"content": "!tgs kick test reason"}, {"content": "!verify test"},
                         {"content": self.message["content"] + "&key=other"}):
            self.assertIsNone(challenge({**self.message, **override}, "22"))

    @patch("verify.socket.create_connection")
    def test_loopback_and_framing(self, connect):
        sock = connect.return_value.__enter__.return_value
        sock.makefile.return_value = io.BytesIO(b"\x00\x83\x00\x08\x06linked\x00")
        self.assertEqual(verify(challenge(self.message, "22"), 1340, "a"*64), b"linked")
        connect.assert_called_once_with(("127.0.0.1", 1340), timeout=8)
        packet = sock.sendall.call_args.args[0]
        self.assertEqual(packet[:2], b"\x00\x83")
        self.assertEqual(struct.unpack(">H", packet[2:4])[0], len(packet)-4)
        self.assertEqual(packet[4:10], b"\x00"*5 + b"?")
        self.assertEqual(parse_qs(packet[10:-1].decode("ascii"))["author"], ["100000000000000001"])
        sock.makefile.return_value = io.BytesIO(b"\x00\x83\x00\x08\x06linked")
        with self.assertRaises(ValueError):
            verify(challenge(self.message, "22"), 1340, "a"*64)
