# Docker Learning Journey 🐳

Aprendizaje práctico de Docker desde cero en Linux Mint.

## Progreso

| Fase | Tema | Estado | Semanas | Branch |
|------|------|--------|---------|--------|
| 0 | Setup y configuración | ✅ Completada | 1 | `fase-0/setup` |
| 1 | Fundamentos de contenedores | ✅ Completada | 1–2 | `fase-1/fundamentos` |
| 2 | Redes, volúmenes y registros | ✅ Completada | 3–4 | `fase-2/redes-volumenes` |
| 3 | Docker Compose y multi-contenedor | ✅ Completada | 5–6 | `fase-3/compose` |
| 4 | Seguridad y monitoreo | ✅ Completada | 7–8 | `fase-4/seguridad` |
| 5 | Orquestación y CI/CD | ✅ Completada | 9–12 | `fase-5/orquestacion` |

## Entorno

- **OS:** Linux Mint 22 (base Ubuntu 24.04 Noble)
- **Docker Engine:** instalado vía repositorio oficial
- **Docker Compose:** v2 (plugin)
- **Buildx:** incluido

## Estructura del repositorio

```
docker-learning/
├── fase-0-setup/           # Instalación y configuración inicial
├── fase-1-fundamentos/     # Imágenes, contenedores, Dockerfile, CLI
├── fase-2-redes-volumenes/ # Redes, volúmenes, registros
├── fase-3-compose/         # Docker Compose, stacks multi-servicio
├── fase-4-seguridad/       # Hardening, escaneo, monitoreo
└── fase-5-orquestacion/    # Swarm, Kubernetes intro, CI/CD
```

## Aprendizajes por semana

### Semana 1 — Setup
- Instalación de Docker Engine en Linux Mint (forzando base Ubuntu noble)
- Configuración de usuario sin sudo
- Verificación con `hello-world` y primeros comandos

---

*Actualizado: Mayo 2026*
