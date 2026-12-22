# 03 - API con PostgreSQL

Necesita la red `red-curso` y el contenedor `db` de los ejercicios anteriores.

    docker build -t api-notas:1.0 .
    docker run -d --name api --network red-curso -p 3000:3000 -e PGHOST=db -e PGUSER=postgres -e PGPASSWORD=practica -e PGDATABASE=postgres api-notas:1.0
    curl localhost:3000/notas

**Aprendido:** la API llega a la base de datos por su nombre, sin publicar el puerto de PostgreSQL.
La version con Compose y secretos esta en la fase 3.
