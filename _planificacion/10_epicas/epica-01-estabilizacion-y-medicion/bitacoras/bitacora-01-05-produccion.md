# Bitácora 01-05 · Verificación en producción

- **Fecha:** 2026-12-10
- **Agente:** Claude Code · Claude Opus 5.5
- **Rama:** `main` (`44506e9`, 01-05 fusionada y desplegada por el desarrollador)
- **Estado final:** Terminada

## Resumen

Comprobé en `https://nataliamartinez.cl`, solo observando, lo que entregó la iteración 01-05 (ver [bitacora-01-05.md](bitacora-01-05.md)). Usé `curl` y Playwright MCP sin `filename`. Todo se cumplió.

## Verificación

- `curl` sobre `https://nataliamartinez.cl/static/css/output/tailwind.css`: respondió `200` con 31 886 B. Lo guardé fuera del repositorio.
- SHA-256 del CSS publicado (`Get-FileHash`): `E681B79F89C286CB42D671D53481DD377E4E36DFB7C4E213FE8ED51F1FBC3CC6`. Es **idéntico** al del repositorio antes y después del build de la 01-05.
- Playwright, en claro: abrí `/`, `/galeria`, `/taller`, `/clases` y `/contacto`. Todas cargaron con su título correcto.
- Captura: una sola, del viewport de `index` a 390 × 844. El diseño se ve igual que antes de la iteración.
- Consola: hay **5 errores en 5 cargas**, todos `ERR_BLOCKED_BY_CLIENT` de `static.cloudflareinsights.com/beacon.min.js`, que es el esperado. No hay advertencias.

## Revisión

- **Resultado frente al objetivo:** cumplido en producción.
- **Qué aprendimos:** comparar el hash del CSS publicado basta para comprobar una limpieza que no debe cambiar el resultado.
- **Qué cambia para lo que sigue:** nada.
