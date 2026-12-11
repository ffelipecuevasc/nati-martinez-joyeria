# Iteración 02-02 · Sitio publicable en la carpeta `public/`

- **Épica:** 02 · Migración a Cloudflare Workers y Web Analytics
- **Estado:** Terminada (con una excepción documentada: criterio (b), riesgo aceptado)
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
- 2026-12-11: la 02-02 va antes de la Épica 04; las rutas de las iteraciones 04-01 a 04-08 se actualizan al cerrar la 02-02, en un solo pase solo de `.md` y sin sumar tareas a esta iteración.
- 2026-12-11: las consultas de las tareas 1, 3 y 4 quedan aprobadas solo con su alcance (`.gitignore`; `git mv` a `public/`; `package.json` y `content` de `tailwind.config.js`).
- 2026-12-11, tras la revisión: se actualiza el comentario de la línea 11 de `tailwind.config.js` (solo la ruta citada); se acepta la verificación local con 2 capturas más consola y red en las 30 combinaciones, porque el HTML y el CSS son idénticos; en caso de falla del despliegue se usa «Rollback» antes de tocar el ajuste. Detalle en [bitacora-02-02-correccion.md](bitacoras/bitacora-02-02-correccion.md).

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

Orden exacto (decidido el 2026-12-11):

1. **(a)** Cambiar el directorio de salida de Pages a `public` (Settings → Build → Build output directory), **justo antes de fusionar y sin otro despliegue en medio**. El comando `pnpm run build` y el directorio raíz (vacío) no cambian.
2. **(b)** Fusionar a `main` de inmediato y esperar a que termine el despliegue automático.
3. **(c)** Comprobar que `https://nataliamartinez.cl/` responde `200`.
4. **(d)** Si no responde `200`, usar «Rollback» al despliegue anterior de producción **antes de tocar el ajuste**; después, volver el directorio de salida a vacío y revertir el commit (ver «Riesgos»).
5. Avisar al agente, que verifica en producción con `curl` y escribe `bitacora-02-02-produccion.md`: las cinco páginas `200`, los siete documentos internos sin su contenido real (según `content-type`), el SHA-256 del CSS publicado y el *beacon* aún presente.

## Criterios de aceptación

- [x] `.gitignore` contiene `.dev.vars` y `.wrangler/` (líneas 118 y 119; el hook de secretos impide ejecutar `git grep` con ese nombre, se leyó el archivo; [bitácora](bitacoras/bitacora-02-02.md)).
- [x] La raíz no tiene `*.html` y `public/` tiene las cinco páginas y `static/`; `git status` muestra 18 renombres.
- [x] `pnpm run build` termina sin la advertencia, contiene `.bg-background` y `.flex`, y el SHA-256 del CSS (`e681b79f…3cc6`) es igual al de antes del movimiento.
- [x] `pnpm run build` escribe solo dentro de `public/`: se borró la salida y la compilación la recreó en `public/` (11:26:30), con la raíz sin `static/`. La hora no sirve como prueba cuando el contenido es idéntico (bitácora).
- [x] Servido desde `public/`, las cinco páginas y los cuatro recursos de la tarea 6 responden `200`; Playwright: 30 cargas sin mensajes en la consola en claro y oscuro a 390, 768 y 1440 px.
- [x] RDA-010 en `decisiones.md` y P-008 (más P-009) en `propuestas-documentos-protegidos.md`, con su fila en la tabla de estado.
- [x] Tras el despliegue en Pages (verificación en producción, 2026-12-11 16:14 UTC): las cinco URL limpias responden `200`, los `.html` siguen respondiendo `308` a la URL limpia (`curl`), y el `tailwind.css` publicado tiene el mismo SHA-256 que el repositorio (`e681b79f…3cc6`). Evidencia en [bitacora-02-02-produccion.md](bitacoras/bitacora-02-02-produccion.md).
- [x] (a) El despliegue no publica los documentos internos. Evidencia de la verificación en producción (2026-12-11): en `pages.dev`, que sirve el despliegue sin intermediarios, los seis documentos devuelven el inicio (`200`, `text/html`, 24 930 B); en `nataliamartinez.cl` con `?cb=` distinto devuelven el inicio (25 170 B, sin `Age`); y siete rutas más de la raíz (`/DESIGN.md`, `/tailwind.config.js`, `/postcss.config.js`, `/pnpm-lock.yaml`, `/.gitignore`, `/_planificacion/00_producto/registro-pendientes.md`, `/.claude/hooks/documentos-permitidos.md`) devuelven el inicio. `/static/css/input/styles.css` se publica a propósito (RDA-010) y el desarrollador lo acepta: no cuenta. Ver [bitacora-02-02-produccion-2.md](bitacoras/bitacora-02-02-produccion-2.md) y [bitacora-02-02-produccion-3.md](bitacoras/bitacora-02-02-produccion-3.md).
- [ ] (b) El dominio no sirve copias antiguas de los seis documentos (`/AGENTS.md`, `/README.md`, `/package.json`, `/_planificacion/README.md`, `/.claude/settings.json` y `/.mcp.json`). **Riesgo aceptado por el desarrollador el 2026-12-11; no se marca.** Medido: los seis siguen reales sin parámetro, con `s-maxage=604800`, el mismo `ETag` y la misma hora de almacenamiento antes y después de la purga de la zona (exitosa a las 17:29:44 UTC), de modo que no es la caché de zona y el mecanismo no está identificado ([bitacora-02-02-produccion.md](bitacoras/bitacora-02-02-produccion.md), [-2](bitacoras/bitacora-02-02-produccion-2.md) y [-3](bitacoras/bitacora-02-02-produccion-3.md)). **Motivo de la aceptación:** las copias están en una capa que el desarrollador no controla, los seis archivos no contienen secretos (bitácora 02-01) y no se harán cambios en Cloudflare por esto. **Vencimiento calculado:** 2026-12-18 01:49:46 UTC (22:49:46 del 17 en Chile), o la migración a Workers (02-05), lo que ocurra primero. **Supuestos** (bitácora 3): `Age` no se reinicia, la capa respeta `s-maxage` y nada la renueva; que la migración las retire es un supuesto del desarrollador, no verificado. Seguimiento en la 02-05, que mide solo después del cambio de dominio.

