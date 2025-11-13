import os
import time
import requests

ROOT = os.path.join(os.path.dirname(__file__), '..')
INDEX = os.path.abspath(os.path.join(ROOT, 'index.html'))


def test_index_exists():
    assert os.path.exists(INDEX), "index.html should exist in project root"


def test_index_static_sections():
    with open(INDEX, 'r', encoding='utf-8') as f:
        content = f.read()
    assert 'A modern landing page that converts' in content
    assert 'Built for clarity and speed' in content
    assert 'Start free — no credit card' in content or 'Create a free page' in content


def test_server_returns_200():
    # Try connecting to the local server - allow a brief wait if the server is just starting
    url = 'http://localhost:3000/'
    last_err = None
    for _ in range(5):
        try:
            r = requests.get(url, timeout=2)
            assert r.status_code == 200
            # verify page title
            assert '<title>Modern Landing' in r.text
            return
        except Exception as exc:
            last_err = exc
            time.sleep(0.5)
    raise last_err
