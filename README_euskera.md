# Pozueloeko Udalaren Orri Horiak

Pozuelo de Alarcón-eko Udalaren **harremanetarako datuak eta erreferentziazko pertsonak**
aurkituntzeko kontsola-bilatzailea: Alkateordetza (Paloma Tejero Toledo), Tokiko Gobernu
Batzordea eta bere delegatutako sailak, udal talde politikoak, Herritarren Arretarako
Bulegoak (OAC) eta 010 telefonoa, Udaltzaingoa eta 112 larrialdiak, kultura eta liburutegiak,
kirola, gizarte zerbitzuak eta adinekoak, enplegua, hezkuntza, ingurumena, etxebizitza,
osasuna eta ogasuna.
> ⚠️ **Egiaztatu datuak beti webgune ofizialean** ([pozuelodealarcon.org](https://pozuelodealarcon.org) /
> [egoitza elektronikoa](https://sede.pozuelodealarcon.es)) erabilera ofizialaren aurretik.
> Erregistroek `fuente` (iturria) zutabea dute (telefonia-gidalerroa eta orri ofizialak
> 2026-12-10ean kontsultatuak). Ez du daturik pertsonal pribaturik: soilik kargu
> publikoak, zentralitako/zerbitzuetako telefonoak eta webgune instituzionalak.

🌐 Hizkuntzak: [Español](README.md) · [English](README_english.md) · [Euskera](README_euskera.md) · [Bable/asturianu](README_bable.md)
📖 Gida didaktikoa: [Español](Guia_espanol.md) · [English](Guia_english.md) · [Euskera](Guia_euskera.md) · [Bable](Guia_bable.md)

## Bi bertsio, datu berdinak

| Plataforma | Teknologia | Karpeta | Bertsioaren exekutagarria |
|---|---|---|---|
| **Linux** | Java 17+ (OpenJDK 25ekin probatua) | `java/` | `PaginasAmarillasPozuelo.jar` |
| **Windows** | C# / .NET 10 | `dotnet/PaginasAmarillasAytoPozuelo/` | `PaginasAmarillasAytoPozuelo.exe` (win-x64) |

Biek **fitxategi bera** irakurtzen dute: `datos_contactos.csv` (puntu eta koma, UTF-8).
Datu bat behin zuzentzen duzu, eta bi programek ikusten dute.

## Erabilera azkarra

**Linux (Java)**
```bash
./paginas-amarillas-pozuelo.sh                  # menu interaktiboa
./paginas-amarillas-pozuelo.sh --listar
./paginas-amarillas-pozuelo.sh --buscar movilidad
```

**Windows (.NET)**
```bat
buscar-pozuelo.cmd                               :: menu interaktiboa
buscar-pozuelo.cmd --buscar movilidad
PaginasAmarillasAytoPozuelo.exe --persona "Paloma Tejero"
```

**Azentuak aukerakoak dira**: `pozuelo`, `policia`, `informacion` hitzek Pozuelo de Alarcón, Policía
eta información aurkitzen dituzte berdintsu (bilaketa normalizatua).

## Aukerak (berdinak Java-n eta .NET-en)

```
(aukerarik gabe)        Menu interaktiboa
--listar | -l           Harreman guztiak zerrendatu
--buscar <testua> | -b  Eremu guztietan bilatu
--categoria <testua>    Kategoria/motaren arabera iragazi (Deportes, Cultura…)
--persona <testua>      Erreferentziazko pertsona edo karguaren arabera bilatu
--telefono <testua>     Telefonoaren arabera bilatu (adib.: 91452)
--detalle <id>          Erregistro bat bere zenbakiz erakutsi
--exportar <fmt> <bidea> Emaitza esportatu: txt | csv | json | vcf (kontaktu-txartela)
--csv <bidea>           Beste datu-fitxategi bat erabili
--probar | --test       Barne-proba automatikoa (PASS/FAIL)
--version | -v          Bertsioa
--ayuda | -h            Laguntza
```

Irteera-kodeak: `0` ✅ aurkitua · `1` 🔍 emaitzarik gabe · `2` ❌ erabilera-errorea.
Scriptetan erabilgarria: `programa --buscar biblioteca || echo "ez dago"`.

## Iturritik konpilatu

```bash
bash scripts/compilar.sh     # dist/PaginasAmarillasPozuelo.jar eta win-x64 .exe sortzen ditu
bash tests/probar.sh         # proba-bateria osoa (Java + .NET)
```

## Egitura

```
datos_contactos.csv                  Datuak (iturri bakarra, eskuz editagarria)
java/PaginasAmarillasPozuelo.java     Linux bertsioa (fitxategi bakarra, mendekotasunik gabe)
dotnet/PaginasAmarillasAytoPozuelo/   Windows bertsioa (.NET 10, C# kontsola)
paginas-amarillas-pozuelo.sh          Linux abiarazlea
buscar-pozuelo.cmd / .ps1             Windows abiarazleak
scripts/compilar.sh                  Bi bertsioak konpilatzen ditu
scripts/mirror_push.sh / mirror_sync.sh  GitHub ⇄ GitLab ispilu
tests/probar.sh                      Proba automatikoak
.github/workflows/mirror-a-gitlab.yml, .gitlab-ci.yml   CI ispilu automatikoa
```

## GitHub ⇄ GitLab ispilu (automatikoa, noranzko bikoa)

- 🌐 GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-pozuelo-de-alarcon
- 🦊 GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-pozuelo-de-alarcon
- Alde bateko push bakoitza bestera islatzen da `git push --mirror` erabiliz (GitHub
  Actions eta GitLab CI). Erreferentziak islatzeak **ez du commit berririk sortzen**,
  beraz ez dago begiztarik.
- Tokian tokiko: `scripts/mirror_sync.sh` bi noranzkoetan sinkronizatzen du (dibergente
  bada, fusionatzen du).
- Xehetasunak, beharrezko sekretuak eta egiaztapena: ikusi `Guia_euskera.md` §9 eta `docs/MIRROR_VERIFICACION.md`.

## Harreman bat gehitu edo zuzendu

Editatu `datos_contactos.csv` testu-editore batekin (zutabeak `;` bidez banatuta):
`id;nombre;tipo;categoria;persona_referencia;cargo;telefono;email;direccion;web;horario;notas;fuente`
Gorde UTF-8an eta listo: bi bertsioek berehala ikusiko dute. Ikusi gida §6.

## Lizentzia

MIT — ikusi `LICENSE`. Herritarrei laguntzeko proiektua; ez da Pozueloeko Udalaren
produktua. Izen instituzionala bere titularrena da.
