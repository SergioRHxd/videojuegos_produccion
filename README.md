# videojuegos-prod

Mini‑sistema de videojuegos (Flask + SQLAlchemy + Flask‑Login + API REST) listo para producción con Gunicorn, Docker y MySQL.

## Estructura

```
Dockerfile            imagen de producción (python:3.12-slim + Gunicorn)
docker-compose.yml    orquesta Flask (web) y MySQL 8 (db)
init_db.py            crea las tablas antes de iniciar Gunicorn
app.py, models.py, auth/, api/, templates/, tests/ ...
```

## Variables de entorno

| Variable | Servicio | Descripción | Valor en compose |
|---|---|---|---|
| `DATABASE_URL` | web | Cadena SQLAlchemy a MySQL | `mysql+pymysql://user:pwd@db/videojuegos` |
| `SECRET_KEY` | web | Firma sesiones y CSRF (cámbiala en producción real) | `cambia_esta_clave` |
| `MYSQL_ROOT_PASSWORD` | db | Contraseña de root | `rootpwd` |
| `MYSQL_DATABASE` | db | Base creada al iniciar | `videojuegos` |
| `MYSQL_USER` / `MYSQL_PASSWORD` | db | Usuario de la app | `user` / `pwd` |

`app.py` lee `DATABASE_URL` y `SECRET_KEY` con `os.environ`.

## Levantar en producción

Requisitos: Docker y Docker Compose.

```bash
git clone https://github.com/SergioRHxd/videojuegos-prod.git
cd videojuegos-prod
docker compose up --build -d
```

Abrir <http://localhost>. Al primer arranque se crean las tablas solas (`init_db.py`); `web` espera a que MySQL esté sano (healthcheck).

### Comandos útiles

```bash
docker compose ps                 # estado de los servicios
docker compose logs -f web        # logs de Gunicorn
docker compose down               # detener
docker compose down -v            # detener y borrar la base de datos
docker build -t videojuegos-prod .  # solo construir la imagen
```

## Pruebas de funcionamiento

1. Registro: <http://localhost/auth/register>
2. Login: <http://localhost/auth/login>
3. Listado: <http://localhost/juegos>
4. Crear y editar juegos desde la interfaz.
5. API: `curl http://localhost/api/juegos`

## Capturas

![Registro](capturas/registro.png)
![Login](capturas/login.png)
![Listado](capturas/listado.png)
![Crear juego](capturas/crear.png)
![Editar juego](capturas/editar.png)
![docker compose ps](capturas/compose_ps.jng)
