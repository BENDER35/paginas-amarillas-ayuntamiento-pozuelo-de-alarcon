#!/bin/bash
# Crea PaginasAmarillasAytoPozuelo-v<VERSION>.zip listo para adjuntar a una release.
# Uso: bash scripts/crear_release.sh [version]   (por defecto: 1.0.0)
set -e
VERSION="${1:-1.0.0}"
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$DIR"
STAGE="dist/stage-v$VERSION"
ZIP="dist/PaginasAmarillasAytoPozuelo-v$VERSION.zip"
rm -rf "$STAGE"

bash scripts/compilar.sh
mkdir -p "$STAGE/bin" "$STAGE/java" "$STAGE/dotnet/PaginasAmarillasAytoPozuelo" "$STAGE/scripts" "$STAGE/tests" "$STAGE/docs" "$STAGE/.github/workflows"

# Documentación y datos (raíz)
cp README*.md Guia_*.md LICENSE datos_contactos.csv "$STAGE/"
cp paginas-amarillas-pozuelo.sh buscar-pozuelo.cmd buscar-pozuelo.ps1 "$STAGE/"
# Código fuente
cp java/PaginasAmarillasPozuelo.java "$STAGE/java/"
cp dotnet/PaginasAmarillasAytoPozuelo/Program.cs dotnet/PaginasAmarillasAytoPozuelo/PaginasAmarillasAytoPozuelo.csproj "$STAGE/dotnet/PaginasAmarillasAytoPozuelo/"
cp scripts/*.sh "$STAGE/scripts/"
cp tests/probar.sh "$STAGE/tests/"
cp docs/*.md "$STAGE/docs/" 2>/dev/null || true
cp .github/workflows/*.yml "$STAGE/.github/workflows/"
cp .gitlab-ci.yml "$STAGE/"
# Binarios
cp dist/PaginasAmarillasPozuelo.jar "$STAGE/bin/"
cp dist/PaginasAmarillasPozuelo.jar "$STAGE/PaginasAmarillasPozuelo.jar"
if [ -f dist/win-x64/PaginasAmarillasAytoPozuelo.exe ]; then
  cp dist/win-x64/PaginasAmarillasAytoPozuelo.exe "$STAGE/bin/"
  cp dist/win-x64/PaginasAmarillasAytoPozuelo.exe "$STAGE/PaginasAmarillasAytoPozuelo.exe"
fi
cp datos_contactos.csv "$STAGE/bin/" 2>/dev/null || true

cat > "$STAGE/LEEME_RELEASE.txt" <<EOF
Páginas Amarillas del Ayuntamiento de Pozuelo de Alarcón v$VERSION
=====================================================
Linux (Java):  ./paginas-amarillas-pozuelo.sh        (o: java -jar PaginasAmarillasPozuelo.jar --listar)
Windows (.NET): buscar-pozuelo.cmd                   (o: PaginasAmarillasAytoPozuelo.exe --listar)
Datos:           datos_contactos.csv  (debe quedar junto a los ejecutables)
Guía:            Guia_espanol.md (también EN / Euskera / Bable)
Prueba rápida:   --probar   Ejemplo: --buscar movilidad
Verifica siempre los datos en https://pozuelodealarcon.org antes de un uso oficial.
EOF

# Sumas de comprobación de los binarios
( cd "$STAGE" && sha256sum bin/PaginasAmarillasPozuelo.jar bin/PaginasAmarillasAytoPozuelo.exe datos_contactos.csv > CHECKSUMS_SHA256.txt 2>/dev/null || sha256sum bin/PaginasAmarillasPozuelo.jar datos_contactos.csv > CHECKSUMS_SHA256.txt )

rm -f "$ZIP"
(cd dist && zip -r -q "PaginasAmarillasAytoPozuelo-v$VERSION.zip" "stage-v$VERSION")
sha256sum "$ZIP" > "$ZIP.sha256"
echo "Creado: $ZIP"
ls -lh "$ZIP"
