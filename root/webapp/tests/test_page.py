from pathlib import Path

import requests
from bs4 import BeautifulSoup

PROJECT_ROOT = Path(__file__).resolve().parents[1]
INDEX_PATH = PROJECT_ROOT / "index.html"


def test_index_file_exists():
    assert INDEX_PATH.exists(), "index.html is required at the project root"
    assert INDEX_PATH.stat().st_size > 0, "index.html should not be empty"


def test_core_sections_rendered():
    html = INDEX_PATH.read_text(encoding="utf-8")
    soup = BeautifulSoup(html, "html.parser")
    assert soup.find("main"), "Hero section is missing"
    assert soup.find(id="features"), "Features section is missing"
    assert soup.find(id="cta"), "Call-to-action section is missing"
    hero_title = soup.find("h1")
    assert hero_title and "Build your next standout experience" in hero_title.text


def test_server_serves_landing_page(http_server):
    response = requests.get("http://localhost:3000", timeout=5)
    assert response.status_code == 200
    assert "Momentum Studio" in response.text
