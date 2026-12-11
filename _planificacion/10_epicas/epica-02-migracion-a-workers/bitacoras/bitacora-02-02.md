# Bitácora 02-02 · Sitio publicable en la carpeta `public/`

- **Fecha:** 2026-12-11
- **Agente:** Claude Code · Claude Sonnet 5.5
- **Rama:** iteracion/02-02-sitio-en-carpeta-public
- **Estado final:** En revisión

## Resumen

Las cinco páginas y `static/` pasaron a `public/` con `git mv` (18 renombres), y `package.json` y `tailwind.config.js` apuntan a las rutas nuevas. El CSS compilado resultó idéntico (mismo SHA-256, 468 reglas y 532 selectores) y el build escribe solo dentro de `public/`. Servido desde `public/`, las cinco páginas cargan en claro y oscuro a 390, 768 y 1440 px sin mensajes en la consola, y los documentos internos ya no existen en esa carpeta. Se escribió la RDA-010 y se propusieron P-008 (rutas en los documentos protegidos) y P-009 (hallazgo: `DESIGN.md` contiene el texto de las propuestas). Falta el despliegue en Pages y su verificación en producción, que hace el desarrollador (ver «Despliegue»).

## Archivos creados o modificados

| Archivo | Cambio |
| :------ | :----- |
| `index.html`, `galeria.html`, `taller.html`, `clases.html`, `contacto.html` y los 13 archivos de `static/` | Movidos con `git mv` a `public/` (18 renombres; contenido sin cambios) |
| `.gitignore` | Bloque «Cloudflare Workers» con `.dev.vars` y `.wrangler/` |
| `package.json` | `dev` y `build` con `./public/static/css/...` |
| `tailwind.config.js` | `content`: `["./public/*.html", "./public/static/**/*.js"]` |
| `_planificacion/00_producto/decisiones.md` | RDA-010 nueva y actualizaciones de RDA-003 y RDA-004 |
| `_planificacion/00_producto/propuestas-documentos-protegidos.md` | P-008 y P-009 con su fila de estado |
| `_planificacion/00_producto/registro-pendientes.md` | Estado, decisiones del desarrollador, backlog e historial |
| `_planificacion/10_epicas/epica-02-migracion-a-workers/iteracion-02-02-sitio-en-carpeta-public.md` | Estado, orden del despliegue y criterios con su evidencia |
| `_planificacion/10_epicas/epica-04-refinamiento-visual/` (definición y 04-01, 04-02, 04-05, 04-06, 04-07, 04-08) | 26 líneas con rutas de archivo pasan a `public/…`, solo en `.md` |
| `_planificacion/10_epicas/epica-03-contenido-real/definicion-epica-03.md` | `static/img/` pasa a `public/static/img/` (1 línea) |

## Verificación

- **Antes del movimiento:** `static/css/output/tailwind.css` = SHA-256 `e681b79f89c286cb42d671d53481dd377e4e36dfb7c4e213fe8ed51f1fbc3cc6` (igual al de la 01-05), 31 886 B, 468 reglas, 532 selectores y 12 reglas `@` (postcss, sin contar `@keyframes`).
- **`git status`:** 18 `R` (renombres); la raíz no tiene `*.html` ni `static/`.
- **`pnpm run build`:** código 0, sin `No utility classes were detected` (0 coincidencias). `public/static/css/output/tailwind.css`: mismo SHA-256, mismos 31 886 B, 468 reglas y 532 selectores; contiene `.bg-background{…}` y `.flex{display:flex}`. `git diff` del CSS contra el índice: vacío.
- **Dónde escribe el build:** la primera compilación, con contenido idéntico, no cambió la hora del archivo (16:50:06 antes y después), así que esa hora no prueba nada. Por eso se hizo una copia en el directorio temporal de la sesión, se borró el CSS generado y se volvió a compilar: el archivo reapareció en `public/` a las 11:26:30, con el mismo hash, y la raíz sigue sin `static/`. Los únicos archivos modificados fuera de `public/` en esos dos minutos fueron `package.json` y `tailwind.config.js` (la tarea 4) y `.idea/workspace.xml` (IDE, ignorado por Git).
- **`curl` contra `python -m http.server 8000 --bind 127.0.0.1` con el directorio de trabajo en `public/`:** `200` con el `content-type` esperado en las cinco páginas (25 115, 14 926, 17 515, 22 615 y 11 218 B), `tailwind.css` (31 886 B), `index.js` (1 101 B), `favicon.svg` (1 418 B) y `og-imagen.jpg` (206 677 B), y en los 8 módulos de `static/js/`. `/AGENTS.md`, `/README.md`, `/package.json`, `/_planificacion/README.md`, `/.claude/settings.json` y `/.mcp.json`: `404`.
- **Playwright MCP:** 5 páginas × 3 anchos (390 × 844, 768 × 1024, 1440 × 900) × 2 temas = 30 cargas. El navegador aislado no guarda tema, así que el modo se fijó con `browser_emulate_media` (`prefers-color-scheme`) y se confirmó con capturas del inicio en claro (390 px) y en oscuro (1440 px). Consola acumulada de toda la sesión, nivel advertencia o superior: 0 mensajes. Peticiones locales del listado (la 406 a la 624): todas `200`; las anteriores no aparecieron en el listado.
- **Enlaces locales:** los 8 destinos distintos de `href`/`src` (cinco páginas, `tailwind.css`, `favicon.svg` e `index.js`) existen en `public/`; las páginas no tienen `href="#…"`. Los enlaces externos no se probaron.

