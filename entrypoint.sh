#!/bin/bash
set -e

echo "Running database migrations..."
python manage.py migrate --noinput

echo "Starting application server..."
exec gunicorn -b 0.0.0.0:8080 gettingstarted.wsgi
