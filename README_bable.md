# Páxines Amarilles del Conceyu d'Pozuelo de Alarcón

Buscador de consola pa llocalizar **datos de contautu y persones de referencia** del
Conceyu de Pozuelo de Alarcón: Alcaldía (Paloma Tejero Toledo), Xunta de Gobiernu Llocal
y les sos conceyalíes delegaes, grupos políticos municipales, Oficines d'Atención al Ciudadanu
(OAC) y teléfonu 010, Policía Municipal y emerxencies 112, cultura y biblioteques, deportes,
servicios sociales y mayores, emplegu, educación, mediu ambiente, vivienda, salú y facienda.
> ⚠️ **Verifica siempre los datos na páxina oficial** ([pozuelodealarcon.org](https://pozuelodealarcon.org) /
> [sede electrónica](https://sede.pozuelodealarcon.es)) enantes d'un usu oficial.
> Los rexistros inclúin la columna `fuente` (llistín telefónicu y páxines oficiales
> consultaes el 2026-12-10). Nun contién datos personales privaos: solo cargos públicos,
> teléfonos de centralina/servicios y páxines institucionales.

🌐 Idiomes: [Español](README.md) · [English](README_english.md) · [Euskera](README_euskera.md) · [Bable/asturianu](README_bable.md)
📖 Guía didáctica: [Español](Guia_espanol.md) · [English](Guia_english.md) · [Euskera](Guia_euskera.md) · [Bable](Guia_bable.md)

## Dos versiones, mesmos datos

| Plataforma | Teunoloxía | Carpeta | Executable na release |
|---|---|---|---|
| **Linux** | Java 17+ (probáu con OpenJDK 25) | `java/` | `PaginasAmarillasPozuelo.jar` |
| **Windows** | C# / .NET 10 | `dotnet/PaginasAmarillasAytoPozuelo/` | `PaginasAmarillasAytoPozuelo.exe` (win-x64) |

Dambes versiones lleen el **mesmu** ficheru `datos_contactos.csv` (puntu y coma, UTF-8),
asina que corrixes un datu una vegada y val pa dambos programes.

## Usu rápidu

**Linux (Java)**
```bash
./paginas-amarillas-pozuelo.sh                  # menú interactivu
./paginas-amarillas-pozuelo.sh --listar
./paginas-amarillas-pozuelo.sh --buscar movilidad
```

**Windows (.NET)**
```bat
buscar-pozuelo.cmd                               :: menú interactivu
buscar-pozuelo.cmd --buscar movilidad
PaginasAmarillasAytoPozuelo.exe --persona "Paloma Tejero"
```

**Ensin acentos tamién funciona**: `pozuelo`, `policia`, `informacion` atopen Pozuelo de Alarcón,
Policía ya información igual (busca normalizada).

## Opciones (idéntiques en Java y .NET)

```
(ensin opciones)         Menú interactivu
--listar | -l           Llistar tolos contautos
--buscar <testu> | -b   Buscar en tolos campos
--categoria <testu>     Filtrar por categoría/tipu (Deportes, Cultura, Servicio esencial…)
--persona <testu>       Buscar por persona de referencia o cargu
--telefono <testu>      Buscar por telefónu (ex.: 91452)
--detalle <id>          Amosar un rexistru pol so númberu
--exportar <fmt> <ruta> Exportar el resultáu: txt | csv | json | vcf (tarxeta de contautos)
--csv <ruta>            Usar otru ficheru de datos
--probar | --test       Prueba automática interna (PASS/FAIL)
--version | -v          Versión
--ayuda | -h            Ayuda
```

Códigos de salida: `0` ✅ atopáu · `1` 🔍 ensin resultaos · `2` ❌ error d'usu.
Ideal pa scripts: `programa --buscar biblioteca || echo "nun ta"`.

## Compilar dende'l códigu fonte

```bash
bash scripts/compilar.sh     # xenera dist/PaginasAmarillasPozuelo.jar y el .exe win-x64
bash tests/probar.sh         # batería completa de pruebes (Java + .NET)
```

## Estructura

```
datos_contactos.csv                  Datos (fonte única, editable a mano)
java/PaginasAmarillasPozuelo.java     Versión Linux (un solu ficheru, ensin dependencies)
dotnet/PaginasAmarillasAytoPozuelo/   Versión Windows (.NET 10, consola C#)
paginas-amarillas-pozuelo.sh          Llanzador Linux
buscar-pozuelo.cmd / .ps1             Llanzadores Windows
scripts/compilar.sh                  Compilación de dambes versiones
scripts/mirror_push.sh / mirror_sync.sh  Espeyu GitHub ⇄ GitLab
tests/probar.sh                      Pruebes automátiques
.github/workflows/mirror-a-gitlab.yml, .gitlab-ci.yml   Espeyu automáticu en CI
```

## Espeyu GitHub ⇄ GitLab (bidireccional automáticu)

- 🌐 GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-pozuelo-de-alarcon
- 🦊 GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-pozuelo-de-alarcon
- Cada push nun llau refléxase nel otru con `git push --mirror` (GitHub Actions
  y GitLab CI). Como espeyar referencies **nun crea commits nuevos**, nun hai bucles.
- En local: `scripts/mirror_sync.sh` sincroniza en dambes direuciones (fusiona si diverxen).
- Detalle, secretu necesarios y verificación: ver `Guia_bable.md` §9 y `docs/MIRROR_VERIFICACION.md`.

## Amestar o corrixir un contautu

Edita `datos_contactos.csv` con un editor de testu (columnes dixebraes por `;`):
`id;nombre;tipo;categoria;persona_referencia;cargo;telefono;email;direccion;web;horario;notas;fuente`
Guarda en UTF-8 y llistu: dambes versiones véenlu al intre. Ver la guía §6.

## Llicencia

MIT — ver `LICENSE`. Proyeutu ciudadanu d'ayuda; nun ye un productu oficial del
Conceyu d'Pozuelo de Alarcón. Marques y nomes institucionales pertenecen a los sos titulares.
