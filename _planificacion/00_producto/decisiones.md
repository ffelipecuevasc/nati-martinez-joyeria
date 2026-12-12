# Registro de Decisiones Arquitectónicas (RDA)

Consolidado de las decisiones técnicas del proyecto. Reglas en `_planificacion/README.md` (sección 5.3) y plantilla en `_planificacion/plantillas/rda.md`.

| RDA | Título | Estado |
| :-- | :----- | :----- |
| RDA-001 | Nivel de proceso | Aceptada |
| RDA-002 | Stack: HTML, Tailwind CSS 3.4 y JavaScript sin frameworks | Aceptada |
| RDA-003 | Hosting en Cloudflare Pages con el CSS compilado versionado | Reemplazada por RDA-012 |
| RDA-004 | Configuración de Tailwind en ESM con alias de compatibilidad | Aceptada |
| RDA-005 | Paleta v2, roles semánticos y filetes centralizados | Aceptada |
| RDA-006 | Tipografía: se mantienen Playfair Display, Cinzel y Montserrat | Aceptada |
| RDA-007 | Favicon con la paleta v2 | Aceptada |
| RDA-008 | Playwright MCP con uso restringido para el agente | Aceptada |
| RDA-009 | Refinamiento visual del sitio sin cambiar estructura, paleta ni tipografía | Aceptada |
| RDA-010 | Sitio publicable en la carpeta `public/` | Aceptada |
| RDA-011 | Épica 06 permanente para ajustes menores | Aceptada |
| RDA-012 | Hosting en Cloudflare Workers con recursos estáticos | Aceptada |
| RDA-013 | Web Analytics con *snippet* manual versionado en el HTML | Aceptada |
| RDA-014 | Despliegue con Workers Builds desde `main` | Aceptada |

---

## RDA-001 · Nivel de proceso

- **Fecha:** 2026-12-08
- **Estado:** Aceptada

**Contexto:** el proceso de trabajo (especificaciones, contrato de la API, auditorías, plan técnico) se ajusta a la complejidad del proyecto para no crear documentos que no aportan.
**Decisión:** nivel **pequeño**. Factores: alcance bajo (cinco páginas de contenido), sin integraciones externas propias (solo Google Fonts e imágenes remotas), sin persistencia ni base de datos, sin autenticación, sin datos sensibles (solo el correo y el WhatsApp públicos de la clienta), arquitectura estática, riesgo técnico bajo (stack con que se construyó el sitio), despliegue en hosting estático y mantenimiento medio (evoluciona por etapas: migración a Workers, analítica, contenido real). Componentes activos: `AGENTS.md`, `DESIGN.md` **completo** (por decisión del desarrollador, en vez de la versión breve del nivel), `README.md`, `.claude/` con sus hooks y comandos, `producto.md` breve, backlog en `registro-pendientes.md`, RDA, auditorías (el proyecto ya tenía código: Épica 00 y Auditoría 01) y línea base de producción (el sitio ya está publicado).
**Alternativas consideradas:** nivel mediano. No se justifica: solo el mantenimiento está en «medio», y la migración a Workers sigue sirviendo archivos estáticos.
**Consecuencias:** quedan fuera a propósito las especificaciones (`20_especificaciones/`), `reglas-de-negocio.md`, el contrato OpenAPI y el plan técnico obligatorio en las iteraciones. El nivel se revisa si aparece un factor que lo decidió: formularios con datos personales, reservas o pagos, una integración nueva o más personas en el proyecto.

---

## RDA-002 · Stack: HTML, Tailwind CSS 3.4 y JavaScript sin frameworks

- **Fecha:** 2026-12-08
- **Estado:** Aceptada

**Contexto:** decisión previa a la adopción de esta documentación, deducida de `package.json`, `pnpm-lock.yaml`, `tailwind.config.js` y la estructura de `static/js/`.
**Decisión:** HTML5 semántico, Tailwind CSS 3.4 (3.4.19 en el archivo de bloqueo) con PostCSS y Autoprefixer, JavaScript vanilla con ES Modules y un punto de entrada único (`static/js/index.js`), sin frameworks ni bundler. Node.js con pnpm 11.5, exigido por `devEngines`. No se actualiza a Tailwind 4.
**Alternativas consideradas:** Astro con Tailwind y PNPM (la recomendación por defecto para frontend): no se evaluó, porque el sitio ya estaba construido. Las razones originales para no usar un framework ni subir a Tailwind 4 no quedaron escritas: PENDIENTE_DESARROLLADOR.
**Consecuencias:** las reglas comunes de cada página (head, nav y pie) se repiten en los cinco HTML, así que una página nueva o un cambio del nav se replica a mano en todas. `.claude/` se adaptó a mano desde el fragmento de Astro, porque la skill no trae uno para HTML sin framework.

---

