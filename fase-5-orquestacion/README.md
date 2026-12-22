# Fase 5 - CI/CD y orquestacion

- CI: en cada push, GitHub construye, prueba y escanea en una maquina nueva.
- Que la imagen se construya no significa que la aplicacion funcione: hay que probarla.
- CD: solo se publica desde main y si todo paso.
- La etiqueta de cada imagen es su commit: permite saber que version corre y volver atras.
- Swarm mantiene el numero de copias pedido y reemplaza las que fallan.
- La API no guarda datos y se puede copiar; PostgreSQL si los guarda y va con una sola copia.
- El volumen sobrevive al contenedor, pero no es una copia de seguridad.

Para desplegar, desde la raiz del repo:

    docker swarm init
    docker secret create db_password fase-3-compose/proyecto-fullstack/secrets/db_password.txt
    docker stack deploy -c fase-5-orquestacion/stack.yaml produccion
