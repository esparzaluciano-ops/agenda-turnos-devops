# Agenda Turnos - Portafolio CI/CD DevOps

Portal web estático de información y solicitud simulada de horas médicas para una red de centros de atención ambulatoria, servido con Nginx mediante Docker y validado con GitHub Actions.

## Estructura del proyecto
- `src/`: archivos estáticos (`index.html`, `styles.css`, `verificacion.html`).
- `Dockerfile`: construcción reproducible de la imagen basada en `nginx:1.27-alpine`.
- `docker-compose.yml`: definición declarativa del servicio en el puerto `8080`, con `healthcheck`, límites de recursos y rotación de logs.
- `.github/workflows/ci-cd.yml`: pipeline CI/CD con jobs `build`, `test` y `deploy`.
- `evidencias/`: carpeta destinada a resguardar evidencias de ejecución (sin credenciales ni datos sensibles).

## Requisitos previos
- Docker Desktop iniciado y operativo (con Docker Compose v2).
- Git y navegador web.

## Ejecución local
1. Validar la configuración de Compose:
   ```bash
   docker compose config