# Verificación email + LinkedIn — paginas_amarillas_ayto_pozueloalarcon (v1.1.0, 2026-12-13)

Actualización masiva de la serie `paginas_amarillas_*`: búsqueda por correo y LinkedIn, verificación de correos e importación desde `sc_env_can (open)/enviados.json`.

- LinkedIn corporativo asignado: `https://www.linkedin.com/company/ayuntamiento-de-pozuelo-de-alarcon`
- Filas con LinkedIn tras la actualización: 72
- Correos con MX correcto en esta pasada: 55
- Correos importados desde enviados.json: 3

## Importados desde enviados.json

- `citas.seguridadprivada@policia.es`
- `redazul@policia.es`
- `ucsp.personal2@policia.es`

## Ficheros de datos

- CSV `datos_contactos.csv`: 81 filas, 72 con LinkedIn

## Idiomas de documentación

- es: `README.md`
- en: `README_english.md`
- eu: `README_euskera.md`
- ast: `README_bable.md`

## Búsqueda por correo / LinkedIn

```bash
python3 buscar_contactos.py --email texto
python3 buscar_contactos.py --linkedin empresa
python3 buscar_contactos.py --con-email
python3 buscar_contactos.py --con-linkedin
```


Nota: `email_verificacion` = `ok_mx` (sintaxis + MX), `sintaxis_ok_sin_mx`, `sintaxis_invalida` o `sin_correo_publicado`. La titularidad de los correos importados desde enviados.json se infiere del localpart/dominio y debe confirmarse en la fuente oficial. No se han añadido perfiles personales de LinkedIn sin verificación concluyente.
