#!/usr/bin/env bash
# Loads the demo data into the database of DATABASE_URL (src/server/.env).
#   seed/run_seed.sh            # local database: localhost, 127.0.0.1, docker "db"
#   seed/run_seed.sh --live     # any other host: also asks to type the database name
# DELETES EVERY TABLE first. Read seed/README.md before running it on a shared database.
set -euo pipefail
cd "$(dirname "$0")/../src/server"
if [[ -x .venv/bin/python ]]; then PY=.venv/bin/python; else PY=python3; fi
exec "$PY" seed.py --yes "$@"
