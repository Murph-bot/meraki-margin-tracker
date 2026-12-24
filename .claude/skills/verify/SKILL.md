---
name: verify
description: Run Meraki locally with a throwaway database and use it like a freelancer. Use after any change to the tax engine, API, screens or translations, and before opening a PR.
---

# Verify Meraki

1. `npm --prefix frontend run build`, so the backend can serve the real screens.
2. From `backend/`: `DATABASE_PATH=/tmp/meraki-verify.db SECRET_KEY=local-only-not-a-secret-0000000000 .venv/bin/python -m app`. `scripts/check.sh` creates `.venv`. The app is on http://localhost:8000.
3. In a browser, sign up with a made-up address, add a one-off and a recurring expense, and open the dashboard and reports in Greek and in English.
4. If you changed a tax rate or threshold, work one month out by hand from the source cited in `backend/app/services/tax_engine.py` and compare it with the screen.

Never connect a real Stripe key. Stripe sync is covered only by the backend tests, so say so in your report.