## Criterios de aceptación

- [x] `.gitignore` contiene `.dev.vars` y `.wrangler/` (líneas 118 y 119, leídas con la herramienta de lectura; ver «Diferencias»).
- [x] La raíz no tiene `*.html` y `public/` tiene las cinco páginas y `static/`; `git status` muestra 18 renombres.
- [x] `pnpm run build` sin la advertencia, con `.bg-background` y `.flex`, y SHA-256 igual al de antes del movimiento.
- [x] El build escribe solo dentro de `public/`: el archivo se regeneró allí tras borrarlo (ver «Verificación»).
- [x] Servido desde `public/`, las cinco páginas y los cuatro recursos responden `200`; Playwright sin mensajes en la consola en claro y oscuro a 390, 768 y 1440 px.
- [x] RDA-010 en `decisiones.md` y P-008 en `propuestas-documentos-protegidos.md`, con su fila en la tabla de estado.
- [ ] Tras el despliegue en Pages: las cinco URL limpias `200`, los `.html` en `308` y el `tailwind.css` publicado con el mismo SHA-256. Pendiente de la verificación en producción (`bitacora-02-02-produccion.md`).

## Diferencias entre lo planificado y lo encontrado

- **Hora del CSS:** el criterio «tiene la hora de la compilación» no sirve con contenido idéntico, porque Tailwind no reescribió el archivo. Se probó borrando la salida. Conviene reformularlo como «el archivo se regenera en `public/` tras borrarlo».
- **`git grep -n` sobre `.gitignore`:** el hook `proteger-secretos.sh` bloquea cualquier comando que nombre `.dev.vars`, de modo que el criterio no se puede ejecutar tal cual. Se comprobó con la lectura del archivo y `git diff`.
- **Ámbito de P-008:** además de las rutas del plan, la propuesta señala que la regla `deny` `Edit(/static/css/output/**)` deja de proteger el CSS compilado hasta que se aplique.
- **`DESIGN.md`:** el commit `32a16e0` (01-06) lo reemplazó por texto de las propuestas; se registró como P-009. No se tocó.
- **Rutas de la Épica 04:** las 26 líneas cambiadas son rutas de archivo (`index.html`, `static/js/…`, destinos de `grep`). No se cambiaron los destinos de enlace del HTML («→ `galeria.html`», «enlaza a `contacto.html`») ni las menciones de la página por su nombre (04-04 línea 47, 04-05 línea 56), porque el `href` relativo no cambia.

## No se pudo verificar

- La comprobación de rutas inexistentes en producción: depende del despliegue en Pages.
- La revisión visual completa de las 30 combinaciones: se confirmaron el modo claro y el oscuro con dos capturas del inicio; en las demás se revisaron consola y red. Las páginas son los mismos archivos (renombres) y el CSS es idéntico byte a byte.
- Enlaces externos, y la cabecera `Link` o el *beacon* (no aplican en local).

