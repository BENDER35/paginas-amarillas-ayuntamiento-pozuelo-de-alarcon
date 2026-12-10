#!/bin/bash
# Prueba automática: Java (Linux) y .NET (donde haya SDK). Sale con código !=0 si algo falla.
set -u
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$DIR"
export PAGINAS_POZUELO_CSV="$DIR/datos_contactos.csv"
FALLOS=0
LOG=/tmp/paginas-pozuelo-prueba.log

ok()   { echo "PASS $1"; }
fail() { echo "FAIL $1"; sed 's/^/    /' "$LOG" 2>/dev/null | head -n 20; FALLOS=$((FALLOS+1)); }

ejecuta() { local n="$1"; shift; if "$@" >"$LOG" 2>&1; then ok "$n"; else fail "$n"; fi; }
ejecuta_grep() { local n="$1" p="$2"; shift 2; if "$@" >"$LOG" 2>&1 && grep -qi "$p" "$LOG"; then ok "$n"; else fail "$n"; fi; }

echo "== Compilar Java =="
javac -encoding UTF-8 -d java java/PaginasAmarillasPozuelo.java >"$LOG" 2>&1 || fail "compilar Java"

ejecuta       "java --version" java -cp java PaginasAmarillasPozuelo --version
ejecuta       "java --probar (interna)" java -cp java PaginasAmarillasPozuelo --probar
ejecuta       "java --listar" java -cp java PaginasAmarillasPozuelo --listar
ejecuta_grep  "java --buscar movilidad" "Movilidad" java -cp java PaginasAmarillasPozuelo --buscar movilidad
ejecuta       "java --buscar DEPORTES (mayúsculas)" java -cp java PaginasAmarillasPozuelo --buscar DEPORTES
ejecuta_grep  "java --persona 'Paloma Tejero' (sin acento)" "Tejero" java -cp java PaginasAmarillasPozuelo --persona "Paloma Tejero"
ejecuta       "java --persona 'Miriam Picazo'" java -cp java PaginasAmarillasPozuelo --persona "Miriam Picazo"
ejecuta       "java --categoria Cultura" java -cp java PaginasAmarillasPozuelo --categoria Cultura
ejecuta       "java --telefono 91452" java -cp java PaginasAmarillasPozuelo --telefono 91452
ejecuta_grep  "java --detalle 1" "Plaza Mayor" java -cp java PaginasAmarillasPozuelo --detalle 1
ejecuta       "java exportar json" java -cp java PaginasAmarillasPozuelo --buscar Pozuelo --exportar json /tmp/paginas-pozuelo.json
if [ -s /tmp/paginas-pozuelo.json ] && grep -q nombre /tmp/paginas-pozuelo.json; then ok "json contiene datos"; else echo "FAIL json contiene datos"; FALLOS=$((FALLOS+1)); fi
ejecuta       "java exportar vcf" java -cp java PaginasAmarillasPozuelo --exportar vcf /tmp/paginas-pozuelo.vcf
if grep -q VCARD /tmp/paginas-pozuelo.vcf 2>/dev/null; then ok "vcf contiene VCARD"; else echo "FAIL vcf contiene VCARD"; FALLOS=$((FALLOS+1)); fi

java -cp java PaginasAmarillasPozuelo --buscar zzzznoexiste >"$LOG" 2>&1; [ $? -eq 1 ] && ok "java sin resultados -> sale 1" || fail "java sin resultados -> sale 1"
java -cp java PaginasAmarillasPozuelo --inventado >"$LOG" 2>&1;        [ $? -eq 2 ] && ok "java opción desconocida -> sale 2" || fail "java opción desconocida -> sale 2"
printf '1\n0\n' | java -cp java PaginasAmarillasPozuelo >"$LOG" 2>&1;  [ $? -eq 0 ] && ok "java interactivo (tubería 1+0)" || fail "java interactivo (tubería 1+0)"
ejecuta       "lanzador paginas-amarillas-pozuelo.sh" ./paginas-amarillas-pozuelo.sh --buscar Biblioteca

if command -v dotnet >/dev/null 2>&1; then
  echo "== .NET =="
  ejecuta "dotnet build" dotnet build dotnet/PaginasAmarillasAytoPozuelo/PaginasAmarillasAytoPozuelo.csproj --nologo -v q
  ejecuta       "dotnet --probar (interna)" dotnet run --project dotnet/PaginasAmarillasAytoPozuelo/PaginasAmarillasAytoPozuelo.csproj --no-build -- --probar
  ejecuta_grep  "dotnet --buscar movilidad" "Movilidad" dotnet run --project dotnet/PaginasAmarillasAytoPozuelo/PaginasAmarillasAytoPozuelo.csproj --no-build -- --buscar movilidad
  ejecuta       "dotnet --persona 'Miriam Picazo'" dotnet run --project dotnet/PaginasAmarillasAytoPozuelo/PaginasAmarillasAytoPozuelo.csproj --no-build -- --persona "Miriam Picazo"
  ejecuta       "dotnet --listar" dotnet run --project dotnet/PaginasAmarillasAytoPozuelo/PaginasAmarillasAytoPozuelo.csproj --no-build -- --listar
  ejecuta       "dotnet exportar json" dotnet run --project dotnet/PaginasAmarillasAytoPozuelo/PaginasAmarillasAytoPozuelo.csproj --no-build -- --exportar json /tmp/paginas-pozuelo-dotnet.json
else
  echo "AVISO: dotnet no está instalado; se omite .NET."
fi

echo
if [ "$FALLOS" -eq 0 ]; then echo "RESULTADO: TODO CORRECTO ✔"; else echo "RESULTADO: $FALLOS FALLO(S) ✘"; exit 1; fi