## RDA-003 · Hosting en Cloudflare Pages con el CSS compilado versionado

- **Fecha:** 2026-12-08
- **Estado:** Reemplazada por RDA-012

**Contexto:** el sitio está publicado en Cloudflare Pages, según confirmó el desarrollador. La documentación anterior nombraba GitHub Pages y una futura migración a Netlify; ninguna de las dos está vigente.
**Decisión:** Cloudflare Pages como hosting de producción. El CSS compilado (`static/css/output/tailwind.css`) se versiona en el repositorio y se publica tal cual. Rutas relativas en todo el sitio.
**Alternativas consideradas:** GitHub Pages y Netlify, descartadas por el desarrollador.
**Consecuencias:** el agente nunca despliega ni ejecuta `wrangler`. Queda por confirmar si el proyecto de Cloudflare Pages ejecuta un comando de compilación o publica el repositorio sin compilar, y cuál es el dominio de producción: PENDIENTE_DESARROLLADOR. La migración a Cloudflare Workers con Web Analytics se trabaja en la Épica 02 y se registrará como una RDA nueva que reemplace a esta.
**Actualización 2026-12-10:** el desarrollador confirmó que el proyecto de Cloudflare Pages ejecuta el comando de compilación `pnpm run build`; el directorio de salida se documenta en la iteración 02-01. El dominio canónico es `https://nataliamartinez.cl` (iteración 01-02). En la Épica 02 el sitio pasa a la carpeta `public/` (02-02) y `wrangler` lo ejecuta solo el desarrollador.
**Actualización 2026-12-11:** la iteración 02-02 mueve el sitio a `public/` (RDA-010): el CSS compilado versionado pasa a `public/static/css/output/tailwind.css` y Pages debe publicar solo `public`. La decisión de hosting no cambia hasta la RDA de la migración a Workers ([bitácora 02-02](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-02.md)).
**Actualización 2026-12-12:** reemplazada por RDA-012. El dominio se sirve desde el Worker desde el deploy del commit `e16c891`, y el proyecto de Pages se borró el 2026-12-11 ([bitácora 02-05](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-05.md)).

---

## RDA-004 · Configuración de Tailwind en ESM con alias de compatibilidad

- **Fecha:** 2026-12-08
- **Estado:** Aceptada

**Contexto:** decisión previa, documentada en el `DESIGN.md` anterior. La configuración sugerida originalmente usaba `module.exports`, globs de Next.js y fuentes comerciales, y eliminaba los alias de color y tipografía en uso.
**Decisión:** `tailwind.config.js` y `postcss.config.js` con `export default`; `content: ["./*.html", "./static/**/*.js"]`; se conservan los alias `primary`, `secondary` y `body` (fuentes) y los roles `background`, `main`, `title`, `secondary`, `accent`, más `ornament`; en las pilas de fuentes solo van fuentes que se pueden cargar.
**Alternativas consideradas:** la configuración sugerida tal cual. Se descartó porque, con `"type": "module"`, `module.exports` no carga y Tailwind compila sin utilidades; los globs de Next.js no escanean nada; quitar los alias rompía unos 300 usos en el HTML, y las fuentes comerciales nunca resuelven en el navegador.
**Consecuencias:** la configuración nueva generó el mismo conjunto de 462 selectores que la anterior. Quedan tokens sin uso (`font-script`, `font-nav`, `brand.light` fuera del favicon) y un comentario «PROPUESTA» sobre `brand.deep`, ya aceptado (RDA-005); su limpieza está en el backlog.
**Actualización 2026-12-10:** la iteración 01-05 retiró `font-script` y `font-nav` y el comentario «PROPUESTA» de `tailwind.config.js`, con el CSS compilado idéntico (mismo SHA-256). `brand.light` se conserva (favicon y 04-02). La decisión no cambia ([bitácora 01-05](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-05.md)).
**Actualización 2026-12-11:** la iteración 02-02 mueve las páginas y `static/` a `public/` (RDA-010), así que `content` pasa a `["./public/*.html", "./public/static/**/*.js"]`. El CSS compilado resulta idéntico (mismo SHA-256 `E681B79F…3CC6`, 468 reglas y 532 selectores); la decisión no cambia ([bitácora 02-02](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-02.md)).

---

## RDA-005 · Paleta v2, roles semánticos y filetes centralizados

- **Fecha:** 2026-12-08
- **Estado:** Aceptada

