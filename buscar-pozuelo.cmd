@echo off
rem Paginas Amarillas del Ayuntamiento de Pozuelo de Alarcon - lanzador Windows (.NET)
setlocal
set "DIR=%~dp0"
set "PAGINAS_POZUELO_CSV=%DIR%datos_contactos.csv"
if exist "%DIR%PaginasAmarillasAytoPozuelo.exe" (
  "%DIR%PaginasAmarillasAytoPozuelo.exe" %*
  exit /b %ERRORLEVEL%
)
if exist "%DIR%dist\PaginasAmarillasAytoPozuelo.exe" (
  "%DIR%dist\PaginasAmarillasAytoPozuelo.exe" %*
  exit /b %ERRORLEVEL%
)
if exist "%DIR%dotnet\PaginasAmarillasAytoPozuelo\PaginasAmarillasAytoPozuelo.csproj" (
  dotnet run --project "%DIR%dotnet\PaginasAmarillasAytoPozuelo\PaginasAmarillasAytoPozuelo.csproj" -- %*
  exit /b %ERRORLEVEL%
)
echo No se encontro el ejecutable ni el proyecto .NET. Revisa la Guia_espanol.md
exit /b 2
