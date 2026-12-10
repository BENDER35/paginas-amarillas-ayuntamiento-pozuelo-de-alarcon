# Guía didáctica — Páxines Amarilles del Conceyu d'Pozuelo de Alarcón

Guía pasu a pasu, pa persones que empiecen. Al final tienes exercicios 🧪 y un
solucionador de problemes 🔧. Otres versiones: [Español](Guia_espanol.md) ·
[English](Guia_english.md) · [Euskera](Guia_euskera.md).

---

## 1. ¿Qué ye esti programa?

Ye una **axenda telefónica de consola** del Conceyu d'Pozuelo de Alarcón. En vez d'abrir
decenes de páxines web, escribes una pallabra (`movilidad`, `deportes`, un nome…)
y amósate al instante: organismu, persona de referencia y cargu, telefónu,
e-mail, direición, web, horariu y notes.

- Funciona **ensin internet**: los datos tán nel ficheru `datos_contactos.csv`
  (78 contautos, consultaos en pozuelodealarcon.org el 2026-12-10).
- Hai **dos versiones ximielgues**: Java pa Linux y .NET (C#) pa Windows, coles
  mesmes órdenes. Lee la seición del to sistema.
- ⚠️ Son datos **públicos y orientativos**. Enantes d'un trámite oficial, confírmalos en
  [pozuelodealarcon.org](https://pozuelodealarcon.org) o na [sede electrónica](https://sede.pozuelodealarcon.es).
  Nunca metas datos privaos nel CSV.

Quién manda nel Conceyu (Xunta de Gobiernu Llocal, según pozuelodealarcon.org):
l'alcaldesa **Paloma Tejero Toledo** preside la Xunta; complétenla **Miriam Picazo Alonso** (Primer Teniente d'Alcalde: Mediu Ambiente, Vivienda y Embellecimiento), **Lucía Emilia Molares Pérez** (Segunda Teniente: Economía, Facienda y Dixitalización) y **Almudena Ruiz Escudero** (Tercera Teniente: Cultura, Familia, Política Social y Mocedá). Amás tán, ente otros delegaos, Félix Alba Núñez (Portavoz y Coordinador del Gobiernu), María del Carmen Salas Pérez (Movilidá), Susana Penedo Jiménez (Comerciu, Emplegu y Atención al Ciudadanu), Delfina Lafuente Veira (Alministración Dixital), Juan Manuel Ruiz Boj (Política Social y Mayores), Eva Cabello Rioja (Familia y Discapacidá), Luis Magide Blanco (Deportes) y Eduardo Vázquez de Parga Gaeta (Mocedá). Toos tán nel CSV y atópense con `--persona`.

## 2. Requisitos

| | Linux (Java) | Windows (.NET) |
|---|---|---|
| Precises | Java 17 o posterior (`java -version`) | Windows 10/11. Si uses el `.exe` de la release, **nada más**. Si compiles, .NET SDK 10 |
| Pa compilar | `javac` (incluyíu nel JDK) | `dotnet` na terminal |

¿Nun sabes si tienes Java? Abri una terminal y escribe `java -version`. Si sale
«command not found», instala'l paquete `default-jdk` (Ubuntu/Debian:
`sudo apt install default-jdk`) o usa'l `.jar` de la release con cualquier Java ≥17.

## 3. Instalación

### Opción A — release descargada (lo más fácil)
1. Descarga'l ZIP de la release (`PaginasAmarillasAytoPozuelo-v1.0.0.zip`).
2. Descomprímilu onde quieras (p. ex. `~/Documentos/paginas-amarillas-ayuntamiento-pozuelo-de-alarcon`).
3. **Importante:** dexa `datos_contactos.csv` xuntu a los executables (ya vien asina).

### Opción B — dende'l códigu (GitHub/GitLab)
```bash
git clone https://github.com/BENDER35/paginas-amarillas-ayuntamiento-pozuelo-de-alarcon.git
cd paginas-amarillas-ayuntamiento-pozuelo-de-alarcon
bash scripts/compilar.sh        # crea dist/*.jar y el .exe de Windows
```

