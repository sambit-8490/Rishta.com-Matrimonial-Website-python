#!/bin/sh
set -e

echo "Applying database migrations..."
python manage.py migrate --noinput

echo "Starting gunicorn..."
exec gunicorn first.wsgi:application \
    --bind 0.0.0.0:8000 \
    --workers 3 \
    --timeout 60
