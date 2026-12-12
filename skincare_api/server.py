"""Local skincare demo API. Gemini receives a fixed request without user data."""
import json
import os
from http.server import BaseHTTPRequestHandler, HTTPServer
from urllib.error import HTTPError, URLError
from urllib.request import Request, urlopen

MODEL = 'gemini-3.5-flash-lite'
PROFILES = ('dry', 'oily', 'combination', 'normal', 'sensitive', 'unsure')
OPTIONS = {
    'cleanser': ('gentle_gel', 'gentle_cream'),
    'moisturizer': ('light_lotion', 'cream'),
    'sunscreen': ('light_sunscreen', 'cream_sunscreen'),
}
PLAN_SCHEMA = {
    'type': 'object',
    'properties': {
        field: {'type': 'string', 'enum': list(options)}
        for field, options in OPTIONS.items()
    },
    'required': list(OPTIONS),
}
SCHEMA = {
    'type': 'object',
    'properties': dict.fromkeys(PROFILES, PLAN_SCHEMA),
    'required': list(PROFILES),
}
PLAN_LIBRARY = None


def validate_library(library):
    if not isinstance(library, dict) or set(library) != set(PROFILES):
        raise ValueError('Unexpected profiles')
    for plan in library.values():
        if not isinstance(plan, dict) or set(plan) != set(OPTIONS):
            raise ValueError('Unexpected plan structure')
        if any(plan[field] not in options for field, options in OPTIONS.items()):
            raise ValueError('Unknown product option')
    return library


def generate_library(key):
    prompt = (
        'For an educational cosmetic-skincare demo, select one product type '
        'per category for each of six fictional skin profiles. Prefer light '
        'textures for oily skin and cream textures for dry skin. The options '
        'are generic product formats. Every cleanser is gentle, every moisturizer '
        'is fragrance-free, and every sunscreen is broad-spectrum SPF 30 or higher. '
        'For sensitive skin choose a simple routine with gentle formats. '
        'Return only the requested schema. Do not add brands or treatments.'
    )
    request = Request(
        f'https://generativelanguage.googleapis.com/v1beta/models/{MODEL}:generateContent',
        data=json.dumps({
            'contents': [{'parts': [{'text': prompt}]}],
            'generationConfig': {
                'responseMimeType': 'application/json',
                'responseJsonSchema': SCHEMA,
                'maxOutputTokens': 2048,
            },
        }).encode(),
        headers={'Content-Type': 'application/json', 'x-goog-api-key': key},
    )
    with urlopen(request, timeout=25) as response:
        result = json.load(response)
    candidate = result['candidates'][0]
    if candidate.get('finishReason') != 'STOP':
        raise ValueError('Incomplete model response')
    payload = ''.join(
        part.get('text', '')
        for part in candidate['content']['parts']
        if not part.get('thought')
    )
    return validate_library(json.loads(payload))


class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        global PLAN_LIBRARY
        if self.path != '/skincare/plans':
            self.send_json(404, {'error': 'Unknown endpoint.'})
            return
        if PLAN_LIBRARY is None:
            key = os.environ.get('GEMINI_API_KEY')
            if not key:
                self.send_json(503, {'error': 'The demo server needs a Gemini API key.'})
                return
            try:
                PLAN_LIBRARY = generate_library(key)
            except HTTPError as error:
                message = {
                    400: 'Gemini rejected the model request.',
                    403: 'Gemini rejected this project or key.',
                    404: 'The configured Gemini model is unavailable.',
                    429: 'The Gemini project has reached its usage limit.',
                }.get(error.code, 'Gemini could not generate plans.')
                self.send_json(503, {'error': message})
                return
            except (URLError, TimeoutError, ValueError, TypeError, KeyError, IndexError):
                self.send_json(502, {'error': 'Could not load a complete plan library.'})
                return
        self.send_json(200, {'model': MODEL, 'plans': PLAN_LIBRARY})

    def send_json(self, status, body):
        encoded = json.dumps(body).encode()
        self.send_response(status)
        self.send_header('Content-Type', 'application/json')
        self.send_header('Content-Length', str(len(encoded)))
        self.send_header('Access-Control-Allow-Origin', '*')
        self.end_headers()
        self.wfile.write(encoded)


if __name__ == '__main__':
    from argparse import ArgumentParser
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('--host', default='127.0.0.1')
    parser.add_argument('--port', type=int, default=8765)
    args = parser.parse_args()
    with HTTPServer((args.host, args.port), Handler) as server:
        print(f'Skincare demo API running on {args.host}:{args.port}', flush=True)
        server.serve_forever()
