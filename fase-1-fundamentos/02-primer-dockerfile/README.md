# 02 - Primer Dockerfile

    docker build -t mi-web:1.0 .
    docker run -d --name web -p 8080:80 mi-web:1.0

Abrir http://localhost:8080. Para borrarlo: `docker rm -f web`.

**Aprendido:** la pagina va dentro de la imagen y sobrevive al contenedor.
Si se edita `index.html`, hay que reconstruir.
