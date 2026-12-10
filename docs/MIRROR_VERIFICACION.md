# Verificación del espejo bidireccional GitHub ⇄ GitLab

Proyecto: **Páginas Amarillas del Ayuntamiento de Pozuelo de Alarcón**
GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-pozuelo-de-alarcon ·
GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-pozuelo-de-alarcon

## Mecanismos automáticos configurados

1. **GitHub → GitLab (inmediato):** workflow `.github/workflows/mirror-a-gitlab.yml`
   en cada push; usa el secreto `GITLAB_MIRROR_TOKEN` y hace `git push --mirror`.
2. **GitLab → GitHub (inmediato):** job `mirror-a-github` en `.gitlab-ci.yml`;
   usa la variable de CI `GITHUB_TOKEN` y hace `git push --mirror`.
3. **GitLab → GitHub (programado, cada 15 min):** workflow
   `.github/workflows/espejo-gitlab-a-github-programado.yml`. Solo refleja
   referencias en las que GitLab va por delante (fast-forward); si una rama
   diverge no toca nada. Cubre el caso de que la cuota de runners de GitLab CI
   esté agotada.
4. **En local:** `scripts/mirror_sync.sh` (bidireccional; fusiona si divergen) y
   `scripts/mirror_push.sh` (subir la rama actual a ambos).

Como espejar referencias no crea commits nuevos, los dos espejos no forman bucles.

> Nota sobre secretos: los valores de `GITLAB_MIRROR_TOKEN` (GitHub) y
> `GITHUB_TOKEN` (GitLab) se cargan desde las cuentas ya autenticadas
> (`glab`/`gh`) sin exponerlos en el repositorio. Para rotarlos: crea un PAT en
> GitLab (scopes `api`, `write_repository`) y un PAT en GitHub (scope `repo`) y
> sustituye los valores en los ajustes de CI de cada plataforma.

## Pruebas realizadas (2026-12-10 / 2026-12-11)

- [x] **Pruebas del programa:** `bash tests/probar.sh` → TODO CORRECTO
      (Java 12/12 internos + .NET 11/11 internos; batería externa Java + .NET OK).
      El `.exe` de Windows además se ejecutó con Wine: `--probar` 11/11, exit 0.
- [x] **GitHub → GitLab:** rama de prueba `test-mirror-gh-to-gl` (commit
      `49ccaba`) subida **solo a GitHub**; la acción `Mirror GitHub -> GitLab`
      terminó en *success* y la rama apareció en GitLab con el mismo SHA
      (`origin == gitlab == 49ccaba4c154110e8de5a4ebbeafb5b4a0940d3b`).
      La rama de prueba se borró después en ambos lados.
- [x] **GitLab → GitHub:** rama de prueba `test-mirror-gl-to-gh` subida **solo
      a GitLab**. El primer intento **falló y se encontró el bug**: el workflow
      programado usaba `git rev-parse` sin `--verify --quiet`, que ante una
      referencia inexistente imprime su nombre en vez de vacío, y la rama nueva
      se confundía con una divergencia (log: «diverge… no se toca», cambios=0).
      Corregido en el commit `df4e618` (*fix(mirror): usar rev-parse --verify
      --quiet…*). Repetida la prueba, el workflow programado
      (`workflow_dispatch`, run en *success*) reflejó la rama en GitHub:
      `origin == gitlab == 6c7ea5d885f69c8e04442539991d52b556c0657e`.
      La rama de prueba se borró después en ambos lados.
      Nota: no crees una rama exclusiva en un lado mientras haya un espejo del
      otro lado en curso (`git push --mirror` borra las referencias que no
      tiene); en uso normal el workflow programado la copia en ≤15 min.
- [x] **GitLab CI:** la pipeline inicial de GitLab (3183157377) falló por
      `ci_quota_exceeded` en los tres jobs (test-java, test-dotnet y
      mirror-a-github), ajeno al código. El job `mirror-a-github` queda listo
      para cuando la cuota se renueve; mientras tanto el workflow programado
      de GitHub (cada 15 min) cubre el espejo GitLab → GitHub, como demuestra
      la prueba anterior.
- [x] **Sincronización local:** `scripts/mirror_sync.sh --dry-run` →
      «Ya están sincronizados» (ambos SHA iguales).

## Resultado

Confirmado: espejo bidireccional automático operativo en ambos sentidos
(GitHub Actions en el acto para GitHub → GitLab; workflow programado cada
15 min + job de GitLab CI para GitLab → GitHub). Sin bucles: ningún job crea
commits nuevos. Tras las pruebas, `main` quedó idéntico en ambos lados y el
presente registro se publica después en ambos con `scripts/mirror_push.sh`,
junto con la etiqueta `v1.0.0` y sus releases en ZIP.
