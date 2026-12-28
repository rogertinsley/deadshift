from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path

class Game(BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path.split('?')[0] not in ('/', '/index.html'):
            return self.send_error(404)
        data = Path('Dead Shift.html').read_bytes()
        self.send_response(200)
        self.send_header('Content-Type', 'text/html; charset=utf-8')
        self.send_header('Content-Length', str(len(data)))
        self.send_header('Cache-Control', 'no-store')
        self.end_headers()
        self.wfile.write(data)

ThreadingHTTPServer(('0.0.0.0', 8787), Game).serve_forever()
