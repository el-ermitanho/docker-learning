# Fase 3 - Docker Compose

- Compose describe servicios, red y volumenes en un solo archivo.
- `down` conserva los datos; `down -v` los borra.
- `healthcheck` + `depends_on` espera a que la base de datos este lista.
- Multi-stage: la imagen web paso de 365 MB a 102 MB.
- Los secretos se montan como archivo solo en los servicios que los declaran.

Antes de levantar el proyecto, crear `secrets/db_password.txt` con una contrasena.
