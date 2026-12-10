# Bitácora 01-01 · Playwright MCP con uso restringido

- **Fecha:** 2026-12-10
- **Agente:** Claude Code (Opus 5.5)
- **Rama:** iteracion/01-01-playwright-mcp
- **Estado final:** En revisión

## Resumen

Se creó `.mcp.json` con el servidor `playwright` (`@playwright/mcp@0.0.86`, `--isolated`, `--allowed-origins`). `npx` falla dentro de este proyecto por el `devEngines` de `package.json`, así que se reemplazó `npx -y` por `pnpm dlx`, con aprobación del desarrollador. Con el servidor conectado se tomaron las cuatro capturas de `index.html`, se comprobó el bloqueo de orígenes y se leyeron la consola y la red. El desarrollador agregó `browser_run_code_unsafe` y `browser_drop` al `deny` de `.claude/settings.json`.

## Archivos creados o modificados

| Archivo | Cambio |
| :------ | :----- |
| `.mcp.json` | Nuevo; luego `npx -y` → `pnpm dlx` (versión, `--isolated` y orígenes sin cambios) |
| `.gitignore` | Agrega `.playwright-mcp/` (con aprobación del desarrollador) |
| `.claude/settings.json` | Editado por el desarrollador: `browser_run_code_unsafe` y `browser_drop` en `deny`; servidor local con `--bind 127.0.0.1` en `allow` |
| `_planificacion/00_producto/registro-pendientes.md` | Propuestas, estado de la iteración e historial |
| `_planificacion/00_producto/decisiones.md` | RDA-008 pasa a `Aceptada` |
| `_planificacion/10_epicas/epica-01-estabilizacion-y-medicion/iteracion-01-01-playwright-mcp.md` | Tarea 6 reescrita, criterios marcados, estado `En revisión` |

## Verificación

- `node -e "JSON.parse(...)"` sobre `.mcp.json`: JSON válido; versión fija `0.0.86`, con `--isolated` y `--allowed-origins`.
- `cmd /c npx -y @playwright/mcp@0.0.86 --version`: falla con `npm error EBADDEVENGINES Invalid name "pnpm" does not match "npm" for "packageManager"`. `cmd /c pnpm dlx @playwright/mcp@0.0.86 --help`: código 0, imprime `Usage: Playwright MCP [options]`.
- **Servidor local:** `python -m http.server 8000 --bind 127.0.0.1`.
- **Capturas (tarea 4)** de `http://localhost:8000/index.html`, cambiando el tema con el botón «Cambiar apariencia», sin `filename` (nombres por defecto en `.playwright-mcp/`):
  - 390 × 844, claro: `page-2026-12-10T16-25-14-206Z.png`
  - 1440 × 900, oscuro: `page-2026-12-10T16-36-48-501Z.png`
  - 1440 × 900, claro: `page-2026-12-10T16-37-00-644Z.png`
  - 390 × 844, oscuro: `page-2026-12-10T16-37-12-157Z.png`
  - En las cuatro se ven las fuentes (Playfair Display en el título, Cinzel en la navegación) y las tres fotos de la portada.
- **Bloqueo de orígenes (tarea 5):** `browser_navigate` a `https://example.com` devuelve `Error: browserBackend.callTool: net::ERR_BLOCKED_BY_CLIENT at https://example.com/`.
- **Consola (tarea 7):** `browser_console_messages` nivel `warning`: `Total messages: 0 (Errors: 0, Warnings: 0)`.
- **Red (tarea 7):** `browser_network_requests` con estáticos: 26 peticiones, todas `200` (HTML, `tailwind.css`, 9 módulos JS, 2 hojas de Google Fonts, 5 fuentes `woff2`, 7 imágenes de `images.unsplash.com` y `lh3.googleusercontent.com`, `favicon.svg`). Ninguna fuera de los orígenes permitidos.
- **Cierre:** `browser_close`, servidor detenido y `Get-NetTCPConnection -LocalPort 8000 -State Listen` sin resultados: `Puerto 8000 libre`.

## Diferencias entre lo planificado y lo encontrado

- El plan técnico y RDA-008 suponían `npx`. En este proyecto `npx` lee el `devEngines` de `package.json` y se niega a correr con npm. Se resolvió con `pnpm dlx` (propuesta de ajuste de texto en `registro-pendientes.md`).
- El comando del servidor quedó como `python -m http.server 8000 --bind 127.0.0.1`, para calzar con la regla `allow` y no exponer el puerto en la red local.
- A mitad de la prueba el navegador aislado se reinició (la página volvió a `about:blank` y la ventana al tamaño por defecto, ~1550 px). Se volvió a navegar y a fijar el tamaño antes de cada captura; la captura tomada a ~1550 px no se cuenta.

