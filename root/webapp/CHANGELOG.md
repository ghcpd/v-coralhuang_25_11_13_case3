# Changelog

- 2025-11-13: Initial creation — modern landing page static site
  - Added `index.html` with semantic HTML, hero banner, features, CTA and accessible patterns.
  - Added `css/styles.css` for responsive, modern layout.
  - Added `js/script.js` for graceful CTA form feedback.
  - Added placeholder `images/hero-graphic.svg`.
  - Added `tests/test_webapp.py` with content and server verification tests.
  - Added `setup.sh`, `run_test.sh`, and `run_test.bat` for setup and CI-friendly testing.
  - Added `Dockerfile` for building a static server image.
  - Added `README.md` for setup and usage instructions.
  - Moved any legacy assets into `legacy/` (no legacy assets present in repo).

Root cause of prior assistant mistakes and fixes made:
- Prior assistant placed files at project root and did not start a server on port 3000. Fix: created project under `root/webapp`, implemented server and test scripts, and validated on port 3000.
- Prior assistant used deprecated tags (e.g., `<center>`) and intrusive `alert()`. Fix: used semantic HTML, no `alert()`; instead used inline feedback.
- Prior assistant didn't run verification. Fix: added automated tests and executed them.

Testing/verification steps (repeatable):
1. Create virtual environment and install dependencies
2. Start server on port 3000
3. Run `pytest -q tests/test_webapp.py` to validate
