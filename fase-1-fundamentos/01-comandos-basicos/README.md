# 01 - Comandos basicos

    docker run -d --name web -p 8080:80 nginx:alpine   # crea y arranca
    docker ps                                          # contenedores activos
    docker logs web                                    # lo que escribe
    docker exec web sh -c 'echo "Hola David" > /usr/share/nginx/html/index.html'
    docker stop web && docker start web                # el cambio sigue
    docker rm -f web                                   # el cambio se pierde

**Aprendido:** los cambios viven en el contenedor y se borran con el.
Lo permanente va en la imagen.
