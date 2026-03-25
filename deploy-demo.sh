#!/bin/bash

declare -A args

for arg in "$@"; do
  KEY="${arg%%=*}"
  VALUE="${arg#*=}"
  args["$KEY"]="$VALUE"
done

servicio="${args[servicio]}"
entorno="${args[entorno]}"
version="${args[version]}"

echo "===================================="
echo "INICIO DEL DESPLIEGUE"
echo "Servicio: $servicio"
echo "Entorno: $entorno"
echo "Version: $version"
echo "===================================="

echo "Simulando pasos..."
echo "1. Login en registry"
echo "2. Pull de imagen"
echo "3. Actualizacion de compose"
echo "4. docker compose up -d"

sleep 2

echo "Despliegue finalizado correctamente"
