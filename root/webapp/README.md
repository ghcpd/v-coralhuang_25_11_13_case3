# ClearLanding — Static Landing Page

A modern static landing page with a hero banner, three feature cards, and a call-to-action button. Built as a static HTML/CSS/JS project and served on port 3000.

## Structure
- `index.html` — Main landing page
- `styles.css` — Small, accessible edge-case styles
- `script.js` — Smooth scroll for CTA anchors
- `showcase.svg` — Inline illustration for hero
- `tests/` — Tests verifying content and server availability

## Setup
No build step is required. Ensure Python 3 is installed.

Windows (PowerShell):
- Start server: `python -m http.server 3000` (run inside the `root/webapp` folder)
- Open http://localhost:3000

Linux/macOS:
- Start server: `python3 -m http.server 3000` (run in `root/webapp`)

## Scripts
- `setup.sh` — Create Python virtual env and install dependencies
- `run_test.sh` — Start an HTTP server, run tests with pytest, then stop server
- `run_test.bat` — Windows batch equivalent
- `Dockerfile` — Build a tiny container to serve static content

## Accessibility & Features
- Semantic HTML landmarks for a11y
- Keyboard focus ring for interactive elements
- Mobile-first responsive layout with Tailwind CSS CDN
