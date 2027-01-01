"""A small web page that counts its visits in Redis."""
import os
from http.server import BaseHTTPRequestHandler, HTTPServer

import redis

host = os.environ.get("DB_HOST", "localhost")
db = redis.Redis(host=host, socket_connect_timeout=2)


class Page(BaseHTTPRequestHandler):
    def do_GET(self):
        try:
            count = db.incr("visits")
            code, text = 200, f"Visit number {count}"
        except redis.RedisError as error:
            print("DATABASE:", error, flush=True)
            code, text = 503, "The counter does not answer"
        self.send_response(code)
        self.end_headers()
        self.wfile.write(f"{text}\n".encode())


HTTPServer(("", 8000), Page).serve_forever()
