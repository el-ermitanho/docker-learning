# Docker Learning Journey 🐳

[![CI](https://github.com/el-ermitanho/docker-learning/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/el-ermitanho/docker-learning/actions/workflows/ci.yml)

Aprendizaje práctico de Docker desde cero, fase por fase, con una aplicación real como hilo conductor.

## El proyecto: aplicación de notas

| Servicio | Tecnología | Función |
|----------|------------|---------|
| `web` | nginx (compilado con Vite) | Página y entrada a la API |
| `api` | Node.js y Express | Lee y guarda notas |
| `db` | PostgreSQL 17 | Almacena los datos |

- Contraseña entregada como secreto, fuera de la imagen y de Git.
- API en solo lectura, sin privilegios y con límites de recursos.
- Escaneo con Trivy: de 26 fallos graves a 0.
- Monitoreo con Prometheus y Grafana.
- CI/CD: GitHub construye, prueba, escanea y publica la imagen.
- Despliegue con varias copias en Docker Swarm y Kubernetes.

## Cómo ejecutarlo

Requiere Docker con Compose v2. En una terminal Bash:

```bash
git clone https://github.com/el-ermitanho/docker-learning.git
cd docker-learning/fase-3-compose/proyecto-fullstack
mkdir -p secrets
printf 'elige-una-contrasena' > secrets/db_password.txt
docker compose up -d --build
```

Abrir http://localhost:8080. Para apagarlo: `docker compose down`.

## Progreso

| Fase | Tema | Estado |
|------|------|--------|
| 0 | [Setup y configuración](fase-0-setup/) | ✅ Completada |
| 1 | [Fundamentos de contenedores](fase-1-fundamentos/) | ✅ Completada |
| 2 | [Redes, volúmenes y registros](fase-2-redes-volumenes/) | ✅ Completada |
| 3 | [Docker Compose y multi-contenedor](fase-3-compose/) | ✅ Completada |
| 4 | [Seguridad y monitoreo](fase-4-seguridad/) | ✅ Completada |
| 5 | [CI/CD y orquestación con Swarm](fase-5-orquestacion/) | ✅ Completada |
| 6 | [Respaldos y alertas](fase-6-respaldos/) | ✅ Completada |
| 7 | [Kubernetes](fase-7-kubernetes/) | ✅ Completada |

Cada carpeta tiene su propio README con lo aprendido.

## Entorno

- **Fase 0:** Linux Mint 22 con Docker Engine.
- **Desde la fase 1:** Windows con Docker Desktop y terminal MSYS2.

---

*Actualizado: diciembre de 2026*
