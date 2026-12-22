# 02 - Volumenes

Usa la red `red-curso` del ejercicio 01. La contrasena es solo de practica.

    docker volume create datos-pg
    docker run -d --name db --network red-curso -e POSTGRES_PASSWORD=practica -v datos-pg:/var/lib/postgresql/data postgres:17-alpine
    docker exec db psql -U postgres -c "CREATE TABLE notas (id serial, texto text);"
    docker exec db psql -U postgres -c "INSERT INTO notas (texto) VALUES ('Sobrevivo al contenedor');"

Despues, borrar `db` con `docker rm -f db`, repetir el `docker run` y consultar:

    docker exec db psql -U postgres -c "SELECT * FROM notas;"

**Aprendido:** los datos estan en el volumen y siguen ahi con un contenedor nuevo.
