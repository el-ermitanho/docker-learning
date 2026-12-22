# 03 - API con Node.js

    docker build -t mi-api:1.1 .
    docker run -d --name api1 -p 3001:3000 -e NOMBRE=David mi-api:1.1
    docker run -d --name api2 -p 3002:3000 -e NOMBRE=Ana mi-api:1.1
    curl localhost:3001
    curl localhost:3002

Para borrarlos: `docker rm -f api1 api2`.

**Aprendido:** una misma imagen sirve para varios contenedores independientes.
