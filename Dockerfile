FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    FLASK_ENV=production

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

# Usuario sin privilegios
RUN useradd --create-home appuser && chown -R appuser /app
USER appuser

EXPOSE 8000

# DATABASE_URL y SECRET_KEY llegan por variables de entorno (docker-compose.yml)
CMD ["sh", "-c", "python init_db.py && exec gunicorn -b 0.0.0.0:8000 -w 2 app:app"]
