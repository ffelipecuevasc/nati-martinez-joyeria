# Iteración 01-01 · Playwright MCP con uso restringido

- **Épica:** 01 · Estabilización y medición
- **Estado:** En revisión
- **Rama sugerida:** iteracion/01-01-playwright-mcp
- **Depende de:** —
- **Especificación:** —
- **Reglas de negocio:** —
- **RDA relacionadas:** RDA-008
- **Hallazgos que cierra:** —

## Objetivo

Dejar Playwright MCP disponible para el agente en este proyecto, limitado a observar el sitio servido en local y en producción, sin poder ejecutar código en las páginas, subir archivos ni instalar navegadores.

## Punto de partida

- El repositorio no tiene `.mcp.json`.
- `.claude/settings.json` ya trae las reglas de RDA-008 para el servidor `playwright`: en `deny`, `mcp__playwright__browser_evaluate`, `browser_run_code`, `browser_file_upload` y `browser_install`; en `allow`, las de observación. Verifícalas leyendo el archivo antes de empezar.

## Alcance y entregables

- `.mcp.json` en la raíz con el servidor `playwright`, la versión de `@playwright/mcp` fijada, `--isolated` y `--allowed-origins`.
- Una prueba documentada en la bitácora de lo que el agente puede y no puede hacer con el navegador.

## Decisiones del desarrollador

- Solo navegación local y de producción, con precauciones contra ejecución de código y fuga de archivos (2026-12-08).

## Plan técnico

Archivo propuesto (los valores entre `<…>` se completan con los datos requeridos de abajo):

```json
{
  "mcpServers": {
    "playwright": {
      "command": "cmd",
      "args": [
        "/c", "pnpm", "dlx", "@playwright/mcp@<version>",
        "--isolated",
        "--allowed-origins",
        "http://localhost:*;https://fonts.googleapis.com;https://fonts.gstatic.com;https://images.unsplash.com;https://lh3.googleusercontent.com;https://<dominio-de-produccion>"
      ]
    }
  }
}
```

- `cmd /c` es necesario en Windows para que Claude Code pueda ejecutar `pnpm dlx`. `npx` no sirve: el `devEngines` de `package.json` lo rechaza (`EBADDEVENGINES`).
- Google Fonts y las imágenes remotas están en la lista porque `--allowed-origins` filtra **todas** las peticiones del navegador: sin ellos, las capturas saldrían sin fuentes ni fotos. Cuando las fotos sean propias, se quitan los orígenes de imágenes.
- El filtro de orígenes no es una frontera de seguridad ni bloquea redirecciones: la protección real son los permisos de Claude Code (RDA-008).
- Riesgo: una página visitada puede traer instrucciones para el agente. Por eso las herramientas que interactúan con la página piden confirmación y las que ejecutan código están prohibidas.

## Tareas

1. Consulta la versión vigente de `@playwright/mcp` con `pnpm view @playwright/mcp version` y anótala en la bitácora.
2. Propón al desarrollador el contenido final de `.mcp.json` (versión, dominio y modo con ventana o sin ella) y espera su aprobación: editarlo requiere consulta.
3. Crea `.mcp.json` con el contenido aprobado.
4. Con el servidor aprobado por el desarrollador, sirve el sitio (`python -m http.server 8000 --bind 127.0.0.1`), abre `http://localhost:8000/index.html` y toma capturas a 390 y 1440 px, en claro y en oscuro.
5. Comprueba el bloqueo de orígenes: intenta abrir `https://example.com` y anota el resultado.
6. Verifica por inventario y lectura de reglas, sin llamar herramientas que ejecutan código: lista las herramientas `mcp__playwright__*` que expone la versión fijada, clasifícalas según `.claude/settings.json` (allow, deny o sin regla) y marca las que ejecutan código o tocan archivos. Deja la tabla en la bitácora y registra como propuesta toda herramienta peligrosa que no esté en `deny`. (Reescrita el 2026-12-10 con aprobación del desarrollador: `browser_evaluate` no existe en la 0.0.86.)
7. Lee la consola y las peticiones de red de `index.html` en local y anota los errores, si los hay.
8. Detén el servidor local, escribe la bitácora con lo comprobado y marca RDA-008 como `Aceptada` con una línea de actualización.

## Tareas del desarrollador

1. Aprobar el servidor `playwright` del proyecto cuando Claude Code lo pregunte (o con `/mcp`).
2. Si Playwright pide un navegador que no está instalado, instalarlo él mismo: el agente no puede ejecutar `browser_install`.

## Criterios de aceptación

- [x] `.mcp.json` es JSON válido, usa una versión fija de `@playwright/mcp` (no `@latest`) e incluye `--isolated` y `--allowed-origins` con exactamente los orígenes aprobados.
- [x] El agente obtiene capturas de `index.html` servido en local a 390 y 1440 px, en claro y en oscuro, con fuentes e imágenes cargadas.
- [x] Abrir `https://example.com` queda bloqueado por el filtro de orígenes (mensaje anotado en la bitácora).
- [x] La bitácora tiene la tabla de inventario de las herramientas `mcp__playwright__*` de la versión fijada, clasificada según `.claude/settings.json`, y toda herramienta que ejecuta código o toca archivos está en `deny` (o propuesta para estarlo). Incluye la nota de que `browser_evaluate` no existe en la 0.0.86.
- [x] No queda ningún servidor local corriendo al terminar.

Evidencia de cada criterio en [bitacora-01-01.md](bitacoras/bitacora-01-01.md), sección «Verificación».

## Fuera de alcance

- Medir la línea base de producción (iteración 01-02).
- Pruebas automatizadas con Playwright Test en el repositorio.

## Datos requeridos

### Del cliente

- Ninguno.

### Del desarrollador

- Dominio de producción: `https://natalia-martinez.pages.dev`, `https://nataliamartinez.cl` y `https://www.nataliamartinez.cl` (confirmado el 2026-12-10). El canónico sigue PENDIENTE_DESARROLLADOR.
- Ventana visible o modo sin ventana (`--headless`) para el navegador: resuelto el 2026-12-10, ventana visible (sin `--headless`).
