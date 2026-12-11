# Iteración 02-02 · Sitio publicable en la carpeta `public/`

- **Épica:** 02 · Migración a Cloudflare Workers y Web Analytics
- **Estado:** Pendiente
- **Rama sugerida:** iteracion/02-02-sitio-en-carpeta-public
- **Depende de:** 02-01
- **Especificación:** —
- **Reglas de negocio:** —
- **RDA relacionadas:** RDA-002, RDA-003, RDA-004; RDA nueva de esta iteración
- **Hallazgos que cierra:** —

## Objetivo

Mover las cinco páginas y `static/` a `public/`, de modo que esa carpeta contenga solo lo que se publica, y dejar la compilación, el servidor local y el despliegue actual en Pages funcionando igual que antes.

## Punto de partida

- Hoy las cinco páginas `*.html` y `static/` están en la raíz, junto a `_planificacion/`, `.claude/`, `AGENTS.md`, `package.json` y la configuración.
- `package.json`: `build` compila `./static/css/input/styles.css` en `./static/css/output/tailwind.css`; `dev` igual con `--watch`.
- `tailwind.config.js`: `content: ["./*.html", "./static/**/*.js"]` (RDA-004).
- `.gitignore` no incluye `.dev.vars` ni `.wrangler/`.
- `.claude/settings.json` permite editar `/*.html`, `/static/js/**`, `/static/css/input/**` y `/static/img/**`, y prohíbe `/static/css/output/**`. Esas rutas dejan de existir con el cambio.
- Pages ejecuta `pnpm run build` con el directorio de salida y el directorio raíz **vacíos**: publica la raíz del repositorio, y hoy responden `200` siete documentos internos, entre ellos `/AGENTS.md` y `/.claude/settings.json` (bitácora 02-01, tablas 1 y 5).

## Alcance y entregables

- `.gitignore` con `.dev.vars` y `.wrangler/`.
- `public/` con `index.html`, `galeria.html`, `taller.html`, `clases.html`, `contacto.html` y `public/static/` completo (css, js, img), movidos con `git mv` para conservar el historial.
- `package.json` y `tailwind.config.js` con las rutas nuevas.
- RDA nueva «Sitio publicable en `public/`» en `decisiones.md`.
- Propuesta P-008 en `propuestas-documentos-protegidos.md` para las rutas que citan `AGENTS.md`, `README.md`, `DESIGN.md`, `.claude/settings.json` y `.claude/README.md`.

## Decisiones del desarrollador

- 2026-12-10: se publica una carpeta `public/` y no la raíz con `.assetsignore` ni una copia a `dist/` en la compilación.
- 2026-12-10: se trabaja con la regla vigente de `wrangler` (solo lo ejecuta el desarrollador).

## Plan técnico

- **Qué se mueve:** las cinco páginas y `static/` entero, incluido `static/css/input/styles.css`. Pages ya publica hoy ese archivo de entrada, así que no cambia lo expuesto y la estructura interna de `static/` queda igual. Sacarlo de `public/` se puede proponer después; no hace falta para la migración.
- **Rutas relativas:** como páginas y `static/` se mueven juntas, ningún `href`/`src` relativo cambia (AGENTS.md §9.4). `canonical` y `og:*` son absolutas y tampoco cambian.
- **Compilación:** `build` y `dev` pasan a `-i ./public/static/css/input/styles.css -o ./public/static/css/output/tailwind.css`. `content` pasa a `["./public/*.html", "./public/static/**/*.js"]`, en ESM (`export default`).
- **Servidor local:** el comando permitido es exacto (`python -m http.server 8000 --bind 127.0.0.1`), así que se ejecuta con el directorio de trabajo en `public/`, sin `--directory`, para no tocar los permisos.
- **Continuidad en Pages:** al fusionar a `main`, Pages compila y publica desde su directorio de salida. Si sigue siendo la raíz, el sitio quedaría en `/public/...` y la portada respondería `404`. Por eso el desarrollador cambia el directorio de salida a `public` **justo antes** de fusionar (tareas del desarrollador 1 y 2).
- **Permisos:** mientras no se aplique P-008, editar `public/*.html` pedirá confirmación y `public/static/css/output/**` no queda prohibido; el agente sigue igual la regla de AGENTS.md §7 de no editar a mano el CSS compilado.
- **Estándares que aplican:** sin dependencias nuevas, sin cambios visuales, verificación reproducible (SHA-256 del CSS antes y después).

## Tareas

