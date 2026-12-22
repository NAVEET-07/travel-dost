#!/usr/bin/env bash
set -e

echo "=== [Vercel Build] Installing Python dependencies ==="
python3 -m pip install -r requirements.txt

echo "=== [Vercel Build] Collecting static files ==="
python3 manage.py collectstatic --noinput --clear

if [ -n "$DATABASE_URL" ]; then
  echo "=== [Vercel Build] Applying database migrations ==="
  python3 manage.py migrate --noinput
else
  echo "=== [Vercel Build] DATABASE_URL not set; skipping build-time migrations ==="
fi