## 4. Usu en Linux (Java)

```bash
./paginas-amarillas-pozuelo.sh                  # menú interactivu
./paginas-amarillas-pozuelo.sh --listar         # ver les 44 fices
./paginas-amarillas-pozuelo.sh --buscar movilidad
./paginas-amarillas-pozuelo.sh --persona "Paloma Tejero"
./paginas-amarillas-pozuelo.sh --categoria Deportes
./paginas-amarillas-pozuelo.sh --telefono 91452
./paginas-amarillas-pozuelo.sh --detalle 15     # Policía Llocal
```
Ensin llanzador: `javac -encoding UTF-8 -d java java/PaginasAmarillasPozuelo.java` y llueu
`java -cp java PaginasAmarillasPozuelo --buscar biblioteca`.
Col jar: `java -jar dist/PaginasAmarillasPozuelo.jar --listar`.

## 5. Usu en Windows (.NET)

```bat
buscar-pozuelo.cmd                              :: menú interactivu
buscar-pozuelo.cmd --buscar movilidad
buscar-pozuelo.ps1 --persona "Miriam Picazo"    :: dende PowerShell
PaginasAmarillasAytoPozuelo.exe --listar        :: executable de la release
```
Dende'l códigu: abri una terminal en `dotnet\PaginasAmarillasAytoPozuelo` y executa
`dotnet run -- --buscar deportes`.

## 6. Entender y editar los datos (datos_contactos.csv)

Cada llinia ye una ficha; les columnes van dixebraes por `;` (puntu y coma), asina:
```
id;nombre;tipo;categoria;persona_referencia;cargo;telefono;email;direccion;web;horario;notas;fuente
8;Policía Municipal de Pozuelo de Alarcón;Servicio esencial;Seguridad;Jefatura de Policía Municipal;Jefatura;092 / 91 351 18 18;—;C/ San Juan de la Cruz 4, 28223 Pozuelo de Alarcón;https://www.pozuelodealarcon.org/seguridad-ciudadana;24 h;Emergencias generales 112;pozuelodealarcon.org - Directorio de servicios
```
Pa amestrar un contautu: copia una llinia, camuda'l `id` por unu nuevu (45, 46…),
rellena los campos y guarda **en UTF-8** (nel Bloc de notes/Gedit elixi «UTF-8» al
guardar). Nun uses `;` dientro d'un campu; usa comes. Al intre podrás buscalu.

Trucu: la busca **ignora mayúscules y acentos**: `POZUELO` = `Pozuelo de Alarcón` = `pozuelo`.

## 7. Exportar resultaos

