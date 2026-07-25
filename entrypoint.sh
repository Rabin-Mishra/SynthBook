#!/usr/bin/env bash
set -e

echo "=== 📖 SynthBook MLOps Container Startup ==="

# Wait for database if in production mode
if [ "$PROD_ENV" = "True" ]; then
    echo "Waiting for PostgreSQL database at ${PGHOST:-db}:${PGPORT:-5432}..."
    while ! python -c "import socket; s = socket.socket(socket.AF_INET, socket.SOCK_STREAM); s.settimeout(1); s.connect(('${PGHOST:-db}', int('${PGPORT:-5432}')))" 2>/dev/null; do
        sleep 1
    done
    echo "✅ Database connection established!"
fi

# Verify ML Model Artifacts Integrity
echo "Verifying ML matrix artifacts..."
if [ ! -f "static/mainapp/model_files/surprise/book_embedding.npy" ] || [ ! -f "static/mainapp/model_files/tf-idf/cosine_rating_sim.npz" ]; then
    echo "⚠️ Warning: ML precomputed matrix files are missing or incomplete in static directory!"
else
    echo "✅ ML Model Artifacts present and verified."
fi

# Execute Database Migrations
echo "Applying database migrations..."
python manage.py migrate --noinput

# Collect Static Files
echo "Collecting static assets..."
python manage.py collectstatic --noinput

# Execute application entrypoint or command passed to container
if [ "$#" -gt 0 ]; then
    exec "$@"
else
    echo "Starting Gunicorn WSGI production server..."
    exec gunicorn BookRecSystem.wsgi:application \
        --bind 0.0.0.0:8000 \
        --workers ${GUNICORN_WORKERS:-3} \
        --threads ${GUNICORN_THREADS:-2} \
        --timeout 120 \
        --preload \
        --access-logfile - \
        --error-logfile -
fi
