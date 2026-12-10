# Gida didaktikoa — Pozueloeko Udalaren Orri Horiak

Hasteko pertsonentzat urratsez urratseko gida. Azkenean ariketak 🧪 eta arazoen
konponbide-taula 🔧 dituzu. Beste bertsioak: [Español](Guia_espanol.md) ·
[English](Guia_english.md) · [Bable](Guia_bable.md).

---

## 1. Zer da programa hau?

Pozueloeko Udalaren **telefono-agenda bat kontsolan** da. Dozenaka web-orri ireki beharrean,
hitz bat idazten duzu (`movilidad`, `deportes`, izen bat…) eta berehala erakusten dizu:
erakundea, erreferentziazko pertsona eta kargua, telefonoa, posta elektronikoa, helbidea,
weba, ordutegia eta oharrak.

- **Interneterik gabe** funtzionatzen du: datuak `datos_contactos.csv` fitxategian daude
  (78 kontaktu, 2026-12-10ean pozuelodealarcon.org-en kontsultatua).
- **Bi bertsio biki** daude: Java Linuxerako eta .NET (C#) Windowserako, komando
  berdinak erabiliz. Irakurri zure sistemaren atala.
- ⚠️ Datuak **publikoak eta orientagarriak** dira. Izapide ofizial baten aurretik,
  berretsi [pozuelodealarcon.org](https://pozuelodealarcon.org)-en edo [egoitza elektronikoan](https://sede.pozuelodealarcon.es).
  Ez sartu inoiz datu pribaturik CSVan.

Nork gobernatzen du Udala (Tokiko Gobernu Batzordea, pozuelodealarcon.org-en arabera):
alkatea, **Paloma Tejero Toledo**, da Batzordearen burua; gainerako kideak dira **Miriam Picazo Alonso** (Lehen Alkateordea: Ingurumena, Etxebizitza eta Hiri Hobekuntza), **Lucía Emilia Molares Pérez** (Bigarren Alkateordea: Ekonomia, Ogasuna eta Digitalizazioa) eta **Almudena Ruiz Escudero** (Hirugarren Alkateordea: Kultura, Familia, Gizarte Politika eta Gazteria). Delegatutako beste zinegotzi batzuk dira Félix Alba Núñez (Bozeramailea eta Gobernuaren Koordinatzailea), María del Carmen Salas Pérez (Mugikortasuna), Susana Penedo Jiménez (Merkataritza, Enplegua eta Herritarren Arreta), Delfina Lafuente Veira (Administrazio Digitala), Juan Manuel Ruiz Boj (Gizarte Politika eta Adinekoak), Eva Cabello Rioja (Familia eta Desgaitasuna), Luis Magide Blanco (Kirola) eta Eduardo Vázquez de Parga Gaeta (Gazteria). Guztiak CSVan daude eta `--persona` erabiliz aurkitzen dira.

## 2. Baldintzak

| | Linux (Java) | Windows (.NET) |
|---|---|---|
| Behar duzu | Java 17 edo berriagoa (`java -version`) | Windows 10/11. Releaseko `.exe` erabiltzen baduzu, **ezer gehiago ez**. Konpilatzeko, .NET SDK 10 |
| Konpilatzeko | `javac` (JDKarekin dator) | `dotnet` terminalean |

Ez dakizu Java duzun? Ireki terminal bat eta idatzi `java -version`. «Command not found»
ateratzen bada, instalatu `default-jdk` paketea (Ubuntu/Debian: `sudo apt install default-jdk`)
edo erabili releaseko `.jar` Java ≥17 edozeinekin.

## 3. Instalazioa

### A aukera — deskargatutako releasea (eginen errazena)
1. Deskargatu releasearen ZIPa (`PaginasAmarillasAytoPozuelo-v1.0.0.zip`).
2. Deskonprimitu nonahi (adib.: `~/Documentos/paginas-amarillas-ayuntamiento-pozuelo-de-alarcon`).
3. **Garrantzitsua:** utzi `datos_contactos.csv` exekutagarrien ondoan (horrela dator).

### B aukera — kodetik (GitHub/GitLab)
```bash
git clone https://github.com/BENDER35/paginas-amarillas-ayuntamiento-pozuelo-de-alarcon.git
cd paginas-amarillas-ayuntamiento-pozuelo-de-alarcon
bash scripts/compilar.sh        # dist/*.jar eta Windowseko .exe sortzen ditu
```

## 4. Erabilera Linuxen (Java)

```bash
./paginas-amarillas-pozuelo.sh                  # menu interaktiboa
./paginas-amarillas-pozuelo.sh --listar         # 44 fitxak ikusi
./paginas-amarillas-pozuelo.sh --buscar movilidad
./paginas-amarillas-pozuelo.sh --persona "Paloma Tejero"
./paginas-amarillas-pozuelo.sh --categoria Deportes
./paginas-amarillas-pozuelo.sh --telefono 91452
./paginas-amarillas-pozuelo.sh --detalle 15     # Udaltzaingoa
```
Abiarazlerik gabe: `javac -encoding UTF-8 -d java java/PaginasAmarillasPozuelo.java` eta gero
`java -cp java PaginasAmarillasPozuelo --buscar biblioteca`.
Jarrarekin: `java -jar dist/PaginasAmarillasPozuelo.jar --listar`.

## 5. Erabilera Windowsean (.NET)

```bat
buscar-pozuelo.cmd                              :: menu interaktiboa
buscar-pozuelo.cmd --buscar movilidad
buscar-pozuelo.ps1 --persona "Miriam Picazo"    :: PowerShell-etik
PaginasAmarillasAytoPozuelo.exe --listar        :: releaseko exekutagarria
```
Kodetik: ireki terminal bat `dotnet\PaginasAmarillasAytoPozuelo` karpetan eta exekutatu
`dotnet run -- --buscar deportes`.

## 6. Datuak ulertzea eta editatzea (datos_contactos.csv)

Lerro bakoitza fitxa bat da; zutabeak `;` (puntu eta koma) bidez banatzen dira:
```
id;nombre;tipo;categoria;persona_referencia;cargo;telefono;email;direccion;web;horario;notas;fuente
8;Policía Municipal de Pozuelo de Alarcón;Servicio esencial;Seguridad;Jefatura de Policía Municipal;Jefatura;092 / 91 351 18 18;—;C/ San Juan de la Cruz 4, 28223 Pozuelo de Alarcón;https://www.pozuelodealarcon.org/seguridad-ciudadana;24 h;Emergencias generales 112;pozuelodealarcon.org - Directorio de servicios
```
Harreman bat gehitzeko: kopiatu lerro bat, aldatu `id` berri batera (45, 46…), bete eremuak
eta gorde **UTF-8an** (Bloke-oharrean/Gedit-en aukeratu «UTF-8» gordetzean). Ez erabili `;` eremu
baten barruan; erabili komak. Berehala bilatu ahal izango duzu.

Trikimailua: bilaketak **maiuskulak eta azentuak baztertzen ditu**: `POZUELO` = `Pozuelo de Alarcón` = `pozuelo`.

## 7. Emaitzak esportatzea

```bash
./paginas-amarillas-pozuelo.sh --buscar Pozuelo --exportar json resultados.json
./paginas-amarillas-pozuelo.sh --categoria Cultura --exportar vcf cultura.vcf
buscar-pozuelo.cmd --exportar csv todos.csv
```
Formatuak: `txt` (fitxak), `csv` (kalkulu-orria), `json` (beste aplikazioetarako) eta `vcf`
(mugikorrean/helbide-liburuan inportatzen diren txartelak). Iragazki bat aurretik jartzen baduzu,
iragazki hori bakarrik esportatzen da.

## 8. Funtzionatzen duela probatzea

```bash
./paginas-amarillas-pozuelo.sh --probar     # barne-proba azkarra
bash tests/probar.sh                      # Java + .NET bateria osoa
```
`RESULTADO: TODO CORRECTO ✔` amaitu behar du. Windowsean `.exe`ak ere badu `--probar`
(gainera, Windowseko binarioa Wine-rekin exekutatuz egiaztatua).

## 9. GitHub ⇄ GitLab: ispilu automatiko bidirekzionala

Proiektua bi lekutan bizi da aldi berean eta **bere kabuz sinkronizatzen dira**:
GitHub (`BENDER35/paginas-amarillas-ayuntamiento-pozuelo-de-alarcon`) eta GitLab
(`BENDER_5000/paginas-amarillas-ayuntamiento-pozuelo-de-alarcon`).

- **Automatikoa hodeian:** GitHubera egindako push batek `.github/workflows/mirror-a-gitlab.yml`
  abiarazten du (`GITLAB_MIRROR_TOKEN` sekretua erabiltzen du) eta GitLabera egindako push
  batek `.gitlab-ci.yml`-ko `mirror-a-github` lana abiarazten du (`GITHUB_TOKEN` aldagaia).
  Biek `git push --mirror` egiten dute: adarrak eta etiketak kopiatzen dituzte **commit berririk
  sortu gabe**, beraz ez da begizta infiniturik osatzen (beste aldeak commit hori jada du).
  Gainera, `.github/workflows/espejo-gitlab-a-github-programado.yml` 15 minuturo exekutatzen da
  eta GitLabek aurreratua duena GitHubera islatzen du (fast-forward soilik; dibergente badago
  ez du ezer ukitzen). Horrela ispiluak funtzionatzen jarraitzen du GitLab CIko runneren kuota
  agortuta dagoenean ere.
- **Zure ordenagailuan:** `bash scripts/mirror_push.sh` (bi aldeetara igo) eta
  `bash scripts/mirror_sync.sh` (bidirekzionala: alde bat aurrerago badago bestera bultzatzen du;
  biek commit berriak badituzte, fusionatu eta emaitza igotzen du).
- **Klona berri batean martxan jartzea:** gehitu bi urrunekoak eta sekretuak:
  ```bash
  git remote add origin https://github.com/BENDER35/paginas-amarillas-ayuntamiento-pozuelo-de-alarcon.git
  git remote add gitlab https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-pozuelo-de-alarcon.git
  ```
  GitHub → Ezarpenak → *Secrets and variables → Actions*: `GITLAB_MIRROR_TOKEN`
  (GitLab tokena, `api`/`write_repository` baimenarekin).
  GitLab → Ezarpenak → *CI/CD → Variables*: `GITHUB_TOKEN` (GitHub PAT `repo` escopearekin, maskaratua).
  Sekretu bat falta bada, ispiluak ohartarazpen batekin saltatzen du (CIak ez du huts egiten).
- **Egiaztatzea:** egin commit bat alde batean, begiratu bestearen ekintza/pipelinea eta alderatu
  SHA (`git ls-remote https://github.com/…` vs `…gitlab.com/…`). Release honen egiaztapenaren
  erregistroa: `docs/MIRROR_VERIFICACION.md`.

## 10. Ariketak 🧪 (praktikatzeko)

1. Zerrendatu guztia eta zenbatu zenbat kirol instalazio dauden (`--categoria Deportes`).
2. Bilatu Mugikortasunaren erreferentziazko pertsona. Zein kargu du?
3. Bilatu `informacion` azenturik gabe. Funtzionatzen du? Zergatik?
4. Esportatu Kulturako fitxak VCFra eta inportatu zure mugikorra.
5. Gehitu praktika-harreman asmatu bat (id 99), bilatu eta gero ezabatu.
6. Egin proba-commit bat GitLaben soilik eta egiaztatu GitHubera bere kabuz iristen dela.
7. Exekutatu `--buscar zzzznoexiste`: 1 kodearekin irteten da. Erabili script bateko `if`ean.

## 11. Arazoen konponbidea 🔧

| Sintoma | Konponbidea |
|---|---|
| «java: command not found» | Instalatu JDK bat (`default-jdk`) edo erabili `.jar` dagoen Java ≥17 edozeinekin. |
| «ez da aurkitu datos_contactos.csv» | Utzi CSV exekutagarria/jarraren ondoan, edo pasa `--csv bidea`. Abiarazlea bere kabuz aurkitzen du. |
| Emaitzarik gabe | Probatu hitz laburrago bat azenturik gabe: `--buscar policia`. |
| `.exe`ak ez du irekitzen | Windows 10/11 behar duzu (win-x64). Konpilatzeko instalatu .NET SDK 10 eta erabili `buscar-pozuelo.cmd`. |
| Datu bat webgunean aldatu da | Editatu `datos_contactos.csv` (§6), gorde UTF-8an eta egin commit `scripts/mirror_push.sh` erabiliz. |

## 12. Pribatutasuna eta erabilera ona

pozuelodealarcon.org-eko gidaliberro ofizialean argitaratutako kargu publikoak eta zerbitzu/zentralita
telefonoak soilik daude. Akats bat antzematen baduzu (adibidez, zinegotzordetza baten aldaketa),
zuzen ezazu lerroa `fuente`-n URL ofiziala jarriz eta igo: ispiluak GitHubera eta GitLabera hedatuko du.
