#!/bin/bash
# Páginas Amarillas del Ayuntamiento de Pozuelo de Alarcón — lanzador Linux (Java)
# Uso: ./paginas-amarillas-pozuelo.sh [--buscar movilidad | --listar | --probar ...]
set -e
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export PAGINAS_POZUELO_CSV="${PAGINAS_POZUELO_CSV:-$DIR/datos_contactos.csv}"

JAR="$DIR/dist/PaginasAmarillasPozuelo.jar"
if [ -f "$JAR" ]; then
  exec java -jar "$JAR" "$@"
fi

SRC="$DIR/java/PaginasAmarillasPozuelo.java"
CLASSDIR="$DIR/java"
if [ ! -f "$CLASSDIR/PaginasAmarillasPozuelo.class" ] || [ "$SRC" -nt "$CLASSDIR/PaginasAmarillasPozuelo.class" ]; then
  echo "Compilando versión Java…" >&2
  javac -encoding UTF-8 -d "$CLASSDIR" "$SRC"
fi
exec java -cp "$CLASSDIR" PaginasAmarillasPozuelo "$@"
