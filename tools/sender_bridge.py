"""Local bridge for Flutter web.

This tiny helper exists for one practical reason:
- PowerShell can POST directly to alarma-api.
- Browsers cannot do the same here because the remote API blocks the web origin.

The bridge receives the JSON from Flutter web on localhost and forwards the same
JSON body to the remote API without changing your alarma app.
"""

from __future__ import annotations

import json
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from urllib.error import HTTPError, URLError
from urllib.request import Request, urlopen


REMOTE_URL = "https://alarma-api.onrender.com/events"
HOST = "127.0.0.1"
PORT = 8787


class SenderBridgeHandler(BaseHTTPRequestHandler):
    """Accepts local browser requests and forwards them to alarma-api."""

    def do_OPTIONS(self) -> None:
        """Answers browser preflight requests with permissive local CORS headers."""
        self.send_response(204)
        self._write_cors_headers()
        self.end_headers()

    def do_POST(self) -> None:
        """Reads the incoming JSON body and forwards it to the remote API."""
        if self.path != "/events":
            self._send_json(404, {"error": "Ruta no soportada"})
            return

        # The browser sends the JSON body length in this header.
        content_length = int(self.headers.get("Content-Length", "0"))

        # We read exactly that many bytes from the local request body.
        raw_body = self.rfile.read(content_length)

        try:
            # We decode and parse the JSON so invalid payloads fail locally with
            # a readable message instead of being forwarded blindly.
            parsed_body = json.loads(raw_body.decode("utf-8"))
        except json.JSONDecodeError as error:
            self._send_json(400, {"error": f"JSON invalido: {error.msg}"})
            return

        # We create a new outbound HTTP request that mirrors your working
        # PowerShell example: POST + application/json + exact JSON body.
        outbound_request = Request(
            REMOTE_URL,
            data=json.dumps(parsed_body).encode("utf-8"),
            headers={"Content-Type": "application/json"},
            method="POST",
        )

        try:
            # The bridge waits for the remote API and then returns the same body
            # and status code back to the Flutter web app.
            with urlopen(outbound_request, timeout=30) as response:
                response_body = response.read().decode("utf-8")
                self._send_raw(response.status, response_body)
        except HTTPError as error:
            response_body = error.read().decode("utf-8", errors="replace")
            self._send_raw(error.code, response_body)
        except URLError as error:
            self._send_json(502, {"error": f"No fue posible alcanzar alarma-api: {error.reason}"})

    def log_message(self, format: str, *args: object) -> None:
        """Keeps the console output concise while still showing each request."""
        print(f"[bridge] {self.address_string()} - {format % args}")

    def _send_json(self, status_code: int, payload: dict[str, object]) -> None:
        """Serializes a Python dictionary as JSON for the browser client."""
        body = json.dumps(payload, ensure_ascii=True)
        self._send_raw(status_code, body, content_type="application/json")

    def _send_raw(
        self,
        status_code: int,
        body: str,
        *,
        content_type: str = "application/json",
    ) -> None:
        """Writes the final response body and local CORS headers."""
        encoded_body = body.encode("utf-8")
        self.send_response(status_code)
        self._write_cors_headers()
        self.send_header("Content-Type", content_type)
        self.send_header("Content-Length", str(len(encoded_body)))
        self.end_headers()
        self.wfile.write(encoded_body)

    def _write_cors_headers(self) -> None:
        """Allows the local browser app to talk to this helper on any port."""
        self.send_header("Access-Control-Allow-Origin", "*")
        self.send_header("Access-Control-Allow-Methods", "POST, OPTIONS")
        self.send_header("Access-Control-Allow-Headers", "Content-Type")


def main() -> None:
    """Starts the local bridge server and keeps it running until Ctrl+C."""
    server = ThreadingHTTPServer((HOST, PORT), SenderBridgeHandler)
    print(f"Sender bridge escuchando en http://{HOST}:{PORT}")
    print(f"Reenviando POST /events hacia {REMOTE_URL}")
    server.serve_forever()


if __name__ == "__main__":
    main()
