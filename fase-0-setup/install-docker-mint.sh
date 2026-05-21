#!/usr/bin/env bash
# ============================================================
# install-docker-mint.sh
# Instala Docker Engine + Compose v2 + Buildx en Linux Mint
# Uso: chmod +x install-docker-mint.sh && ./install-docker-mint.sh
# ============================================================

set -euo pipefail

# ---- Colores para output ----
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

info()    { echo -e "${GREEN}[INFO]${NC} $1"; }
warning() { echo -e "${YELLOW}[WARN]${NC} $1"; }
error()   { echo -e "${RED}[ERROR]${NC} $1"; exit 1; }

# ---- Detectar base Ubuntu de Linux Mint ----
info "Detectando versión base de Ubuntu..."

if [ -f /etc/upstream-release/DISTRIB_CODENAME ]; then
  UBUNTU_CODENAME=$(cat /etc/upstream-release/DISTRIB_CODENAME)
elif [ -f /etc/os-release ]; then
  UBUNTU_CODENAME=$(. /etc/os-release && echo "${UBUNTU_CODENAME:-noble}")
else
  warning "No se pudo detectar la base. Usando 'noble' por defecto."
  UBUNTU_CODENAME="noble"
fi

info "Base detectada: Ubuntu $UBUNTU_CODENAME"

# ---- 1. Eliminar versiones antiguas ----
info "Removiendo versiones anteriores de Docker..."
sudo apt remove -y docker docker-engine docker.io containerd runc 2>/dev/null || true

# ---- 2. Instalar dependencias ----
info "Instalando dependencias..."
sudo apt update -qq
sudo apt install -y ca-certificates curl gnupg lsb-release

# ---- 3. Clave GPG oficial ----
info "Agregando clave GPG de Docker..."
sudo install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | \
  sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
sudo chmod a+r /etc/apt/keyrings/docker.gpg

# ---- 4. Repositorio de Docker ----
info "Agregando repositorio Docker (base: $UBUNTU_CODENAME)..."
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] \
  https://download.docker.com/linux/ubuntu $UBUNTU_CODENAME stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

# ---- 5. Instalar Docker ----
info "Instalando Docker Engine, Compose y Buildx..."
sudo apt update -qq
sudo apt install -y \
  docker-ce \
  docker-ce-cli \
  containerd.io \
  docker-buildx-plugin \
  docker-compose-plugin

# ---- 6. Usuario sin sudo ----
info "Agregando $USER al grupo docker..."
sudo usermod -aG docker "$USER"

# ---- 7. Habilitar servicios ----
info "Habilitando Docker al arranque..."
sudo systemctl enable docker
sudo systemctl enable containerd
sudo systemctl start docker

# ---- 8. Verificación ----
info "Verificando instalación..."
docker --version
docker compose version

echo ""
echo -e "${GREEN}✓ Docker instalado correctamente.${NC}"
echo -e "${YELLOW}⚠ Cierra sesión y vuelve a entrar (o ejecuta: newgrp docker)${NC}"
echo -e "${YELLOW}  para usar Docker sin sudo.${NC}"
echo ""
echo "Prueba final:  docker run hello-world"
