# Fase 4 - Seguridad y monitoreo

- Trivy compara las piezas de la imagen con fallos conocidos (CVE). Informa, no arregla.
- Quitar npm bajo los fallos graves de 26 a 3; `apk upgrade` los dejo en 0.
- La API corre con lo minimo: solo lectura, sin privilegios y con limites de memoria, CPU y procesos.
- Prometheus guarda los numeros y Grafana los dibuja.
- Dentro de un contenedor, `localhost` es el propio contenedor.
- Un 404 no es una caida: la API respondio. Caida es `up = 0`.

Para levantar el monitoreo, primero arrancar `fase-3-compose/proyecto-fullstack`
y despues ejecutar `docker compose up -d` en `monitoreo/`.
