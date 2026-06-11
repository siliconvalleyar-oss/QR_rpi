#!/bin/bash
set -e

echo "Instalando dependencias para qr..."

sudo apt-get update
sudo apt-get install -y \
    qrencode \
    libqrencode-dev

echo "Dependencias instaladas correctamente."
echo "Ahora compila con:"
echo "  ssh pi@raspberry.local \"cd /home/pi/src/qr && make clean && make -j4\""
echo ""
echo "Ejecuta en la Pi:"
echo "  ssh pi@raspberry.local \"cd /home/pi/src/qr && make run\""
