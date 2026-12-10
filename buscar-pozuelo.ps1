# Páginas Amarillas del Ayuntamiento de Pozuelo de Alarcón — lanzador Windows (.NET / PowerShell)
# Uso: .\buscar-pozuelo.ps1 --buscar movilidad
$Dir = Split-Path -Parent $MyInvocation.MyCommand.Path
$env:PAGINAS_POZUELO_CSV = Join-Path $Dir "datos_contactos.csv"
$Exe = Join-Path $Dir "PaginasAmarillasAytoPozuelo.exe"
if (-not (Test-Path $Exe)) { $Exe = Join-Path $Dir "dist\PaginasAmarillasAytoPozuelo.exe" }
$Proj = Join-Path $Dir "dotnet\PaginasAmarillasAytoPozuelo\PaginasAmarillasAytoPozuelo.csproj"
if (Test-Path $Exe) { & $Exe @args; exit $LASTEXITCODE }
if (Test-Path $Proj) { dotnet run --project $Proj -- @args; exit $LASTEXITCODE }
Write-Error "No se encontro el ejecutable ni el proyecto .NET. Revisa Guia_espanol.md"
exit 2
