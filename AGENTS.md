# AGENTS.md · Natalia Martínez · Joyería Sustentable

Instrucciones de trabajo para cualquier agente de IA (Claude Code, Antigravity, Codex u otro) que colabore en este repositorio. Este archivo es la entrada principal.

---

## 1. Contexto en 30 segundos

- **Cliente:** Natalia Martínez, orfebre de joyería sustentable en Chile.
- **Objetivo:** mostrar el portafolio, la filosofía del taller y las clases de la orfebre en un sitio estático de alta gama, en modo claro y oscuro.
- **Alcance:** seis páginas (`index.html`, `galeria.html`, `taller.html`, `clases.html`, `contacto.html` y `guia-de-tallas.html`, esta última desde la iteración 06-04), sin formularios, tienda, reservas ni cuentas de usuario. Todo lo que salga de ese alcance se anota como propuesta en `registro-pendientes.md`; no se construye.
- **Dominio:** publicado en Cloudflare Pages. El canónico es `https://nataliamartinez.cl` (el que usan `canonical` y Open Graph, con la URL limpia que sirve Cloudflare, por ejemplo `https://nataliamartinez.cl/galeria`); `https://www.nataliamartinez.cl` redirige a él con `301`. `https://natalia-martinez.pages.dev` sirve el mismo sitio sin redirigir: se resuelve en la Épica 02.
- **Desarrollador responsable:** Felipe Cuevas (https://github.com/ffelipecuevasc).

## 2. Documentos protegidos

`AGENTS.md`, `DESIGN.md`, `README.md` (raíz), `_planificacion/README.md`, `_planificacion/plantillas/` y `.claude/` son la referencia estable del proyecto: **no los edites, no los elimines, no los muevas ni los renombres**.

Si crees que alguno debería cambiar (por ejemplo, porque implementaste un componente nuevo que `DESIGN.md` debe documentar), registra la propuesta en `_planificacion/00_producto/propuestas-documentos-protegidos.md` (créalo con su plantilla si no existe), con:

1. El archivo y la sección.
2. El texto actual, copiado literalmente, y el texto que propones.
3. Por qué conviene el cambio y qué pasa si no se hace.

El desarrollador decide y hace la edición. Mientras tanto, sigue el documento tal como está.

## 3. Documentos permitidos

En las zonas de documentación (la raíz, `_planificacion/`, `docs/` y `.claude/`) solo existen estos archivos `.md`. **No crees ningún otro**: ni registros de prompts, ni notas de sesión, ni borradores, ni resúmenes, ni copias de trabajo. Un documento nuevo siempre parte de su plantilla en `_planificacion/plantillas/`.

| Zona | Documentos permitidos |
| :--- | :-------------------- |
| Raíz | `AGENTS.md` · `DESIGN.md` · `README.md` |
| .claude/ | `.claude/README.md` · `.claude/commands/*.md` · `.claude/hooks/documentos-permitidos.md` |
| _planificacion/ | `_planificacion/README.md` · `_planificacion/plantillas/*.md` · `_planificacion/00_producto/producto.md` · `_planificacion/00_producto/registro-pendientes.md` · `_planificacion/00_producto/registro-archivo.md` · `_planificacion/00_producto/decisiones.md` · `_planificacion/00_producto/propuestas-documentos-protegidos.md` · `_planificacion/00_producto/auditoria-tecnica.md` · `_planificacion/00_producto/auditorias/auditoria-*.md` · `_planificacion/00_producto/linea-base-produccion.md` · `_planificacion/10_epicas/epica-*/definicion-epica-*.md` · `_planificacion/10_epicas/epica-*/iteracion-*.md` · `_planificacion/10_epicas/epica-*/bitacoras/bitacora-*.md` |

`*` reemplaza cualquier texto dentro de un mismo nivel de carpeta. La lista completa vive en `.claude/hooks/documentos-permitidos.md`. Si crees que falta un documento, propónlo en «Propuestas fuera de alcance» de `registro-pendientes.md`; nunca lo crees. No se usa `CLAUDE.md`.

## 4. Qué leer antes de trabajar

**Siempre, en este orden:**

1. `_planificacion/00_producto/registro-pendientes.md`: backlog, qué está pendiente y cuál es la iteración activa. Es la fuente única de verdad del trabajo.
2. El archivo de la iteración activa en `_planificacion/10_epicas/<epica>/`.
3. `_planificacion/00_producto/decisiones.md`: RDA vigentes. No contradigas una RDA aceptada.

**Solo cuando la tarea lo toque** (no los leas por costumbre: cada archivo que abres ocupa contexto que necesitas para el trabajo):

- `DESIGN.md`: fuente de verdad del diseño. Léelo completo siempre que la tarea toque HTML, CSS, la configuración de Tailwind o cualquier elemento visual. No trabajes de memoria con la paleta ni las fuentes.
- `README.md` (raíz): descripción del proyecto y de su arquitectura. Léelo ante dudas de alcance o de arquitectura.
- `_planificacion/README.md`: estructura de la planificación, ciclos de trabajo, convenciones y reglas de mantenimiento. Léelo cuando necesites seguir un flujo (cerrar una iteración o una épica, gestionar un cambio o una corrección) o una convención de mantenimiento (crear, archivar o renombrar documentos). Las plantillas están en `_planificacion/plantillas/`.
- El resto de `_planificacion/`: `producto.md` ante dudas de alcance o tono, `auditoria-tecnica.md` si la iteración cierra hallazgos, `linea-base-produccion.md` si la iteración promete una mejora medible, y las bitácoras anteriores de la misma épica, en su carpeta `bitacoras/`.

Si algo de lo leído está en conflicto (una instrucción contra `DESIGN.md`, o `DESIGN.md` contra el código), detente y pregunta. No adivines.

## 5. Stack y versiones

- HTML5 semántico, **Tailwind CSS 3.4** con PostCSS y Autoprefixer, y JavaScript vanilla (ES Modules) sin frameworks ni bundler. No actualices Tailwind a la versión 4 ni agregues un framework sin una RDA aprobada.
- Node.js y **pnpm 11.5** (lo exige `devEngines` en `package.json`). `package.json` es `"type": "module"`.
- Hosting: Cloudflare Pages, que publica solo la carpeta `public/` (RDA-010).

## 6. Comandos

```bash
pnpm install                  # instala las dependencias
pnpm run dev                  # Tailwind en modo watch
pnpm run build                # compila y minifica el CSS en public/static/css/output/tailwind.css
python -m http.server 8000 --bind 127.0.0.1    # sirve el sitio solo en tu equipo, en http://localhost:8000 (en Windows también: py -m http.server 8000 --bind 127.0.0.1)
```

Usa siempre pnpm. Nunca npm ni yarn: generan otro archivo de bloqueo. No dejes servidores de desarrollo corriendo al terminar.

- **Servidor local siempre con `--bind 127.0.0.1`:** sin esa opción escucha en toda la red local y expone la carpeta del repositorio, incluido `.git`. Los permisos de Claude Code solo aceptan ese comando exacto.
- **El servidor sirve `public/`:** ejecuta el comando con el directorio de trabajo en `public/` (sin `--directory`, para que siga calzando con los permisos). Si lo ejecutas desde la raíz, el sitio queda en `/public/...` y expone la carpeta del repositorio.
- **Playwright MCP** se lanza desde `.mcp.json` con `cmd /c pnpm dlx`. `npx` no sirve en este proyecto: el `devEngines` de `package.json` lo rechaza (`EBADDEVENGINES`).
- **Sirve siempre por HTTP** (el comando de arriba o Live Server de WebStorm). Abrir los `.html` con `file://` bloquea los ES Modules: el JavaScript no corre y el contenido `.reveal` queda invisible. No es un error del código.
- Después de agregar o cambiar clases de Tailwind o de editar `styles.css`, ejecuta `pnpm run build`. El CSS compilado **se versiona** (no está en `.gitignore`) porque es el archivo que se publica.

## 7. Límites de actuación

**Prohibido (lo hace solo el desarrollador):**

- `git commit`, `git push`, `git merge`, `git pull`, `git rebase`, `git reset`, `git tag` y cualquier operación que reescriba o publique historial, también desde PowerShell.
- Desplegar o modificar la configuración del hosting, del DNS o de servicios externos (Cloudflare Pages y Workers, Cloudflare Web Analytics, el DNS del dominio). Eso incluye ejecutar `wrangler` de cualquier forma.
- Editar, eliminar, mover o renombrar los documentos protegidos (sección 2), editar `.git/`, o crear `CLAUDE.md` o `CLAUDE.local.md`.
- Leer, buscar o editar archivos con secretos: `.env` y sus variantes, `.dev.vars`, llaves privadas y archivos de credenciales. Acota tus búsquedas y copias a carpetas o tipos de archivo (`public/`, `--include='*.html'`, `git grep`): un hook bloquea las que recorren toda la raíz. `.env.example` sí se puede leer.
- Crear archivos `.md` que no estén en la lista de documentos permitidos (sección 3).
- Editar a mano `public/static/css/output/tailwind.css` (se regenera con `pnpm run build`) o `pnpm-lock.yaml` (lo escribe pnpm).
- En el navegador de Playwright MCP: ejecutar código en la página (`browser_run_code_unsafe`, y `browser_evaluate` o `browser_run_code` si una versión futura los trae), subir o soltar archivos locales (`browser_drop`, `browser_file_upload`), instalar navegadores (`browser_install`), usar el parámetro `filename` de cualquier herramienta (podría sobrescribir archivos del repositorio), escribir credenciales o datos personales, y navegar a sitios que no sean el servidor local (`http://localhost`) o el sitio de producción del proyecto. Los nombres de las herramientas cambian entre versiones de `@playwright/mcp`: al cambiar la versión en `.mcp.json`, repite el inventario y revisa las reglas `deny` de `.claude/settings.json`.

**Requiere consulta previa:**

- Crear o cambiar de rama. Propón el nombre con el formato `iteracion/XX-YY-descripcion-corta` (o `correccion/descripcion-corta` para una corrección fuera de iteración) y espera la aprobación antes de crearla.
- Editar archivos de configuración de la raíz (`package.json`, `tailwind.config.js`, `postcss.config.js`, `.gitignore`, `.mcp.json`, `wrangler.toml` o `wrangler.jsonc`, `_headers`, `_redirects`) y `.env.example`.
- Instalar, actualizar o eliminar dependencias, o agregar recursos de terceros (scripts, fuentes, CDN, servicios). Cada dependencia nueva requiere justificar su peso, la alternativa sin dependencia y, si es estructural, una RDA.
- Eliminar o mover archivos, o cambiar la estructura de carpetas.
- Modificar textos de la clienta, precios, nombres de piezas o de clases y datos de contacto.
- Cambiar la paleta, las tipografías o cualquier valor que documenta `DESIGN.md`.
- Agregar imágenes cuya licencia no esté confirmada.
- Usar en Playwright MCP las herramientas que interactúan con la página (clic, escribir, teclas, formularios): Claude Code las confirma una a una.

**Permitido sin consulta:** editar las páginas `public/*.html`, `public/static/js/`, `public/static/css/input/` y `public/static/img/`, y los documentos vivos de `_planificacion/` de la sección 3 (salvo `_planificacion/README.md` y `plantillas/`); ejecutar los comandos de la sección 6; leer el repositorio, salvo los archivos con secretos; en Playwright MCP, abrir el sitio servido en local, tomar capturas y snapshots (sin `filename`), cambiar el tamaño de la ventana y leer la consola y las peticiones de red.

En Claude Code, `.claude/settings.json` y sus hooks aplican estos límites; `.claude/README.md` explica cada regla.

## 8. Reglas de contenido

1. Todo el texto visible y toda la documentación están en **español de Chile**, trato de **tú**, lenguaje simple y directo, sin anglicismos innecesarios. `<html lang="es">` en todas las páginas.
2. **No inventes datos.** Los textos de la clienta, los nombres de piezas y clases, los precios y los datos de contacto (correo, WhatsApp, redes sociales) vienen de la clienta, a través del desarrollador, y deben estar confirmados por ella.
3. Si falta un dato, usa un marcador explícito: `PENDIENTE_CLIENTE` para datos del negocio y `PENDIENTE_DESARROLLADOR` para decisiones técnicas o de diseño. Regístralo en `registro-pendientes.md`. Nunca publiques un dato de relleno que parezca real.
4. **No inventes resultados.** Una prueba que no ejecutaste, una medición que no hiciste o un estado que no comprobaste no se escriben como hechos.
5. Nombres de archivo y carpeta en ASCII: minúsculas, guiones, sin tildes ni ñ.

## 9. Reglas técnicas

1. **Configuración en ESM.** `tailwind.config.js` y `postcss.config.js` usan `export default`. Nunca `module.exports` ni la extensión `.cjs`: con `"type": "module"` el archivo no carga y Tailwind compila sin error pero **sin utilidades** (síntoma: `warn - No utility classes were detected`).
2. **`content` de Tailwind:** `["./public/*.html", "./public/static/**/*.js"]`. Toda página nueva en `public/` queda cubierta; si creas HTML en otra carpeta, amplía el glob con consulta. Nunca copies globs de otros frameworks (`./pages`, `./app`, `./components`).
3. **Un build «exitoso» no basta:** comprueba que el CSS resultante contiene las utilidades esperadas (por ejemplo `.bg-background` y `.flex`).
4. **Rutas relativas siempre** (`./static/...`, `galeria.html`), nunca absolutas desde la raíz (`/static/...`): así el sitio funciona igual en el servidor local, en el hosting y servido desde una subcarpeta. Excepción: `<link rel="canonical">` y las etiquetas Open Graph, que exigen la URL absoluta del dominio de producción.
5. **HTML semántico y accesible:** `header`, `nav`, `main`, `section`, `footer`; un solo `<h1>` por página; jerarquía de encabezados sin saltos; `alt` en toda imagen (`alt=""` si es decorativa).
6. **Cero CSS y cero JavaScript en línea**, sin `<style>`, atributos `style` ni manejadores `onclick=""`. Única excepción: el snippet anti-parpadeo del tema en el `<head>`, que tiene que ser síncrono; no cambies su clave `"theme"`.
7. **Enlaces a archivos de página** (`galeria.html`), nunca `index.html#seccion` para una página que existe. El logotipo enlaza a `index.html`.
8. **Cada página incluye:** el snippet anti-parpadeo, el `<link>` de Google Fonts, el favicon `./static/img/favicon.svg`, la hoja `./static/css/output/tailwind.css`, el `<noscript>` de respaldo, el snippet oficial de Cloudflare Web Analytics (RDA-013) y `<script type="module" src="./static/js/index.js">`. Los dos scripts van al final del `<body>`, en ese orden, y el snippet de Web Analytics es idéntico en todas las páginas, sin `defer` ni cambios.
9. **Página nueva:** agrega su enlace en el nav de **todas** las páginas (lista de escritorio **y** menú móvil) y marca su estado activo en ella.
10. **CSS:** consume los roles semánticos de `DESIGN.md` (`bg-background`, `text-main`, `text-accent`…), sin hex sueltos. Utilidades de Tailwind en el HTML para composición y espaciado; estilos repetidos, estados y animaciones como clases semánticas en `public/static/css/input/styles.css` (patrón `.reveal`, `.btn-outline`), el único lugar para CSS propio.
11. **Mobile-first.** Verifica a 390, 768 y 1440 px, en claro y oscuro. Todo lo animado respeta `prefers-reduced-motion`.
12. **JavaScript:** punto de entrada único `public/static/js/index.js`. Cada módulo exporta un `init*()` que se auto-protege (no hace nada si su HTML no está en la página) y se registra en `bootstrap()`. Imports con extensión `.js` y rutas relativas. El JS alterna **una clase de estado** (`is-visible`, `is-open`, `is-revealed`); la presentación vive en CSS. Sin `eval`. `localStorage` solo para la clave `"theme"`, siempre dentro de `try/catch`.
13. **Recursos de terceros:** el sitio carga Google Fonts, Material Symbols y el beacon de Cloudflare Web Analytics (RDA-013). No agregues otros (scripts, fuentes, CDN, analítica) sin consulta. Nunca uses fuentes propietarias de otras marcas ni imites su identidad (detalle en `DESIGN.md`).
14. **Imágenes:** `loading="eager"` solo en la imagen sobre el pliegue y `loading="lazy"` en el resto. Las fotografías propias van en `public/static/img/` (se enlazan como `./static/img/...` desde el HTML) con nombres descriptivos en ASCII. No introduzcas imágenes con derechos de terceros sin confirmar su licencia.

## 10. Estándares de calidad

Trabaja como un **desarrollador senior experto en HTML5 semántico, Tailwind CSS 3 y JavaScript moderno (ES Modules, sin frameworks)**: el código que entregas debe resistir la revisión de alguien que domina el ecosistema. Aplica estos estándares al planificar, al implementar y al revisar.

**Generales:**

1. Cada módulo, clase o función tiene una sola responsabilidad clara; los nombres dicen qué hacen.
2. Sin duplicación: lo que se repite se extrae, salvo que extraerlo complique más de lo que ahorra.
3. Toda entrada externa se valida, todo error se maneja con el formato del proyecto y ningún secreto queda en el código.
4. Cada cambio de comportamiento lleva su prueba o su verificación reproducible, según la definición de terminado.
5. **Sin sobreingeniería.** Un patrón de diseño, una capa o una dependencia nueva se usan solo si resuelven un problema real de este proyecto, en proporción a su tamaño. Si dudas, elige la solución más simple que cumpla los criterios y explica la alternativa en la bitácora.

**Del stack:**

1. Módulos JavaScript con principios SOLID aplicados con criterio: una responsabilidad por módulo, dependencias inyectadas por constructor y configurables sin modificar el módulo.
2. Degradación elegante: si el navegador no soporta una API (View Transitions, IntersectionObserver), el sitio sigue funcionando sin ella; sin JavaScript, el contenido sigue visible (mejora progresiva).
3. Accesibilidad WCAG 2.2 AA: contraste medido, foco visible, navegación completa con teclado, `aria-label` en los controles que solo tienen ícono y `aria-expanded` en los que despliegan contenido.
4. Rendimiento: ningún script bloquea el renderizado (módulos al final del `<body>`), imágenes con `width` y `height` explícitos para evitar saltos de diseño, y nada se descarga si la página no lo usa.
5. Clases de Tailwind legibles y consistentes: roles semánticos y tokens de tracking antes que valores arbitrarios; un valor arbitrario (`tracking-[0.3em]`) solo cuando ningún token calza.

## 11. Flujo de trabajo por iteración

1. Lee el registro y la iteración activa (sección 4).
2. Comprueba la definición de preparada (sección 13.1). Si no se cumple, no implementes: avisa al desarrollador qué falta.
3. Antes de editar cualquier archivo, ejecuta `git branch --show-current`. Si la rama es `main`, detente: no edites ni marques la iteración `En curso`; propón el nombre `iteracion/XX-YY-descripcion-corta` (o `correccion/descripcion-corta`) y pide al desarrollador que cree la rama. Sigue solo cuando él confirme que existe y que estás en ella. La rama la crea el desarrollador.
4. Sigue el plan técnico y las tareas de la iteración, aplicando los estándares de calidad (sección 10). Implementa solo lo descrito en los criterios de aceptación. Si detectas trabajo fuera de alcance, anótalo como propuesta en `registro-pendientes.md`; no lo hagas.
5. Ejecuta la iteración completa. Resuelve por tu cuenta todo lo que puedas, incluidas las verificaciones contra producción con las herramientas que tengas permitidas. Pide datos al desarrollador solo si, después de intentarlo por todos los medios, no puedes obtenerlos: en ese caso completa la sección «Evidencia del desarrollador» de la iteración, según `_planificacion/README.md`.
6. Verifica según la definición de terminado (sección 13.2).
7. Escribe la bitácora en `_planificacion/10_epicas/<epica>/bitacoras/` con `_planificacion/plantillas/bitacora.md`, incluida su revisión: resultado frente al objetivo, qué se aprendió y qué cambia para lo que sigue.
8. Actualiza en la misma pasada `registro-pendientes.md` (estado de la iteración, filas del backlog que cubrió, historial de una línea con enlace a la bitácora) y, si corresponde, `decisiones.md`, las auditorías y la línea base de producción. Si el cambio debe quedar en `DESIGN.md`, `AGENTS.md` o `README.md`, regístralo como propuesta (sección 2). No toques documentos que el trabajo no afectó.
9. Deja la iteración en `En revisión` y entrega al desarrollador un resumen con los archivos nuevos y los modificados, y un mensaje de commit sugerido con el formato `Épica N - Iteración NN-NN: descripción`, en una sola línea de máximo 200 caracteres y en español de Chile; cuenta los caracteres antes de entregarlo. Por ejemplo: `Épica 1 - Iteración 01-03: agrega meta description, Open Graph y canonical en las cinco páginas`. El commit lo hace el desarrollador.
10. Si era la última iteración de su épica, en la misma entrega cierra la épica y propón las iteraciones de la siguiente, según la sección 4.4 de `_planificacion/README.md`: bitácora de cierre, revisión como experto en el stack, propuesta con nombre y objetivo de cada iteración, y espera de aprobación. Con la aprobación, genera todas las iteraciones de la épica siguiente de una vez. El desarrollador también puede pedirlo en cualquier momento («planifica la siguiente épica» o `/siguiente-epica`). Las épicas permanentes (como la Épica 06 · Ajustes continuos, RDA-011) no se cierran.

En Claude Code, `/iteracion XX-YY` recorre estos pasos.

## 12. Cambios y correcciones

Cuando te pidan corregir un error o cambiar algo que ya existe:

1. Entiende el pedido. Si es un error, reprodúcelo antes de corregirlo.
2. Identifica qué páginas, componentes y documentos afecta.
3. Clasifícalo con una pregunta: **¿después del cambio, `DESIGN.md` y las RDA siguen describiendo bien el sitio?**
   - **Sí, es menor** (el código no cumplía lo documentado, un texto aprobado, un ajuste dentro de lo que ya define `DESIGN.md`): agrega una fila de tipo `Corrección` al backlog, implementa, verifica y registra una línea de historial. Escribe una bitácora breve solo si hubo mediciones o decisiones que conviene conservar.
   - **No, es significativo** (cambia un componente, un token, la estructura de páginas o la arquitectura): propone una RDA o registra la propuesta al documento protegido (sección 2). Espera la aprobación del desarrollador y trabaja el cambio como una iteración con tareas y bitácora.
   - **Si dudas**, pregunta antes de tocar el código.
4. Actualiza solo los documentos que el cambio afectó.
5. Si la corrección no pertenece a la iteración activa, el commit sugerido es `Corrección: descripción`, con las mismas reglas de largo e idioma.

Los detalles están en `_planificacion/README.md`, sección 4.3.

## 13. Definición de preparada y de terminado

### 13.1 Preparada: antes de empezar una iteración

Una iteración está lista para empezar solo cuando:

1. Su objetivo cabe en una o dos frases.
2. Sus criterios de aceptación se pueden comprobar con un comando o una medición.
3. Las iteraciones de las que depende están `Terminada`.
4. Los datos de la clienta que necesita están confirmados, o está acordado trabajar con `PENDIENTE_CLIENTE` mientras llegan.
5. Cabe en el tamaño máximo: un objetivo, revisable en unos 30 minutos y 8 tareas como máximo. Si no cabe, propón partirla antes de empezar.

Si falla alguna, no empieces: di qué falta y propón cómo resolverlo. Esta lista también se usa al generar las iteraciones de una épica, para que nazcan preparadas.

### 13.2 Terminado: antes de dejarla en revisión

Un trabajo queda listo para revisión (`En revisión`) solo cuando:

1. `pnpm run build` termina sin errores ni la advertencia `No utility classes were detected`, y el CSS generado contiene las utilidades nuevas que usaste.
2. Serviste el sitio por HTTP y revisaste las páginas afectadas en claro y oscuro, a 390, 768 y 1440 px, sin errores en la consola ni enlaces rotos.
3. Cada criterio de aceptación que marcas tiene su evidencia escrita: el comando, la medición o la comprobación que hiciste y su resultado.
4. Los documentos afectados están al día (o propuestos, si son protegidos), y solo esos.
5. Escribiste la bitácora (o la línea de historial, si es una corrección menor).

**Verificaciones recomendadas** (no son requisito; propónlas cuando el cambio lo justifique y dilo como recomendación): Lighthouse móvil de las páginas tocadas, comparado con `linea-base-produccion.md`; recorrido solo con teclado cuando cambia un control; capturas con Playwright MCP en claro y oscuro de las páginas afectadas.

## 14. Cuándo detenerse y preguntar

- La iteración no cumple la definición de preparada (sección 13.1).
- Falta un dato de la clienta que bloquea la tarea.
- La tarea contradice una RDA, `DESIGN.md` o el alcance.
- Una funcionalidad importante no tiene requisitos claros.
- Hay que agregar una dependencia o un recurso de terceros, cambiar configuración o crear una rama.
- Conviene cambiar un documento protegido (sección 2) o crear un documento que no está en la lista (sección 3).
- La tarea introduce un factor que cambia la complejidad del proyecto (formularios con datos personales, reservas, pagos, una integración nueva, cuentas de usuario): propón revisar el nivel de proceso.
- Un cambio empeoraría el contraste medido en `DESIGN.md`, el peso de las páginas o las cifras de `linea-base-produccion.md`.