## Riesgos

- Fusionar sin cambiar antes el directorio de salida en Pages deja el sitio caído. Se mitiga con el orden de las tareas del desarrollador y se detecta con el último criterio. Para revertir: volver el directorio de salida a vacío (la raíz) y revertir el commit. Decidido el 2026-12-11: como cambiar solo el ajuste no corrige un despliegue ya publicado sin portada, el desarrollador usa primero «Rollback» al despliegue anterior de producción desde el panel de Pages, antes de tocar el ajuste (la función y su ubicación en el panel las confirma él).
- Tras el cambio, Pages responde a lo que no existe con `200` y el inicio (bitácora 02-01, tabla 2): `/AGENTS.md` seguirá respondiendo `200`, pero con el HTML del inicio y no con el documento. En la verificación en producción se comprueba el `content-type` (`text/html`, no `text/markdown`), no solo el código.
- WebStorm o Live Server pueden quedar apuntando a la raíz: se ajusta en el IDE, fuera del repositorio.
- **Riesgo aceptado el 2026-12-11 (criterio (b)):** `/AGENTS.md`, `/README.md`, `/package.json`, `/_planificacion/README.md`, `/.claude/settings.json` y `/.mcp.json` siguen sirviendo su contenido real en `nataliamartinez.cl` desde una capa que el desarrollador no controla, hasta el vencimiento calculado (2026-12-18 01:49:46 UTC) o la migración a Workers, lo que ocurra primero. Decisión del desarrollador; los archivos no contienen secretos; no se propone ningún cambio en Cloudflare. Supuesto: lo que dicen los supuestos del criterio (b) y de la [bitácora 3](bitacoras/bitacora-02-02-produccion-3.md). Se verifica en la 02-05.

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

## Cierre

- **Fecha y estado:** 2026-12-11, `Terminada` con una excepción documentada (criterio (b), riesgo aceptado por el desarrollador).
- **Resultado frente al objetivo:** cumplido. El sitio se publica desde `public/`, el despliegue de Pages con el directorio de salida `public` salió bien y el sitio funciona igual que antes (páginas, recursos, redirecciones, cabeceras y CSS idéntico). El despliegue no publica los documentos internos; lo que queda es el riesgo aceptado del criterio (b).
- **Qué aprendimos:**
  1. (H2, hipótesis sin probar) Consultar una ruta pública antes de retirarla puede dejar una copia: las seis copias se guardaron hacia las 01:49:46 UTC del 2026-12-11, dentro de la ventana de las mediciones de la 02-01, y solo existen para los seis archivos pedidos entonces. La 02-01 no registró las cabeceras de esas respuestas, así que no hay confirmación.
  2. El plan daba por hecho que los siete documentos dejaban de ser reales, sin comprobar que uno seguía dentro de `public/`.
  3. Para diagnosticar copias hay que comparar el reloj local con el `Date` del servidor, el `HEAD` con el `GET` y las respuestas normales con las sospechosas (bitácora 3).
- **Qué cambia para lo que sigue:** la 02-05 mide los seis documentos solo después del cambio de dominio y no los consulta antes; la 02-03 puede empezar cuando el desarrollador responda sus decisiones.
