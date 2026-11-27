"""Crea las tablas si no existen. Se ejecuta antes de iniciar Gunicorn."""
from app import app
from extensions import db

with app.app_context():
    db.create_all()
    print("Tablas listas.")
