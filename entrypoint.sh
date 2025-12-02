#!/bin/sh
set -e
echo "Running Django Migrations"
/opt/venv/bin/uv run manage.py makemigrations
/opt/venv/bin/uv run manage.py migrate

echo "Starting Django Server"
/opt/venv/bin/uv run python manage.py runserver 0.0.0.0:8000