**Contexto:** decisiones previas (D-1, D-2, D-5 y D-6 del `DESIGN.md` anterior). El fondo claro blanco lo pidió la clienta por correo el 2026-09-20 («más blanco»).
**Decisión:** acento `brand.deep` `#7d6340` en claro (5,63:1 sobre blanco) y `brand.base` `#b69a74` en oscuro (6,10:1); `brand.base` también como `ornament`. Títulos en `content.*.primary` (`#202020` en claro, `#f5f5f5` en oscuro). Fondo oscuro `surface.dark` `#202020`; fondo claro `surface.light` `#ffffff`, sin aclarar el modo oscuro. Opacidad de los filetes centralizada en las variables `--hairline-*`, calibradas para igualar el contraste de los filetes anteriores.
**Alternativas consideradas:** los valores anteriores (fondo claro `#F5F1E8`, acento `#A76545`, títulos `#5A4035`, fondo oscuro `#161412`), reemplazados por la paleta v2.
**Consecuencias:** los valores vigentes y sus contrastes viven en `DESIGN.md`, secciones 2.2 y 2.3. Un `border-secondary` directo ya no se usa en el HTML.

---

## RDA-006 · Tipografía: se mantienen Playfair Display, Cinzel y Montserrat

- **Fecha:** 2026-12-08
- **Estado:** Aceptada

**Contexto:** decisiones previas (D-3 y D-4 del `DESIGN.md` anterior). La configuración v2 proponía `font-nav` para los rótulos y `font-script` (Pinyon Script) para el logotipo.
**Decisión:** los rótulos siguen en Cinzel (`font-secondary`) y el logotipo en Playfair Display itálica (`font-primary`). No se cargan fuentes nuevas.
**Alternativas consideradas:** migrar rótulos y logotipo a `font-nav` y `font-script`, descartado.
**Consecuencias:** `font-script` y `font-nav` quedan sin uso en la configuración hasta su limpieza (backlog).
**Actualización 2026-12-10:** la iteración 01-05 retiró `font-script` y `font-nav` de `tailwind.config.js`; la tipografía en uso no cambia ([bitácora 01-05](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-05.md)).

---

## RDA-007 · Favicon con la paleta v2

- **Fecha:** 2026-12-08
- **Estado:** Aceptada

**Contexto:** decisión previa (D-7 del `DESIGN.md` anterior), aprobada por el desarrollador.
**Decisión:** medallón `brand.light` `#f5efe8` en claro (no blanco, para conservar la silueta en pestañas claras) y `surface.dark` `#202020` en oscuro; anillo y chispa en `brand.base`; monograma `#202020` en claro y `#f5f5f5` en oscuro.
**Alternativas consideradas:** medallón blanco, descartado por perder la silueta en pestañas claras.
**Consecuencias:** sus hex son la única excepción de color fuera de `styles.css`, porque un SVG usado como favicon no puede leer las variables del sitio.

---

## RDA-008 · Playwright MCP con uso restringido para el agente

- **Fecha:** 2026-12-08
- **Estado:** Aceptada

**Contexto:** el desarrollador quiere que el agente verifique el sitio en un navegador real (capturas en claro y oscuro, consola, peticiones, medición de la línea base) con Playwright MCP, limitando su uso para evitar riesgos: un navegador controlado por el agente puede ejecutar código en páginas, subir archivos locales o visitar sitios con instrucciones maliciosas.
**Decisión:** servidor `playwright` declarado en `.mcp.json` del proyecto (lo aprueba el desarrollador la primera vez que Claude Code lo detecta), con la versión de `@playwright/mcp` fijada, perfil aislado en memoria (`--isolated`) y `--allowed-origins` restringido al servidor local, al dominio de producción y a los orígenes que el sitio necesita para verse completo (Google Fonts y las imágenes remotas). En `.claude/settings.json`: prohibidas `browser_evaluate`, `browser_run_code`, `browser_file_upload` y `browser_install`; permitidas sin consulta las de observación (navegar, snapshot, captura, tamaño de ventana, consola, peticiones de red, espera y cierre); las que interactúan con la página quedan con confirmación. Se implementa en la iteración 01-01.
**Alternativas consideradas:** no usarlo y que el desarrollador haga toda la revisión visual a mano (más lento); permitir todas sus herramientas (riesgo de ejecución de código y de fuga de archivos).
**Consecuencias:** el filtro de orígenes de Playwright no es una frontera de seguridad ni bloquea redirecciones: la protección real son los permisos de Claude Code y la regla de `AGENTS.md`. En Windows, `npx` se invoca a través de `cmd /c` en `.mcp.json`. Las reglas de permisos ya están en `.claude/settings.json`; mientras el servidor no esté configurado, no tienen efecto.

**Actualización 2026-12-10:** aceptada al cerrar la iteración 01-01 con todos sus criterios verificados ([bitácora](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-01.md)). El servidor se lanza con `cmd /c pnpm dlx`, porque `npx` falla por el `devEngines` de `package.json` (`EBADDEVENGINES`). El `deny` suma `browser_run_code_unsafe` y `browser_drop`. En la 0.0.86 no existen `browser_evaluate`, `browser_run_code`, `browser_file_upload` ni `browser_install`, y sus reglas se conservan por si vuelven. Cada cambio de versión de `@playwright/mcp` exige revisar los nombres de las herramientas y las reglas de `.claude/settings.json`. El servidor local va solo con `--bind 127.0.0.1`. Nunca se usa el parámetro `filename` de las herramientas de Playwright.

