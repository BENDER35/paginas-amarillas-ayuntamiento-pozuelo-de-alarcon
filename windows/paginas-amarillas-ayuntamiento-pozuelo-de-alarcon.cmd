@echo off
rem Lanzador Windows para Páginas Amarillas del Ayuntamiento de Pozuelo de Alarcón (delega en el .ps1 de esta carpeta)
setlocal
powershell -ExecutionPolicy Bypass -File "%~dp0paginas-amarillas-ayuntamiento-pozuelo-de-alarcon.ps1" %*
exit /b %ERRORLEVEL%