1. Con consulta previa, agrega `.dev.vars` y `.wrangler/` a `.gitignore`, en un bloque «Cloudflare Workers».
2. Anota el SHA-256 de `static/css/output/tailwind.css` y el número de selectores, como referencia del antes.
3. Con consulta previa, mueve con `git mv` las cinco páginas y `static/` a `public/`. Comprueba con `git status` que git las ve como renombres y que en la raíz no queda ningún `*.html`.
4. Con consulta previa, actualiza `build` y `dev` en `package.json` y `content` en `tailwind.config.js`.
5. Ejecuta `pnpm run build`: sin errores ni `No utility classes were detected`, y el SHA-256 de `public/static/css/output/tailwind.css` igual al de la tarea 2 (si difiere, explica cada diferencia antes de seguir).
6. Sirve `public/` en local con el directorio de trabajo en `public/` y comprueba con `curl` que las cinco páginas, `tailwind.css`, `index.js`, `favicon.svg` y `og-imagen.jpg` responden `200`. Revisa con Playwright MCP las cinco páginas en claro y oscuro a 390, 768 y 1440 px, sin errores en la consola.
7. Escribe la RDA nueva y la propuesta P-008 (rutas en `AGENTS.md` §5–§9, `README.md`, `DESIGN.md`, `.claude/settings.json` y `.claude/README.md`, con el texto actual copiado literalmente). Busca con `git grep` en `_planificacion/` las rutas de la raíz que citan las iteraciones pendientes (Épica 04) y registra cuáles cambian.
8. Escribe la bitácora y actualiza el registro.

## Tareas del desarrollador

Motivo del orden: el directorio de salida hoy está vacío (bitácora 02-01); si Pages compila la rama nueva publicando la raíz, la portada responde `404`, y si el cambio se hace antes de tiempo, un despliegue intermedio de `main` publicaría una carpeta `public/` que todavía no existe.

1. **Justo antes de fusionar a `main`, y sin otro despliegue en medio:** en el proyecto de Pages, cambiar el directorio de salida a `public` (Settings → Build → Build output directory). El comando `pnpm run build` y el directorio raíz (vacío) no cambian.
2. Fusionar a `main` de inmediato y esperar a que termine el despliegue automático.
3. Avisar al agente para la verificación en producción (`bitacora-02-02-produccion.md`). Si la portada no responde `200`, revertir: volver el directorio de salida a vacío y revertir el commit.

## Criterios de aceptación

- [ ] `.gitignore` contiene `.dev.vars` y `.wrangler/` (`git grep -n` sobre `.gitignore`).
- [ ] La raíz no tiene `*.html` y `public/` tiene las cinco páginas y `static/` (`git ls-files`); `git status` las muestra como renombres.
- [ ] `pnpm run build` termina sin la advertencia, contiene `.bg-background` y `.flex`, y el SHA-256 del CSS es igual al de antes del movimiento.
- [ ] `pnpm run build` escribe solo dentro de `public/`: tras ejecutarlo, `public/static/css/output/tailwind.css` tiene la hora de la compilación y en la raíz no existe `static/` (`ls -la` y `git status`). Motivo: Pages publicará solo `public/` (bitácora 02-01, línea 19).
- [ ] Servido desde `public/`, las cinco páginas y los cuatro recursos de la tarea 6 responden `200`; Playwright: sin errores en la consola en claro y oscuro a 390, 768 y 1440 px.
- [ ] RDA nueva en `decisiones.md` y P-008 en `propuestas-documentos-protegidos.md`, con su fila en la tabla de estado.
- [ ] Tras el despliegue en Pages (verificación en producción): las cinco URL limpias responden `200`, los `.html` siguen respondiendo `308` a la URL limpia (`curl`), y el `tailwind.css` publicado tiene el mismo SHA-256 que el repositorio.

## Riesgos

- Fusionar sin cambiar antes el directorio de salida en Pages deja el sitio caído. Se mitiga con el orden de las tareas del desarrollador y se detecta con el último criterio. Para revertir: volver el directorio de salida a vacío (la raíz) y revertir el commit.
- Tras el cambio, Pages responde a lo que no existe con `200` y el inicio (bitácora 02-01, tabla 2): `/AGENTS.md` seguirá respondiendo `200`, pero con el HTML del inicio y no con el documento. En la verificación en producción se comprueba el `content-type` (`text/html`, no `text/markdown`), no solo el código.
- WebStorm o Live Server pueden quedar apuntando a la raíz: se ajusta en el IDE, fuera del repositorio.

## Fuera de alcance

- Crear `wrangler.jsonc` o cualquier configuración de Workers (02-03).
- Cambiar contenido, clases o aspecto de las páginas.
- Sacar `static/css/input/` de `public/`.

## Datos requeridos

### Del cliente

- Ninguno.

### Del desarrollador

- Aprobación de las consultas de las tareas 1, 3 y 4.
- Directorio de salida actual de Pages: vacío, es decir la raíz (entregado en la 02-01, 2026-12-10).
- Decisión del orden entre esta iteración y la Épica 04 (registro, sección 5).