```bash
./paginas-amarillas-pozuelo.sh --buscar Pozuelo --exportar json resultados.json
./paginas-amarillas-pozuelo.sh --categoria Cultura --exportar vcf cultura.vcf
buscar-pozuelo.cmd --exportar csv todos.csv
```
Formatos: `txt` (fiches), `csv` (fueya de cálculu), `json` (pa otres apps) y
`vcf` (tarxetes qu'importes nel móvil/llibreta de direiciones). Si pones
primero un filtru, esporta solu esi filtru.

## 8. Probar que funciona

```bash
./paginas-amarillas-pozuelo.sh --probar     # prueba interna rápida
bash tests/probar.sh                      # batería completa Java + .NET
```
Debe terminar en `RESULTADO: TODO CORRECTO ✔`. En Windows, el `.exe` tamién trae
`--probar` (verificáu amás executando el binariu de Windows con Wine).

## 9. GitHub ⇄ GitLab: espeyu bidireccional automáticu

El proyeutu vive en dos sitios a la vegada y **sincronícense solos**:
GitHub (`BENDER35/paginas-amarillas-ayuntamiento-pozuelo-de-alarcon`) y GitLab
(`BENDER_5000/paginas-amarillas-ayuntamiento-pozuelo-de-alarcon`).

- **Automáticu na nube:** un push a GitHub dispara `.github/workflows/mirror-a-gitlab.yml`
  (usa'l secretu `GITLAB_MIRROR_TOKEN`) y un push a GitLab dispara'l trabayu
  `mirror-a-github` de `.gitlab-ci.yml` (usa la variable `GITHUB_TOKEN`).
  Dambos facen `git push --mirror`: copien rames y etiquetes **ensin crear commits**, por eso
  nun se formen bucles infinitos (l'otru llau yá tien esi mesmu commit).
  Amás, `.github/workflows/espejo-gitlab-a-github-programado.yml` execútase cada
  15 minutos y reflésxase en GitHub lo que GitLab tenga de más (solo fast-forward;
  si hubiera diverxencia nun toca nada). Asina l'espeyu funciona mesmo si la
  cuota de runners de GitLab CI ta escosada.
- **Nel to ordenador:** `bash scripts/mirror_push.sh` (xubir a dambos) y
  `bash scripts/mirror_sync.sh` (bidireccional: si un llau va per delantre empuja al
  otru; si los dos tienen commits nuevos, fúndelos y xube'l resultáu).
- **Ponerlo en marcha nun clon nuevu:** amestá los dos remotos y los secretos:
  ```bash
  git remote add origin https://github.com/BENDER35/paginas-amarillas-ayuntamiento-pozuelo-de-alarcon.git
  git remote add gitlab https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-pozuelo-de-alarcon.git
  ```
  GitHub → Axustes → *Secrets and variables → Actions*: `GITLAB_MIRROR_TOKEN`
  (token de GitLab con permisu `api`/`write_repository`).
  GitLab → Axustes → *CI/CD → Variables*: `GITHUB_TOKEN` (PAT de GitHub con scope `repo`, enmascarada).
  Si falta un secretu, l'espeyu omítese con un avisu (la CI nun falla).
- **Verificar:** fai un commit nun llau, mira l'aición/pipeline del otru y compara
  el SHA (`git ls-remote https://github.com/…` vs `…gitlab.com/…`). Rexistru de la
  verificación d'esta release: `docs/MIRROR_VERIFICACION.md`.

## 10. Exercicios 🧪 (pa practicar)

1. Llista todo y cunta cuántes instalaciones deportives hai (`--categoria Deportes`).
2. Busca la persona de referencia de Movilidá. ¿Qué cargu tien?
3. Busca `informacion` ensin acentu. ¿Funciona? ¿Por qué?
4. Esporta les fiches de Cultura a VCF ya impórtales nel to móvil.
5. Amesta un contautu inventáu de práutiques (id 99) y búscalu; llueu bórralu.
6. Fai un commit de prueba solo en GitLab y comprueba que llega a GitHub solo.
7. Executa `--buscar zzzznoexiste`: sale códigu 1. Úsalu nun `if` d'un script.

## 11. Solucionador de problemes 🔧

| Síntoma | Solución |
|---|---|
| «java: command not found» | Instala un JDK (`default-jdk`) o usa'l `.jar` con cualquier Java ≥17 instaláu. |
| «nun s'atopó datos_contactos.csv» | Dexa'l CSV xuntu al executable/jar, o pasa `--csv ruta`. El llanzador yá lo llocaliza. |
| Ensin resultaos | Prueba una pallabra más corta y ensin acentos: `--buscar policia`. |
| El `.exe` nun abre | Precises Windows 10/11 (win-x64). Pa compilar, instala'l .NET SDK 10 y usa `buscar-pozuelo.cmd`. |
| Un datu camudó na web | Edita `datos_contactos.csv` (§6), guarda en UTF-8 y fai commit con `scripts/mirror_push.sh`. |

## 12. Privacidá y bon usu

Solo hai cargos públicos y teléfonos de serviciu/centralina publicaos nel llistín
oficial de pozuelodealarcon.org. Si detectes un error (p. ex., un cambiu de conceyalía),
corrixe la fila cola URL oficial en `fuente` y xúbelu: l'espeyu propagarálu a
GitHub y GitLab.
