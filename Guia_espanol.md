# Guía didáctica — Páginas Amarillas del Ayuntamiento de Pozuelo de Alarcón

Guía paso a paso, para personas que empiezan. Al final tienes ejercicios 🧪 y un
solucionador de problemas 🔧. Otras versiones: [English](Guia_english.md) ·
[Euskera](Guia_euskera.md) · [Bable](Guia_bable.md).

---

## 1. ¿Qué es este programa?

Es una **agenda telefónica de consola** del Ayuntamiento de Pozuelo de Alarcón. En vez de abrir
decenas de páginas web, escribes una palabra (`movilidad`, `deportes`, un nombre…)
y te muestra al instante: organismo, persona de referencia y cargo, teléfono,
e-mail, dirección, web, horario y notas.

- Funciona **sin internet**: los datos van en el fichero `datos_contactos.csv`
  (78 contactos, consultados en pozuelodealarcon.org el 2026-12-10).
- Hay **dos versiones gemelas**: Java para Linux y .NET (C#) para Windows, con las
  mismas órdenes. Lee la sección de tu sistema.
- ⚠️ Son datos **públicos y orientativos**. Antes de un trámite oficial, confírmalos en
  [pozuelodealarcon.org](https://pozuelodealarcon.org) o en la [sede electrónica](https://sede.pozuelodealarcon.es).
  Nunca metas datos privados en el CSV.

Quién manda en el Ayuntamiento (Junta de Gobierno Local, según pozuelodealarcon.org):
la alcaldesa **Paloma Tejero Toledo** preside la Junta; la completan **Miriam Picazo Alonso** (Primera Teniente de Alcalde: Medio Ambiente, Vivienda y Embellecimiento), **Lucía Emilia Molares Pérez** (Segunda Teniente: Economía, Hacienda y Digitalización) y **Almudena Ruiz Escudero** (Tercera Teniente: Cultura, Familia, Política Social y Juventud). Además están, entre otros delegados, Félix Alba Núñez (Portavoz y Coordinador del Gobierno), María del Carmen Salas Pérez (Movilidad), Susana Penedo Jiménez (Comercio, Empleo y Atención al Ciudadano), Delfina Lafuente Veira (Administración Digital), Juan Manuel Ruiz Boj (Política Social y Mayores), Eva Cabello Rioja (Familia y Discapacidad), Luis Magide Blanco (Deportes) y Eduardo Vázquez de Parga Gaeta (Juventud). Todos están en el CSV y se encuentran con `--persona`.

## 2. Requisitos

| | Linux (Java) | Windows (.NET) |
|---|---|---|
| Necesitas | Java 17 o posterior (`java -version`) | Windows 10/11. Si usas el `.exe` de la release, **nada más**. Si compilas, .NET SDK 10 |
| Para compilar | `javac` (incluido en el JDK) | `dotnet` en la terminal |

¿No sabes si tienes Java? Abre una terminal y escribe `java -version`. Si sale
«command not found», instala el paquete `default-jdk` (Ubuntu/Debian:
`sudo apt install default-jdk`) o usa el `.jar` de la release con cualquier Java ≥17.

## 3. Instalación

### Opción A — release descargada (lo más fácil)
1. Descarga el ZIP de la release (`PaginasAmarillasAytoPozuelo-v1.0.0.zip`).
2. Descomprímelo donde quieras (p. ej. `~/Documentos/paginas-amarillas-ayuntamiento-pozuelo-de-alarcon`).
3. **Importante:** deja `datos_contactos.csv` junto a los ejecutables (ya viene así).

### Opción B — desde el código (GitHub/GitLab)
```bash
git clone https://github.com/BENDER35/paginas-amarillas-ayuntamiento-pozuelo-de-alarcon.git
cd paginas-amarillas-ayuntamiento-pozuelo-de-alarcon
bash scripts/compilar.sh        # crea dist/*.jar y el .exe de Windows
```

## 4. Uso en Linux (Java)

```bash
./paginas-amarillas-pozuelo.sh                  # menú interactivo
./paginas-amarillas-pozuelo.sh --listar         # ver las 78 fichas
./paginas-amarillas-pozuelo.sh --buscar movilidad
./paginas-amarillas-pozuelo.sh --persona "Paloma Tejero"
./paginas-amarillas-pozuelo.sh --categoria Deportes
./paginas-amarillas-pozuelo.sh --telefono 91452
./paginas-amarillas-pozuelo.sh --detalle 8      # Policía Municipal
```
Sin lanzador: `javac -encoding UTF-8 -d java java/PaginasAmarillasPozuelo.java` y luego
`java -cp java PaginasAmarillasPozuelo --buscar biblioteca`.
Con el jar: `java -jar dist/PaginasAmarillasPozuelo.jar --listar`.

## 5. Uso en Windows (.NET)

```bat
buscar-pozuelo.cmd                              :: menú interactivo
buscar-pozuelo.cmd --buscar movilidad
buscar-pozuelo.ps1 --persona "Miriam Picazo"    :: desde PowerShell
PaginasAmarillasAytoPozuelo.exe --listar        :: ejecutable de la release
```
Desde el código: abre una terminal en `dotnet\PaginasAmarillasAytoPozuelo` y ejecuta
`dotnet run -- --buscar deportes`.

## 6. Entender y editar los datos (datos_contactos.csv)

Cada línea es una ficha; las columnas van separadas por `;` (punto y coma), así:
```
id;nombre;tipo;categoria;persona_referencia;cargo;telefono;email;direccion;web;horario;notas;fuente
8;Policía Municipal de Pozuelo de Alarcón;Servicio esencial;Seguridad;Jefatura de Policía Municipal;Jefatura;092 / 91 351 18 18;—;C/ San Juan de la Cruz 4, 28223 Pozuelo de Alarcón;https://www.pozuelodealarcon.org/seguridad-ciudadana;24 h;Emergencias generales 112;pozuelodealarcon.org - Directorio de servicios
```
Para añadir un contacto: copia una línea, cambia el `id` por uno nuevo (79, 80…),
rellena los campos y guarda **en UTF-8** (en el Bloc de notas/Gedit elige «UTF-8» al
guardar). No uses `;` dentro de un campo; usa comas. Al instante podrás buscarlo.

Truco: la búsqueda **ignora mayúsculas y acentos**: `POZUELO` = `Pozuelo de Alarcón` = `pozuelo`.

## 7. Exportar resultados

```bash
./paginas-amarillas-pozuelo.sh --buscar Pozuelo --exportar json resultados.json
./paginas-amarillas-pozuelo.sh --categoria Cultura --exportar vcf cultura.vcf
buscar-pozuelo.cmd --exportar csv todos.csv
```
Formatos: `txt` (fichas), `csv` (hoja de cálculo), `json` (para otras apps) y
`vcf` (tarjetas que se importan en el móvil/libreta de direcciones). Si pones
primero un filtro, se exporta solo ese filtro.

## 8. Probar que funciona

```bash
./paginas-amarillas-pozuelo.sh --probar     # prueba interna rápida
bash tests/probar.sh                      # batería completa Java + .NET
```
Debe terminar en `RESULTADO: TODO CORRECTO ✔`. En Windows, el `.exe` también trae
`--probar` (verificado además ejecutando el binario de Windows con Wine).

## 9. GitHub ⇄ GitLab: espejo bidireccional automático

El proyecto vive en dos sitios a la vez y **se sincronizan solos**:
GitHub (`BENDER35/paginas-amarillas-ayuntamiento-pozuelo-de-alarcon`) y GitLab
(`BENDER_5000/paginas-amarillas-ayuntamiento-pozuelo-de-alarcon`).

- **Automático en la nube:** un push a GitHub dispara `.github/workflows/mirror-a-gitlab.yml`
  (usa el secreto `GITLAB_MIRROR_TOKEN`) y un push a GitLab dispara el job
  `mirror-a-github` de `.gitlab-ci.yml` (usa la variable `GITHUB_TOKEN`).
  Ambos hacen `git push --mirror`: copian ramas y tags **sin crear commits**, por eso
  no se forman bucles infinitos (el otro lado ya tiene ese mismo commit).
  Además, `.github/workflows/espejo-gitlab-a-github-programado.yml` se ejecuta cada
  15 minutos y refleja en GitHub lo que GitLab tenga de más (solo fast-forward;
  si hubiera divergencia no toca nada). Así el espejo funciona incluso si la
  cuota de runners de GitLab CI está agotada.
- **En tu ordenador:** `bash scripts/mirror_push.sh` (subir a ambos) y
  `bash scripts/mirror_sync.sh` (bidireccional: si un lado va por delante empuja al
  otro; si los dos tienen commits nuevos, los fusiona y sube el resultado).
- **Ponerlo en marcha en un clon nuevo:** añade los dos remotos y los secretos:
  ```bash
  git remote add origin https://github.com/BENDER35/paginas-amarillas-ayuntamiento-pozuelo-de-alarcon.git
  git remote add gitlab https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-pozuelo-de-alarcon.git
  ```
  GitHub → Ajustes → *Secrets and variables → Actions*: `GITLAB_MIRROR_TOKEN`
  (token de GitLab con permiso `api`/`write_repository`).
  GitLab → Ajustes → *CI/CD → Variables*: `GITHUB_TOKEN` (PAT de GitHub con scope `repo`, enmascarada).
  Si un secreto falta, el espejo se omite con un aviso (la CI no falla).
- **Verificar:** haz un commit en un lado, mira la acción/pipeline del otro y compara
  el SHA (`git ls-remote https://github.com/…` vs `…gitlab.com/…`). Registro de la
  verificación de esta release: `docs/MIRROR_VERIFICACION.md`.

## 10. Ejercicios 🧪 (para practicar)

1. Lista todo y cuenta cuántas instalaciones deportivas hay (`--categoria Deportes`).
2. Busca a la persona de referencia de Movilidad. ¿Qué cargo tiene?
3. Busca `informacion` sin acento. ¿Funciona? ¿Por qué?
4. Exporta las fichas de Cultura a VCF e impórtalas en tu móvil.
5. Añade un contacto inventado de prácticas (id 99) y búscalo; luego bórralo.
6. Haz un commit de prueba solo en GitLab y comprueba que llega a GitHub solo.
7. Ejecuta `--buscar zzzznoexiste`: sale código 1. Úsalo en un `if` de un script.

## 11. Solucionador de problemas 🔧

| Síntoma | Solución |
|---|---|
| «java: command not found» | Instala un JDK (`default-jdk`) o usa el `.jar` con cualquier Java ≥17 instalado. |
| «no se encontró datos_contactos.csv» | Deja el CSV junto al ejecutable/jar, o pasa `--csv ruta`. El lanzador ya lo localiza. |
| Sin resultados | Prueba una palabra más corta y sin acentos: `--buscar policia`. |
| El `.exe` no abre | Necesitas Windows 10/11 (win-x64). Para compilar, instala el .NET SDK 10 y usa `buscar-pozuelo.cmd`. |
| Un dato cambió en la web | Edita `datos_contactos.csv` (§6), guarda en UTF-8 y haz commit con `scripts/mirror_push.sh`. |

## 12. Privacidad y buen uso

Solo hay cargos públicos y teléfonos de servicio/centralita publicados en el listín
oficial de pozuelodealarcon.org. Si detectas un error (por ejemplo, un cambio de concejalía),
corrige la fila con la URL oficial en `fuente` y súbelo: el espejo lo propagará a
GitHub y GitLab.