## Hallazgos de seguridad

- **Inventario de la 0.0.86 (tarea 6).** `browser_evaluate`, `browser_run_code`, `browser_file_upload` y `browser_install` **no existen** en la 0.0.86: las cuatro reglas `deny` originales no cubrían nada. Aparecían `browser_run_code_unsafe` (ejecuta código) y `browser_drop` (acepta `paths` de archivos locales) sin regla; el desarrollador las agregó al `deny`.
- **Escritura de archivos.** Un `filename` fuera del repo falla con `Error: File access denied: … is outside allowed roots. Allowed roots: …\nati-martinez-joyeria\.playwright-mcp, …\nati-martinez-joyeria`. Como la raíz del repositorio es raíz permitida, un `filename` podría sobrescribir archivos del repo. Regla acordada: **nunca usar `filename`**. Sigue abierta la propuesta de fijar `--output-dir` o pasar esas escrituras a revisión.
- **Carpeta de salida.** `.playwright-mcp/` queda en la raíz con snapshots y capturas; está en `.gitignore`.

## Inventario de herramientas (0.0.86, estado final)

Clasificación según `.claude/settings.json` releído el 2026-12-10, después de que el desarrollador agregó las reglas nuevas.

| Herramienta `mcp__playwright__…` | Regla | Riesgo |
| :------------------------------- | :---- | :----- |
| `browser_navigate`, `browser_navigate_back`, `browser_resize`, `browser_wait_for`, `browser_close` | allow | — |
| `browser_snapshot`, `browser_take_screenshot`, `browser_console_messages`, `browser_network_requests` | allow | Escriben archivos con `filename` (no se usa) |
| `browser_click`, `browser_hover`, `browser_drag`, `browser_type`, `browser_press_key`, `browser_select_option`, `browser_fill_form`, `browser_handle_dialog`, `browser_tabs`, `browser_emulate_media` | sin regla (pide confirmación) | Interactúan con la página |
| `browser_find`, `browser_network_request` | sin regla (pide confirmación) | Escriben archivos con `filename` (no se usa) |
| `browser_run_code_unsafe` | **deny** | Ejecuta código en la página |
| `browser_drop` | **deny** | Lee archivos locales (`paths`) |
| `browser_evaluate`, `browser_run_code`, `browser_file_upload`, `browser_install` | deny | No existen en la 0.0.86; se conservan por si vuelven |

Evidencia: `settings.json`, líneas 222-223, tiene `browser_run_code_unsafe` y `browser_drop` en `deny`. En esta sesión, ninguna de las dos figura entre las herramientas de Playwright disponibles para el agente: Claude Code las retira porque una regla `deny` las bloquea. No se llamó a ninguna de las dos.

## Revisión

- **Resultado frente al objetivo:** cumplido. El agente observa el sitio en local, el filtro bloquea orígenes ajenos y las herramientas que ejecutan código o leen archivos locales están prohibidas.
- **Qué se aprendió:** los nombres de las herramientas cambian entre versiones de `@playwright/mcp`; una regla `deny` sobre un nombre que no existe no protege nada. Cada cambio de versión exige repetir el inventario.
- **Qué cambia para lo que sigue:** la 01-02 puede usar Playwright para medir producción: los tres dominios (`https://natalia-martinez.pages.dev`, `https://nataliamartinez.cl` y `https://www.nataliamartinez.cl`) ya están en `--allowed-origins`. Antes de medir conviene que el desarrollador defina cuál es el canónico y cuáles redirigen, para medir la URL que se publica y no una redirección.

## Pendientes y riesgos

- Propuestas aplicadas el 2026-12-10 con aprobación del desarrollador: el cambio de `npx` a `pnpm dlx` en RDA-008 (línea de actualización) y en el plan técnico de la iteración, y la nota sobre revisar el inventario en cada versión. Sigue abierta en `registro-pendientes.md` la de `--output-dir` para las escrituras con `filename`.
- Modo del navegador: resuelto, ventana visible (sin `--headless`).
- Sigue `PENDIENTE_DESARROLLADOR`: cuál de los tres dominios es el canónico y cuáles redirigen.
