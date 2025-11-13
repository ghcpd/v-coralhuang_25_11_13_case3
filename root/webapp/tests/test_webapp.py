import os
import time
import requests
import pytest

ROOT = os.path.dirname(os.path.dirname(__file__))
INDEX = os.path.join(ROOT, 'index.html')


def test_index_exists():
    assert os.path.exists(INDEX), 'index.html should exist in webapp root'


def test_index_contains_sections():
    with open(INDEX,'r',encoding='utf-8') as f:
        html = f.read()
    assert '<section class="hero"' in html or '<section id="hero"' in html, 'Hero section missing'
    assert 'class="feature-card"' in html, 'Feature cards missing'
    assert 'class="cta"' in html, 'CTA button missing'


@pytest.mark.network
def test_http_server_running():
    url = 'http://127.0.0.1:3000'
    # allow some time for server to boot in CI
    for _ in range(10):
        try:
            r = requests.get(url, timeout=1)
            break
        except Exception:
            time.sleep(0.5)
    else:
        pytest.fail('Server did not respond on http://127.0.0.1:3000')
    assert r.status_code == 200
    assert 'Build better products faster' in r.text or 'Features' in r.text