---

## RDA-009 · Refinamiento visual del sitio sin cambiar estructura, paleta ni tipografía

- **Fecha:** 2026-12-08
- **Estado:** Aceptada

**Contexto:** el desarrollador pidió un mejoramiento visual notorio y más elegante en todo el sitio, manteniendo la estructura de páginas y secciones, la paleta v2 (RDA-005) y la tipografía (RDA-006). La Auditoría 02 identificó fallas de interacción y una composición plana. Una vista previa de la página de inicio propuesta fue aprobada por el desarrollador el 2026-12-08, junto con sus textos nuevos y el alcance a las cinco páginas.
**Decisión:** refinamiento, no rediseño. Se aplica en la Épica 04 con estas reglas:
1. Sin rótulos sobre los títulos (eyebrows) ni numeración decorativa; en clases, el nivel pasa debajo del título como dato.
2. Títulos de sección alineados a la izquierda (salvo el contacto), con una escala tipográfica más marcada y espacios entre secciones que varían; rótulos de 11 px como mínimo.
3. Títulos de obras, niveles y secciones en Playfair Display itálica; Cinzel solo para rótulos, navegación y botones; Montserrat para el texto.
4. Leyendas de las obras siempre visibles; todo elemento que parece enlace es un enlace con destino real.
5. Navegación transparente sobre la portada del inicio, que se vuelve sólida con un filete al bajar; filete corto como indicador de página activa.
6. Enlaces de texto con un filete que se dibuja al pasar el mouse; las fotografías aparecen con un único revelado al hacer scroll; un tratamiento de color único y sutil para las fotos, sin `mix-blend-luminosity` ni sombras.
7. Superficies del navegador con la paleta: selección de texto, cursor de texto, barra de desplazamiento y anillo de foco.
8. Textos nuevos aprobados: «Ver la colección», «Clases de orfebrería», «Reparaciones» y «Consultar».
**Alternativas consideradas:** un rediseño con un mundo visual nuevo, descartado porque el desarrollador pidió conservar estructura, paleta y tipografía; pulir solo el inicio, descartado: el alcance son las cinco páginas.
**Consecuencias:** `DESIGN.md` debe actualizarse con los componentes y reglas nuevas: cada iteración de la Épica 04 registra su propuesta en `propuestas-documentos-protegidos.md` y el desarrollador las aplica al cerrar la épica. Los controles del sitio (enlaces de texto, botones e íconos) pasan a tener un área táctil de 44 px como mínimo.

---

## RDA-010 · Sitio publicable en la carpeta `public/`

- **Fecha:** 2026-12-11
- **Estado:** Aceptada

**Contexto:** Pages publica hoy la raíz del repositorio (directorio de salida vacío), así que siete documentos internos responden `200`, entre ellos `/AGENTS.md` y `/.claude/settings.json` ([bitácora 02-01](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-01.md), tabla 5). Workers con recursos estáticos también publica una carpeta, y la raíz mezcla el sitio con la planificación, la configuración y los documentos de trabajo.
**Decisión:** las cinco páginas y `static/` (css, js, img) viven en `public/`, y solo esa carpeta se publica. Se movieron con `git mv`. `package.json` compila `public/static/css/input/styles.css` en `public/static/css/output/tailwind.css` (el CSS compilado sigue versionado) y `content` de Tailwind apunta a `./public/*.html` y `./public/static/**/*.js`. Las rutas relativas del HTML no cambian, porque páginas y `static/` se mueven juntas. El servidor local se ejecuta con el directorio de trabajo en `public/`. `.gitignore` suma `.dev.vars` y `.wrangler/`. En Pages, el desarrollador cambia el directorio de salida a `public` justo antes de fusionar a `main`. Decidido por el desarrollador el 2026-12-10.
**Alternativas consideradas:** publicar la raíz y excluir lo interno con `.assetsignore` (una lista de exclusión: un archivo interno nuevo quedaría publicado hasta que alguien lo agregue), y copiar el sitio a `dist/` en la compilación (agrega un paso y una carpeta generada). Ambas descartadas por el desarrollador.
**Consecuencias:** solo se publica lo que está dentro de `public/`. `static/css/input/styles.css` sigue dentro de `public/` y se publica, igual que hoy; sacarlo es un cambio aparte. Mientras Pages responda `200` con el inicio a lo que no existe, `/AGENTS.md` seguirá respondiendo `200`, pero con HTML y no con el documento: se comprueba el `content-type`, no solo el código. Las rutas que citan `AGENTS.md`, `README.md`, `DESIGN.md` y `.claude/` se actualizan por la propuesta P-008, y las de la Épica 04 se actualizan al cerrar la 02-02. No se crea configuración de Workers (02-03).

