import subprocess
import time
from pathlib import Path

import pytest
import requests

PROJECT_ROOT = Path(__file__).resolve().parents[1]
LOG_PATH = PROJECT_ROOT / "html_server.log"


@pytest.fixture(scope="session", autouse=True)
def http_server():
    log_file = open(LOG_PATH, "ab")
    process = subprocess.Popen(
        ["python", "-m", "http.server", "3000"],
        cwd=str(PROJECT_ROOT),
        stdout=log_file,
        stderr=log_file,
    )

    try:
        for _ in range(20):
            try:
                response = requests.get("http://localhost:3000", timeout=1)
                if response.status_code == 200:
                    break
            except requests.RequestException:
                time.sleep(0.5)
        else:
            raise RuntimeError("HTTP server failed to respond on http://localhost:3000")
        yield
    finally:
        process.terminate()
        try:
            process.wait(timeout=5)
        except subprocess.TimeoutExpired:
            process.kill()
        log_file.close()
