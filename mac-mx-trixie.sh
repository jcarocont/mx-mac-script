#!/usr/bin/env bash
# MX Linux Xfce - Mac Intel
# Debian Testing (Trixie)
# Ejecutar con: sudo ./mac-mx-trixie.sh

set -e

echo "==> Comprobando permisos..."
if [ "$EUID" -ne 0 ]; then
  echo "Este script debe ejecutarse con sudo"
  exit 1
fi

USER_NAME=${SUDO_USER:-$(logname)}

echo "==> Actualizando repositorios"
apt update

echo "==> Instalando microcode y firmware Intel"
apt install -y \
  intel-microcode \
  firmware-linux \
  firmware-linux-nonfree \
  firmware-misc-nonfree

echo "==> Instalando Wi-Fi Broadcom (si aplica)"
apt install -y broadcom-sta-dkms || true

echo "==> Instalando control de brillo"
apt install -y brightnessctl

echo "==> Configurando teclado Apple"
apt install -y hid-apple
echo "options hid_apple fnmode=2" > /etc/modprobe.d/hid_apple.conf

echo "==> Instalando control de audio"
apt install -y pavucontrol

echo "==> Herramientas esenciales para Debian Testing"
apt install -y \
  apt-listbugs \
  apt-listchanges \
  timeshift

echo "==> Añadiendo usuario $USER_NAME al grupo video"
usermod -aG video "$USER_NAME"

echo "==> Limpieza"
apt autoremove -y

echo "==> Listo"
echo "Reinicia el sistema para aplicar todos los cambios."