---

## RDA-011 · Épica 06 permanente para ajustes menores

- **Fecha:** 2026-12-11
- **Estado:** Aceptada

**Contexto:** el sitio necesita ajustes pequeños y recurrentes (cambios de imágenes, de tipografía o la incorporación de recursos como la guía de tallas) que no justifican una épica propia cada uno, pero que el flujo de `_planificacion/README.md` (sección 4.4) asocia a una épica que se cierra al terminar su última iteración. Pedido del desarrollador el 2026-12-11.
**Decisión:** se crea la Épica 06 · Ajustes continuos, en estado «Permanente». No se cierra al terminar sus iteraciones ni lleva bitácora de cierre ni criterio de término propio: cada iteración `06-NN` se da por terminada con sus criterios de aceptación. Un ajuste nuevo entra como la siguiente iteración, escrita con `plantillas/iteracion.md` cuando el desarrollador lo pide. Sus iteraciones terminadas pasan a `registro-archivo.md` en bloque cuando el historial supera las 50 filas o cuando la tabla de estado acumula más de 10 iteraciones terminadas de la épica, lo que ocurra primero. Las iteraciones se numeran hasta `06-99`; al llegar ahí se reemplaza esta RDA.
**Alternativas consideradas:** una épica nueva por cada ajuste (multiplica definiciones y cierres para trabajos de una sola iteración) y correcciones fuera de iteración (sección 4.3: sin plan ni criterios, insuficiente para cambios como la tipografía o una página nueva). Descartadas.
**Consecuencias:** el flujo de cierre automático de `_planificacion/README.md` §4.4, `AGENTS.md` §11.10 y `.claude/commands/iteracion.md` no debe aplicarse a esta épica; mientras P-010 no se aplique, un agente que termine la última iteración escrita de la Épica 06 debe leer esta RDA y no cerrarla. La 03-03 «Fotografías propias» se traslada a esta épica (06-02 y 06-03). La Épica 06 no ocupa el lugar de «épica siguiente» de ninguna otra.

---

## RDA-012 · Hosting en Cloudflare Workers con recursos estáticos

- **Fecha:** 2026-12-11
- **Estado:** Aceptada

