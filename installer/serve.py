"""Local test server for the installer (not deployed).

  python serve.py --release <folder with renut.nro and deko3d_shaders.bin(.idx)> [--game <extracted disc folder>]

Serves the page on http://localhost:8642/, release/<file> from --release, and with --game the folder's files under
test/ with byte ranges (open http://localhost:8642/?test to use it as the chosen game).
"""
import argparse, functools, http.server, json, os, re

ap = argparse.ArgumentParser()
ap.add_argument('--release', required=True)
ap.add_argument('--game')
ap.add_argument('--iso', help='a disc image served as test/iso (open ?test=iso)')
ap.add_argument('--dll', help='a Lossless.dll served as test/dll')
ap.add_argument('--out', help='folder for zips posted by a test page')
ap.add_argument('--port', type=int, default=8642)
args = ap.parse_args()
HERE = os.path.dirname(os.path.abspath(__file__))


def game_list():
    out = []
    for root, _, names in os.walk(args.game):
        for n in sorted(names):
            full = os.path.join(root, n)
            rel = os.path.relpath(full, args.game).replace(os.sep, '/')
            out.append({'path': rel, 'size': os.path.getsize(full), 'url': './test/files/' + rel})
    return out


class Handler(http.server.SimpleHTTPRequestHandler):
    protocol_version = 'HTTP/1.1'

    def log_message(self, *a):
        pass

    def send_file(self, path):
        size = os.path.getsize(path)
        m = re.match(r'bytes=(\d+)-(\d*)', self.headers.get('Range', ''))
        start, end = (int(m.group(1)), int(m.group(2) or size - 1)) if m else (0, size - 1)
        self.send_response(206 if m else 200)
        self.send_header('Content-Length', str(end - start + 1))
        self.send_header('Content-Type', 'application/octet-stream')
        if m:
            self.send_header('Content-Range', f'bytes {start}-{end}/{size}')
        self.end_headers()
        with open(path, 'rb') as f:
            f.seek(start)
            left = end - start + 1
            while left:
                chunk = f.read(min(left, 1 << 20))
                self.wfile.write(chunk)
                left -= len(chunk)

    def do_GET(self):
        path = self.path.split('?')[0]
        if path.startswith('/release/') and not path.endswith('.json'):
            return self.send_file(os.path.join(args.release, os.path.basename(path)))
        if args.iso and path == '/test/iso.json':
            body = json.dumps({'name': os.path.basename(args.iso), 'size': os.path.getsize(args.iso)}).encode()
            self.send_response(200)
            self.send_header('Content-Type', 'application/json')
            self.send_header('Content-Length', str(len(body)))
            self.end_headers()
            return self.wfile.write(body)
        if args.dll and path == '/test/dll':
            return self.send_file(args.dll)
        if args.iso and path == '/test/iso':
            return self.send_file(args.iso)
        if args.game and path == '/test/list.json':
            body = json.dumps(game_list()).encode()
            self.send_response(200)
            self.send_header('Content-Type', 'application/json')
            self.send_header('Content-Length', str(len(body)))
            self.end_headers()
            return self.wfile.write(body)
        if args.game and path.startswith('/test/files/'):
            return self.send_file(os.path.join(args.game, path[len('/test/files/'):]))
        return super().do_GET()

    def do_POST(self):
        # /test/out?name=<file>&append=1: the chunks of a zip made by a test, written to --out (verified with zipfile)
        from urllib.parse import parse_qs, urlparse
        if not args.out or not self.path.startswith('/test/out'):
            self.send_response(404)
            self.send_header('Content-Length', '0')
            self.end_headers()
            return
        q = parse_qs(urlparse(self.path).query)
        dest = os.path.join(args.out, os.path.basename(q['name'][0]))
        n = int(self.headers['Content-Length'])
        with open(dest, 'ab' if q.get('append') else 'wb') as f:
            while n:
                chunk = self.rfile.read(min(n, 1 << 20))
                f.write(chunk)
                n -= len(chunk)
        self.send_response(204)
        self.send_header('Content-Length', '0')
        self.end_headers()


Handler.extensions_map['.js'] = 'text/javascript'
http.server.ThreadingHTTPServer.request_queue_size = 64
http.server.ThreadingHTTPServer(('127.0.0.1', args.port), functools.partial(Handler, directory=HERE)).serve_forever()
