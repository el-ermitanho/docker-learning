# Fase 0 — Setup y configuración

## Objetivo
Dejar Linux Mint con Docker Engine listo para las fases siguientes.

## Lo que se instala

| Componente | Para qué sirve |
|------------|----------------|
| `docker-ce` | Motor principal de Docker |
| `docker-ce-cli` | Comandos de terminal (`docker run`, `docker ps`...) |
| `containerd.io` | Runtime de contenedores |
| `docker-buildx-plugin` | Builds multi-arquitectura |
| `docker-compose-plugin` | `docker compose` como plugin (v2) |

## Instalación rápida

```bash
chmod +x install-docker-mint.sh
./install-docker-mint.sh
```

Luego cierra sesión y vuelve a entrar para aplicar el grupo `docker`.

## Verificación

```bash
docker --version
# Docker version 26.x.x

docker compose version
# Docker Compose version v2.x.x

docker run hello-world
# Hello from Docker!
```

## Herramientas extra (opcionales)

```bash
# Monitor de contenedores en terminal
sudo apt install ctop

# TUI completo para Docker
curl https://raw.githubusercontent.com/jesseduffield/lazydocker/master/scripts/install_update_linux.sh | bash

# Analizador de capas de imágenes
wget https://github.com/wagoodman/dive/releases/latest/download/dive_linux_amd64.deb
sudo apt install ./dive_linux_amd64.deb
```

## Aprendizajes de esta fase

- Linux Mint no es Ubuntu: hay que forzar el codename de la base (`noble` / `jammy`)
  en el repositorio de Docker, de lo contrario `apt update` falla.
- Agregar el usuario al grupo `docker` evita tener que usar `sudo` en cada comando.
- `docker compose` (v2, sin guión) es el estándar actual;
  `docker-compose` (v1, con guión) está deprecado.

## Commit de esta fase

```bash
git add .
git commit -m "fase-0: setup Docker en Linux Mint + script instalación"
git push origin fase-0/setup
```

## En Windows

1. Instalar Docker Desktop: `winget install Docker.DockerDesktop`
2. Abrir Docker Desktop y esperar a que arranque.
3. Verificar con `docker run hello-world`.

En una terminal MSYS2, ejecutar `export MSYS2_ARG_CONV_EXCL="*"` en cada ventana
para que no convierta rutas como `/var/lib` en rutas de Windows.
