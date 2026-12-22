# Fase 1 - Fundamentos

- Un cambio hecho dentro de un contenedor se pierde al borrarlo; lo permanente va en la imagen.
- Editar un archivo no cambia la imagen: hay que reconstruirla y recrear el contenedor.
- En el Dockerfile, primero lo que cambia poco (dependencias) y al final el código.
- Una misma imagen sirve para varios contenedores, configurados con variables de entorno.