**Contexto:** RDA-003 fija Cloudflare Pages como hosting y la RDA-010 dejó el sitio publicable en `public/`. La Épica 02 migra el sitio a un Worker de recursos estáticos para tener la configuración versionada en el repositorio (AUD-01-010), y la iteración 02-01 inventarió lo que Pages y la zona hacen hoy ([bitácora 02-01](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-01.md)).
**Decisión (propuesta, decidida por el desarrollador el 2026-12-11):** `wrangler.jsonc` en la raíz, sin `main` (solo recursos estáticos): `name` `natalia-martinez`, `assets.directory` `./public`, `html_handling` `auto-trailing-slash`, `not_found_handling` `404-page`, `workers_dev` `false` y `preview_urls` `false`. `routes` con `custom_domain` no va aquí: se agrega en la 02-05 junto al cambio de DNS. No se reproducen `Access-Control-Allow-Origin: *` ni la cabecera `Link` de *preconnect* que hoy envía Pages. Medido en `wrangler dev` (2026-12-11): Workers no envía `nosniff` ni `referrer-policy` y redirige con `307`. Por eso se agregan `public/_headers` (esas dos cabeceras para todas las rutas, sin `Cache-Control`) y `public/_redirects` (9 reglas en `308`, sin comodines: los 4 `.html`, `/index.html` y las 4 URL con barra final). Remedidos en `wrangler dev` (2026-12-11 19:34 UTC): las 9 redirecciones responden `308` a la URL limpia y terminan en `200` sin bucles (`_redirects` prevalece sobre `html_handling`), las dos cabeceras llegan en todas las rutas medidas, y ninguno de los dos archivos se sirve. El `wrangler deploy --dry-run` con `wrangler@4.172.1` terminó sin errores (salida del desarrollador, 2026-12-11). Versión de `wrangler`: `4.172.1` y `compatibility_date` `2026-12-07`, elegidas por el desarrollador el 2026-12-11. La fecha es una inferencia del número de `workerd` (1.20261207.1) que trae esa versión, sin comprobarla ejecutando `wrangler`; si `wrangler dev` la ajusta, se corrige.
**Alternativas consideradas:** `not_found_handling` `none` (el agente la recomendaba: `404` real sin depender de un archivo) y `single-page-application` (reproduce el `200` con el inicio de hoy), descartadas; reproducir `Access-Control-Allow-Origin: *` y `Link`, descartado porque ningún otro origen consume los recursos y el HTML ya tiene sus `<link rel="preconnect">`. Versión `4.173.1` de `wrangler`, la estable del momento: descartada porque exige Node ≥ 22.19.0 y el build actual de Pages usa Node 22.13.0; la `4.172.1` exige ≥ 22.12.0 y lleva unas 43 horas más en el registro. Aceptar el `307` de Workers (opción A), descartada por el desarrollador: se prefiere conservar el `308` actual.
**Consecuencias:** al aceptarse en la 02-05, reemplaza a RDA-003. Con `404-page`, Workers busca el `404.html` más cercano (según la documentación consultada); como esa página no se crea en esta iteración, qué responde Workers sin el archivo se mide en `wrangler dev` y, si no es un `404` real, se vuelve a decidir. La página 404 propia queda como propuesta fuera de alcance, con impacto en las Épicas 04, 05 y 06. La Épica 05 cambia `assets.directory` a `./dist` (05-01). Con `wrangler@4.172.1` (Node ≥ 22.12.0), el build actual de Pages (Node 22.13.0) la cumple sin subir `NODE_VERSION`; la `4.173.1` exigiría ≥ 22.19.0. Si más adelante se sube de versión, hay que revisar el Node del despliegue (02-05, si es con Workers Builds). **Cambio de comportamiento visible (aceptado por el desarrollador el 2026-12-11):** hoy, una ruta inexistente muestra el inicio con `200`; con `404-page` y sin `404.html`, Workers respondió `404` sin cuerpo ni `Content-Type` en `wrangler dev`, es decir, una página en blanco. Se midió en local, no en producción, y no se crea `404.html` en esta iteración. El `Content-Type` de los `.js` pasa de `application/javascript` (Pages) a `text/javascript; charset=utf-8` (Workers): cambio benigno. Al fusionar a `main`, el proyecto de Pages (que sirve hoy el sitio desde `public/`) también procesa `public/_headers` y `public/_redirects` según su documentación; `wrangler.jsonc` en la raíz tiene un efecto en Pages que la documentación no describe.
**Actualización 2026-12-12 (decisiones del desarrollador para la 02-05; la RDA sigue en `Propuesta` hasta que el corte se verifique):** `routes` con `custom_domain: true` para `nataliamartinez.cl` y `www.nataliamartinez.cl` (el diff se muestra al desarrollador y no se aplica sin su OK); el despliegue es manual, `pnpm dlx wrangler@4.172.1 deploy`, sin Workers Builds por ahora. Antes del corte solo se despliega el Worker sin dominio y se comprueba en el panel, sin `curl`. Alternativas descartadas: un subdominio de prueba con `custom_domain`; `workers_dev: true` por un despliegue; `www` como registro DNS proxied suelto; Workers Builds (por ahora). Si la cabecera `Link` llega en el Worker se registra con su valor y decide el desarrollador (en Pages volvió tras la 02-04, causa desconocida); `Access-Control-Allow-Origin` sigue sin esperarse. El proyecto de Pages se borra o desconecta al final, después de la verificación y de al menos 24 h de visitas en el sitio `nataliamartinez.cl`; borrarlo podría eliminar su sitio de Web Analytics y su historial (no verificado), y el desarrollador decide entonces entre borrar y desconectar.
**Actualización 2026-12-12 (02-05, aceptada):** el Worker sirve `nataliamartinez.cl` y `www` como `custom_domain` (commit `e16c891`, versión `e36b7a33-…`) y reemplaza a RDA-003. Medido con `curl`: URL limpias `200`; las 9 redirecciones `308`; `nosniff` y `referrer-policy` una vez; sin `ACAO` ni `Link`; `*.workers.dev` `404`; `pages.dev` inexistente. Desviaciones: Pages se borró antes del corte (sin reversión); los recursos llegan con `max-age=0, must-revalidate` y no con 14400; la ofuscación de correos de la zona no actúa; `/index` y `/index/` dan `307`, y `/galeria.html/` y `/Galeria` dan `404`. Las decide el desarrollador. La `compatibility_date` sigue sin confirmar ([bitácora 02-05](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-05.md)).
**Actualización 2026-12-12 (cierre de la 02-05, declarado por el desarrollador, [bitácora de cierre 2](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-05-cierre-2.md)):** la `compatibility_date` `2026-12-07` coincide con la que muestra el panel (Settings → Runtime) y `workerd` es 1.20261207.1 (`pnpm view wrangler@4.172.1 dependencies.workerd`); la fecha máxima admitida sigue inferida. El despliegue manual y el descarte de Workers Builds de las actualizaciones anteriores quedan revertidos por la [RDA-014](#rda-014--despliegue-con-workers-builds-desde-main).
**Actualización 2026-12-12 (02-06, decisiones del desarrollador, [bitácora de decisiones](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-06-decisiones.md)):** los recursos siguen con `Cache-Control: public, max-age=0, must-revalidate` y `public/_headers` no agrega ninguna regla `Cache-Control` para `/static/*` (se descartan restituir las 4 h y una caché intermedia): sin hash en el nombre, una caché larga puede dejar CSS o JS viejos con HTML nuevo tras cada despliegue. Se vuelve a decidir en la Épica 05, con hash e `immutable` en `/_astro/`. El ajuste «Cache» de Settings → Runtime se deja en `Disabled` (su relación con Workers Cache es una suposición, sin confirmar en la documentación). El comentario de `compatibility_date` de `wrangler.jsonc` pasa a «confirmada en el panel» (solo comentario; la fecha sigue siendo `2026-12-07`). El peso total de galería, taller y clases en Workers queda unos 0,15 % a 0,38 % sobre la línea base §1.7, aceptado sin atribuir causa.

---

## RDA-013 · Web Analytics con *snippet* manual versionado en el HTML

- **Fecha:** 2026-12-12
- **Estado:** Aceptada

**Contexto:** hoy el *beacon* de Cloudflare Web Analytics lo inyecta el proyecto de Pages y desaparece cuando el dominio pasa al Worker (RDA-012, 02-05). El panel (2026-12-11, declarado por el desarrollador) muestra dos sitios: el creado por Pages (cubre `natalia-martinez.pages.dev` y `nataliamartinez.cl`, token `14df16cd…ffda`) y uno `nataliamartinez.cl` con token propio (`c03f3b12…4667`), que estaba en «Automatic setup» («Enable, excluding visitor data in the EU») y con 0 vistas. Eso contradice la bitácora 02-01 («la zona no lo activa por separado»).
**Decisión:** *snippet* manual versionado (opción B2) con el token del sitio `nataliamartinez.cl`, no con el del sitio de Pages. El sitio `nataliamartinez.cl` se dejó en «Enable with JS Snippet installation» (la inyección automática queda apagada). El *snippet* oficial de Cloudflare va idéntico, con sus comentarios, en las cinco páginas de `public/`, al final del `<body>` y antes de `index.js`, sin `defer` ni cambio al `<head>`. El token no es secreto: queda en el HTML público.
**Alternativas consideradas:** A1, inyección automática en la zona (nada queda en el repositorio); A2, reutilizar el sitio de Pages sin tocar el HTML (queda atado al proyecto de Pages, que la 02-05 deja de usar); B1, *snippet* versionado con el token del sitio de Pages (conserva el historial, pero depende del ciclo de vida de ese proyecto). Descartadas por el desarrollador, que eligió B2 porque no depende del proyecto de Pages, evita la inyección automática duplicada y queda en el repositorio.
**Consecuencias:** el historial del sitio de Pages queda en su propio panel y el sitio `nataliamartinez.cl` parte de cero. El *snippet* manual también mide a visitantes de la UE, que el modo anterior excluía. Mientras Pages siga sirviendo el dominio inyecta su propio *beacon*, así que cada página tiene dos hasta el cambio de DNS (02-05): medido en producción el 2026-12-12, el manual va antes de `index.js` (`type='module'`) y el de Pages, con `defer` y el comentario «Cloudflare Pages Analytics», después. En una prueba del desarrollador (declarada por él, 2026-12-12), una visita desde su navegador, sin bloqueador, a `https://nataliamartinez.cl/zz-prueba-dos` con Pages sirviendo y las dos etiquetas presentes: unos 10 minutos después la ruta apareció solo en el sitio `nataliamartinez.cl` (`c03f3b12…`) y no en el sitio de Pages (`14df16cd…`). Es una sola prueba y no se generaliza: lo observado es que, en esa visita, el *snippet* manual contó y el de Pages no. El desarrollador declara además que el sitio de Pages dejó de contar desde el despliegue; su historial queda en su propio panel. Agregar un script de terceros a todas las páginas exige reflejarlo en `AGENTS.md` §9.8 y §9.13 (P-012). `pnpm run build` agrega la clase `.static` por la palabra `static` de la URL del *beacon* (sin efecto visual, 24 B); el desarrollador la aceptó el 2026-12-12 sin `blocklist` y el SHA-256 de referencia del CSS pasa a `415e474d…d6e0` (31 910 B; antes `e681b79f…3cc6`, 31 886 B). Complementa a la RDA-012; no la reemplaza ([bitácora 02-04](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-04.md)).

---

## RDA-014 · Despliegue con Workers Builds desde `main`

- **Fecha:** 2026-12-12
- **Estado:** Aceptada (2026-12-12): el primer despliegue por Workers Builds que funcionó se verificó en producción ([bitácora de cierre 3](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-05-cierre-3.md))

**Contexto:** la [RDA-012](#rda-012--hosting-en-cloudflare-workers-con-recursos-estáticos) dejó el despliegue manual (`pnpm dlx wrangler@4.172.1 deploy`) y descartó Workers Builds «por ahora». El corte de la 02-05 se hizo así: commit `e16c891`, versión `e36b7a33`. El desarrollador decidió después conectar el repositorio al Worker.
**Decisión (declarada por el desarrollador el 2026-12-12; la configuración está en el panel de Cloudflare y el agente no la ve):** el repositorio queda conectado al Worker `natalia-martinez` con Workers Builds: rama de producción `main`; *build command* `pnpm run build`; *deploy command* `pnpm dlx wrangler@4.172.1 deploy`; *Preview builds* habilitados (`npx wrangler preview`); *Path* `/`; builds habilitados; usa un token de API que ya existía (su descripción queda pendiente, ver «Decisiones por tomar» del registro; el token no se anota aquí). Un push o merge a `main` despliega el sitio. El agente sigue sin hacer push, merge ni despliegues (P-014).
**Corrección (2026-12-12, logs del desarrollador):** el *deploy command* `npx wrangler@4.172.1 deploy` que el desarrollador declaró antes **no era el configurado**: lo configurado era `npx wrangler deploy`, sin versión. El primer *build* en `main` (14:04, hora local) falló con `EBADDEVENGINES` y no desplegó nada; producción siguió en `e36b7a33`. El desarrollador cambió solo ese comando a `pnpm dlx wrangler@4.172.1 deploy` y reintentó: *build* `d7217cb1` sobre `main`, commit `cce9c7b`, inicio 17:40:29 UTC y despliegue terminado 17:41:25 UTC (58 s); Corepack bajó `pnpm` 11.5.0, `pnpm run build` terminó bien, `wrangler` 4.172.1 listó los dos *custom domains* y creó la versión `48a6eba2-6aa2-43dd-82ed-78b05b6481b5`, sin errores. El token existente bastó para desplegar. Todo declarado, salvo lo que dice «Verificación».
**Alternativas consideradas:** despliegue manual con `pnpm dlx wrangler@4.172.1 deploy` (RDA-012), que el desarrollador revierte por esta decisión.
**Consecuencias y riesgos (ninguno verificado en producción todavía):**
1. El merge a `main` despliega una versión nueva que reemplaza a la activa, `e36b7a33`. El ID y la hora de la versión nueva los pasa el desarrollador; no se anotan hasta entonces.
2. El CSS se regenera en la nube con `pnpm run build` y puede diferir del versionado. Referencia: `tailwind.css` `415e474d…d6e0`, 31 910 B.
3. `pnpm` 11.5.0 viene de `devEngines` con `onFail: "download"`; podría no descargarse en la imagen de compilación.
4. El comportamiento de *Preview builds* con `preview_urls: false` no está documentado.
5. **Ocurrió:** `npx` falla en este proyecto por `devEngines` (`EBADDEVENGINES`, `AGENTS.md` §6) también en la imagen de compilación; el comando que funciona es `pnpm dlx wrangler@4.172.1 deploy`.
6. La versión de Node de la imagen de compilación no está verificada; `wrangler@4.172.1` exige Node ≥ 22.12.0.
7. Un push a `main` ya es una publicación en producción: P-014 propone reflejarlo en `AGENTS.md` §5 y §7.
**Verificación (agente, 2026-12-12 17:48 UTC, [bitácora de cierre 3](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-05-cierre-3.md)):** `cce9c7b` y `e16c891` están en `main` y `origin/main`; URL limpias, `.html`, `www`, HTTP, cabeceras, documentos internos, `workers.dev` y *beacon* como antes; SHA-256 de `tailwind.css` (`415e474d…d6e0`, 31 910 B), de los 9 módulos JS, de los 5 HTML, de `styles.css` y de `favicon.svg` publicados igual al contenido de git (`git show HEAD:ruta`); consola de las cinco páginas con solo el *beacon* bloqueado. Los «16 assets nuevos o modificados» del log coinciden con los 16 archivos de texto que en git son LF y en la copia local CRLF; `tailwind.css` (sin saltos de línea) y `og-imagen.jpg` (binario) no cambian, y el log dice que 2 ya estaban subidos. **Riesgos:** el CSS regenerado en la nube dio el mismo SHA-256 que el versionado (el log no lo subió de nuevo porque ya estaba subido: inferencia); `pnpm` 11.5.0 sí se descargó (Corepack); `wrangler` 4.172.1 corrió sin error, así que el Node de la imagen cumple su mínimo (≥ 22.12.0; la versión exacta de Node no se vio). **Sigue pendiente:** *Preview builds* queda habilitado con `npx wrangler preview`, que probablemente falle igual en las ramas por `EBADDEVENGINES` (no probado); decisión del desarrollador. La descripción del token de API también sigue pendiente.
