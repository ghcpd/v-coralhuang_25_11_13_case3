# Modern Static Landing Page

A minimal static landing page with a hero banner, three features, and a call-to-action button.

## Project Structure

- `index.html` — main HTML entry
- `css/styles.css` — styles (responsive and accessible)
- `js/script.js` — interactive behavior (form submission feedback)
- `images/hero-graphic.svg` — placeholder hero image
- `tests/` — pytest-based tests verifying content and server availability
- `requirements.txt` — Python test dependencies
- `setup.sh` / `run_test.sh` / `run_test.bat` — setup & test scripts
- `Dockerfile` — docker image to serve the static site

## Getting started

Linux / macOS:
```
cd root/webapp
./setup.sh
. .venv/bin/activate
python -m http.server 3000
# Open http://localhost:3000
```

Windows (PowerShell):
```
cd root\webapp
python -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m http.server 3000
```

## Run automated tests

Unix-like (Linux/macOS):
```
cd root/webapp
./run_test.sh
```

Windows:
```
cd root\webapp
run_test.bat
```

## Design considerations

- Uses semantic HTML and accessible attributes
- Responsive layout with grid/flexbox
- Non-intrusive form feedback (no alert())
- Includes tests to validate content and the server

## Legacy / previous assets

Any prior or legacy content was moved to `legacy/` for reference.

## Notes

- The static server listens on port 3000 as required.
- The project is self-contained and easy to run locally.
