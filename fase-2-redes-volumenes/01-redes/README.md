# 01 - Redes

Usa la imagen `mi-api:1.1` de la fase 1.

    docker network create red-curso
    docker run -d --name api --network red-curso mi-api:1.1
    docker run --rm --network red-curso alpine wget -qO- http://api:3000   # responde
    docker run --rm alpine wget -qO- http://api:3000                       # falla

Para borrarlo: `docker rm -f api`.

**Aprendido:** los contenedores se encuentran por su nombre solo si comparten red.
