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

## Pruebas realizadas (2026-12-10)

- [x] **Pruebas del programa:** `bash tests/probar.sh` → TODO CORRECTO
      (Java 12/12 internos + .NET 11/11 internos; batería externa Java + .NET OK).
      El `.exe` de Windows además se ejecutó con Wine: `--probar` 11/11, exit 0.
- [ ] **GitHub → GitLab:** pendiente (ver resultado final abajo).
- [ ] **GitLab → GitHub:** pendiente (ver resultado final abajo).
- [ ] **Sincronización local:** `scripts/mirror_sync.sh --dry-run`.

## Resultado

Pendiente de las pruebas de espejo de esta release; este documento se actualiza
con los SHA reales tras verificar ambos sentidos y se vuelve a publicar en ambos
lados con `scripts/mirror_push.sh`.