## Decisiones tomadas

- [RDA-010](../../../00_producto/decisiones.md): sitio publicable en `public/`.
- Del desarrollador, 2026-12-11: la 02-02 va antes de la Épica 04 y sus rutas se actualizan en un solo pase de `.md`; el criterio de redirecciones sigue en `308` y la 02-03 mide `html_handling`; `Access-Control-Allow-Origin`, `Link`, `www` y el nombre del Worker siguen por decidir (02-03 y 02-05), con las recomendaciones ya anotadas en el registro, sin aplicarlas; la 02-05 se propone partir cuando le toque.

## Pendientes y riesgos

- **Hueco de permisos:** hasta aplicar P-008, `public/static/css/output/tailwind.css` no está cubierto por la regla `deny`; `AGENTS.md` §7 sigue prohibiendo editarlo a mano.
- **Comentario en `tailwind.config.js`** (línea 11): cita `static/css/input/styles.css`. Quedó fuera del alcance aprobado (`content`); se consulta al desarrollador.
- **Archivo suelto:** `sh.exe.stackdump` (volcado de fallo de Git Bash, sin versionar) apareció en la raíz a las 10:48, antes de empezar a editar; de origen no confirmado. No debe entrar al commit.
- **`git fetch`:** falló con `SSL certificate problem`; funcionó con `-c http.sslBackend=schannel`, una sola vez y sin cambiar la configuración.
- **IDE:** WebStorm o Live Server pueden seguir apuntando a la raíz (se ajusta fuera del repositorio).
- **Rutas inexistentes:** mientras Pages siga respondiendo `200` con el inicio, `/AGENTS.md` dará `200` con HTML; se comprueba el `content-type`.

## Despliegue

Orden exacto, a cargo del desarrollador (el agente no toca Cloudflare):

1. (a) Cambiar el directorio de salida de Pages a `public` (Settings → Build → Build output directory). El comando `pnpm run build` y el directorio raíz (vacío) no cambian.
2. (b) Fusionar de inmediato a `main`, sin otro despliegue en medio.
3. (c) Comprobar que `https://nataliamartinez.cl/` responde `200`.
4. (d) Si no responde `200`, revertir el directorio de salida.
5. Avisar al agente, que verifica en producción con `curl` y escribe `bitacora-02-02-produccion.md`: las cinco páginas `200`, los siete documentos internos sin su contenido real (según `content-type`), el SHA-256 del CSS publicado y el *beacon* aún presente.

Recomendación del agente para el paso (d), a decidir por el desarrollador: cambiar solo el directorio de salida no restaura un sitio que ya se publicó sin portada, porque el despliegue vigente es el que acaba de compilarse. Lo más rápido sería volver al despliegue anterior de producción desde el panel de Pages («Rollback», según la documentación de Cloudflare; confírmalo en el panel), y después dejar el directorio de salida vacío y revertir el commit.

## Revisión

- **Resultado frente al objetivo:** cumplido en local. `public/` contiene solo lo que se publica, el build y el servidor local funcionan, y el CSS es idéntico. Falta lo que depende de Pages.
- **Qué aprendimos:** (1) el CSS idéntico no actualiza la hora del archivo, así que ese criterio se prueba mejor borrando la salida; (2) mover `static/` desactiva sin aviso la protección `deny` del CSS compilado, y `.claude/settings.json` hay que mantenerlo alineado con la estructura; (3) `DESIGN.md` tenía contenido equivocado desde el commit `32a16e0` y nada lo detectó, lo que justifica una comprobación periódica de los documentos protegidos.
- **Qué cambia para lo que sigue:** la 02-03 parte de `public/` (`wrangler.jsonc`, `_headers` y `_redirects` irían ahí) y conviene resolver P-008 antes de editar esos archivos; la Épica 04 ya cita rutas de `public/`, pero su inicio debe esperar a que se restaure `DESIGN.md` (P-009).

## Commit sugerido

`Épica 02 - Iteración 02-02: mueve el sitio a public/ y ajusta build, Tailwind y .gitignore con el CSS idéntico; RDA-010, propuestas P-008 y P-009 y rutas de la Épica 04 actualizadas`
