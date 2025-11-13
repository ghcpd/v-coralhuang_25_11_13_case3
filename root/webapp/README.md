# Momentum Studio Landing Page

Modern static landing page with Tailwind-driven hero, feature cards, and a call-to-action designed for responsive delivery.

## Project structure

- `index.html`: single-page markup with hero, feature grid, and CTA blocks; loads Tailwind via CDN for modern responsivity.
- `tests/`: Pytest suite that reads `index.html`, checks semantic sections, and verifies that `http://localhost:3000` returns HTTP 200.
- `requirements.txt`: Python packages (`requests`, `beautifulsoup4`, `pytest`) behind the automated verification.
- `setup.sh` / `run_test.sh` / `run_test.bat`: scripts to bootstrap the Python environment and execute the test suite cross-platform.
- `html_server.log`: captures HTTP server stdout/stderr when running either the manual dev server or the automated tests.
- `Dockerfile`: builds the environment, installs dependencies, and runs the automated test suite in one command.

## Setup

1. **Linux / macOS**
   - Run `./setup.sh`. The script auto-detects the OS, creates a `.venv`, and installs the dependencies.
2. **Windows**
   - Use Git Bash (or WSL) and execute `./setup.sh`.
   - Alternatively, manually create a virtual environment (`python -m venv .venv`) and run `.\.venv\Scripts\pip.exe install -r requirements.txt`.

## Running the dev server

1. Ensure you are inside the `root/webapp` directory.
2. Start the server: `python -m http.server 3000 > html_server.log 2>&1`.
3. Verify the landing page with `http://localhost:3000`.
4. If using PowerShell or CMD, consider `start /b python -m http.server 3000 > html_server.log 2>&1`.
5. Check `html_server.log` for errors and restart if necessary.

## Testing

- **Unix-like**: `./run_test.sh`
- **Windows**: `run_test.bat`

Both scripts activate the virtual environment (if `.venv` exists) and execute `pytest tests`. The automated tests start a temporary HTTP server to ensure HTTP 200 responses and correct document structure.

## Bugs, root causes, and fixes

1. **Missing landing page assets** – There was no `index.html`; a new Tailwind-powered page delivers hero, features, and CTA content.
2. **No automated verification** – Added pytest tests plus Bash/Batch runners that assert structure and server availability.
3. **Lack of documentation and tooling** – Created README, setup script, Dockerfile, and test runners so the environment is reproducible.
4. **UI/UX gaps** – Introduced gradient hero, responsive cards, accessible focus styles, and semantic sections to satisfy the requirements.

## Verification

- Dev server (`python -m http.server 3000`) responds with HTTP 200 at `http://localhost:3000`.
- Automated suite (`./run_test.sh` / `run_test.bat`) completes without failures.
- `html_server.log` captures the server startup/shutdown output for debugging.
