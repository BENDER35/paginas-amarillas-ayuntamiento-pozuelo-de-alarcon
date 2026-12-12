# Windows — Páginas Amarillas del Ayuntamiento de Pozuelo de Alarcón

Versión Windows de este repo.

- Proyecto .NET (Windows): `dotnet/PaginasAmarillasAytoPozuelo/PaginasAmarillasAytoPozuelo.csproj`
- Lanzador/es en raíz: `buscar-pozuelo.cmd`, `buscar-pozuelo.ps1`

Uso:

```powershell
 powershell -ExecutionPolicy Bypass -File windows\paginas-amarillas-ayuntamiento-pozuelo-de-alarcon.ps1 --list
 windows\paginas-amarillas-ayuntamiento-pozuelo-de-alarcon.cmd
```

El lanzador detecta .exe publicado, proyecto .NET, lanzador PowerShell/CMD de la raíz, Python, Java o shell vía WSL (ver PLATAFORMAS.md).
