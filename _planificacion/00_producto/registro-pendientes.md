# Registro de pendientes

**Backlog y fuente única de verdad del trabajo pendiente.** Si discrepa con cualquier otro documento de planificación sobre el estado del trabajo, prevalece este archivo.

- **Última actualización:** 2026-12-12
- **Iteración activa:** ninguna
- **Próximo hito:** 02-05 (despliegue en Workers y DNS), tras decidir la verificación previa del Worker, `www` y el mecanismo de despliegue; en paralelo, 06-01 cuando P-009 esté aplicada
- **Entrega comprometida:** sin fecha comprometida
- **Flujo de ramas vigente:** una rama por iteración (`iteracion/XX-YY-descripcion-corta`), merge a `main` por el desarrollador

> Cada campo del encabezado ocupa una sola línea. El detalle va en las bitácoras y el historial, no aquí.

---

## 1. Estado de épicas e iteraciones

Solo las épicas abiertas. Al cerrar una épica, sus filas pasan a `registro-archivo.md` y la épica queda resumida en la sección 2.

| Iteración | Nombre | Épica | Estado | Depende de | Bitácoras |
| :-------- | :----- | :---- | :----- | :--------- | :-------- |
| 00 | [Línea base](../10_epicas/epica-00-linea-base/definicion-epica-00.md) | 00 | Terminada | — | — |
| 01-01 | [Playwright MCP con uso restringido](../10_epicas/epica-01-estabilizacion-y-medicion/iteracion-01-01-playwright-mcp.md) | 01 | Terminada | — | [bitacora-01-01.md](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-01.md) |
| 01-02 | [Línea base de producción](../10_epicas/epica-01-estabilizacion-y-medicion/iteracion-01-02-linea-base-produccion.md) | 01 | Terminada | 01-01 | [bitacora-01-02.md](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-02.md) |
| 01-03 | [Metadatos y encabezado de contacto](../10_epicas/epica-01-estabilizacion-y-medicion/iteracion-01-03-metadatos-y-encabezado-contacto.md) | 01 | Terminada | 01-01 | [bitacora-01-03.md](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-03.md) · [bitacora-01-03-produccion.md](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-03-produccion.md) |
| 01-04 | [Dimensiones, carga y licencias de las imágenes](../10_epicas/epica-01-estabilizacion-y-medicion/iteracion-01-04-imagenes-dimensiones-y-licencias.md) | 01 | Terminada | 01-02 | [bitacora-01-04.md](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-04.md) · [bitacora-01-04-produccion.md](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-04-produccion.md) |
| 01-05 | [Limpieza de tokens sin uso](../10_epicas/epica-01-estabilizacion-y-medicion/iteracion-01-05-limpieza-de-tokens.md) | 01 | Terminada | — | [bitacora-01-05.md](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-05.md) · [bitacora-01-05-produccion.md](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-05-produccion.md) |
| 01-06 | [Reducción de la fuente de íconos](../10_epicas/epica-01-estabilizacion-y-medicion/iteracion-01-06-reduccion-fuente-iconos.md) | 01 | Terminada | 01-02 | [bitacora-01-06.md](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-06.md) · [bitacora-01-06-produccion.md](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-06-produccion.md) |
| 04-01 | [Bases del refinamiento visual](../10_epicas/epica-04-refinamiento-visual/iteracion-04-01-bases-visuales.md) | 04 | Pendiente | 01-04, 01-05, 01-06, 06-01 | — |
| 04-02 | [Navegación y pie](../10_epicas/epica-04-refinamiento-visual/iteracion-04-02-navegacion-y-pie.md) | 04 | Pendiente | 04-01 | — |
| 04-03 | [Portada del inicio](../10_epicas/epica-04-refinamiento-visual/iteracion-04-03-portada-inicio.md) | 04 | Pendiente | 04-02 | — |
| 04-04 | [Inicio · obras de autor y contacto](../10_epicas/epica-04-refinamiento-visual/iteracion-04-04-inicio-obras-y-contacto.md) | 04 | Pendiente | 04-01 | — |
| 04-05 | [Inicio · taller y clases](../10_epicas/epica-04-refinamiento-visual/iteracion-04-05-inicio-taller-y-clases.md) | 04 | Pendiente | 04-01 | — |
| 04-06 | [Páginas de galería y taller](../10_epicas/epica-04-refinamiento-visual/iteracion-04-06-galeria-y-taller.md) | 04 | Pendiente | 04-01 | — |
| 04-07 | [Páginas de clases y contacto](../10_epicas/epica-04-refinamiento-visual/iteracion-04-07-clases-y-contacto.md) | 04 | Pendiente | 04-01, 01-03 | — |
| 04-08 | [Verificación integral y cierre visual](../10_epicas/epica-04-refinamiento-visual/iteracion-04-08-verificacion-visual.md) | 04 | Pendiente | 04-02 a 04-07 | — |
| 02-01 | [Inventario de la configuración actual de Cloudflare Pages](../10_epicas/epica-02-migracion-a-workers/iteracion-02-01-inventario-cloudflare-pages.md) | 02 | Terminada | 01-06 | [bitacora-02-01.md](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-01.md) |
| 02-02 | [Sitio publicable en la carpeta `public/`](../10_epicas/epica-02-migracion-a-workers/iteracion-02-02-sitio-en-carpeta-public.md) | 02 | Terminada | 02-01 | [bitacora-02-02.md](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-02.md) · [bitacora-02-02-correccion.md](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-02-correccion.md) · [bitacora-02-02-produccion.md](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-02-produccion.md) · [bitacora-02-02-produccion-2.md](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-02-produccion-2.md) · [bitacora-02-02-produccion-3.md](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-02-produccion-3.md) |
| 02-03 | [Configuración de Workers con recursos estáticos](../10_epicas/epica-02-migracion-a-workers/iteracion-02-03-configuracion-workers.md) | 02 | Terminada | 02-02 | [bitacora-02-03.md](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-03.md) · [bitacora-02-03-produccion.md](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-03-produccion.md) |
| 02-04 | [Cloudflare Web Analytics decidido para la migración](../10_epicas/epica-02-migracion-a-workers/iteracion-02-04-web-analytics-para-la-migracion.md) | 02 | Terminada | 02-01 | [bitacora-02-04.md](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-04.md) · [bitacora-02-04-produccion.md](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-04-produccion.md) |
| 02-05 | [Despliegue en Workers y cambio de DNS](../10_epicas/epica-02-migracion-a-workers/iteracion-02-05-despliegue-workers-y-dns.md) | 02 | Pendiente | 02-03, 02-04 | — |
| 02-06 | [Rendimiento en Workers contra la línea base](../10_epicas/epica-02-migracion-a-workers/iteracion-02-06-rendimiento-contra-linea-base.md) | 02 | Pendiente | 02-05 | — |
| 03 | [Contenido real de la clienta](../10_epicas/epica-03-contenido-real/definicion-epica-03.md) (iteraciones por escribir) | 03 | Pendiente | Datos de la clienta | — |
| 05-01 | [Astro instalado sin cambiar el sitio](../10_epicas/epica-05-migracion-a-astro/iteracion-05-01-astro-sin-cambios-en-el-sitio.md) | 05 | Pendiente | Épicas 02, 03 y 04 | — |
| 05-02 | [Layout, navegación, pie y página de contacto](../10_epicas/epica-05-migracion-a-astro/iteracion-05-02-layout-componentes-y-contacto.md) | 05 | Pendiente | 05-01 | — |
| 05-03 | [Páginas de galería y taller](../10_epicas/epica-05-migracion-a-astro/iteracion-05-03-galeria-y-taller.md) | 05 | Pendiente | 05-02 | — |
| 05-04 | [Página de clases](../10_epicas/epica-05-migracion-a-astro/iteracion-05-04-clases.md) | 05 | Pendiente | 05-02 | — |
| 05-05 | [Página de inicio](../10_epicas/epica-05-migracion-a-astro/iteracion-05-05-inicio.md) | 05 | Pendiente | 05-02 | — |
| 05-06 | [Estilos y JavaScript dentro de Astro](../10_epicas/epica-05-migracion-a-astro/iteracion-05-06-css-y-js-en-astro.md) | 05 | Pendiente | 05-03, 05-04, 05-05 | — |
| 05-07 | [Verificación integral y documentos protegidos](../10_epicas/epica-05-migracion-a-astro/iteracion-05-07-verificacion-y-cierre.md) | 05 | Pendiente | 05-06 | — |
| 06-01 | [Tipografía de rótulos más cercana a la referencia](../10_epicas/epica-06-ajustes-continuos/iteracion-06-01-tipografia-de-rotulos.md) | 06 | Pendiente | P-009 aplicada | — |
| 06-02 | [Fotografías propias · inicio y Open Graph](../10_epicas/epica-06-ajustes-continuos/iteracion-06-02-fotografias-inicio-y-open-graph.md) | 06 | Bloqueada | Fotografías de la clienta; decisión de formatos | — |
| 06-03 | [Fotografías propias · galería, taller, clases y contacto](../10_epicas/epica-06-ajustes-continuos/iteracion-06-03-fotografias-galeria-taller-clases-contacto.md) | 06 | Bloqueada | 06-02; fotografías de la clienta | — |
| 06-04 | [Página de guía de tallas](../10_epicas/epica-06-ajustes-continuos/iteracion-06-04-pagina-guia-de-tallas.md) | 06 | Pendiente | Épica 04; P-011; decisión del enlace; datos de la clienta | — |
| 06-05 | [Ilustración de largos de collar](../10_epicas/epica-06-ajustes-continuos/iteracion-06-05-ilustracion-largos-de-collar.md) | 06 | Pendiente | 06-04 | — |

## 2. Épicas cerradas

Una fila por épica cerrada, con enlace a su bitácora de cierre.

| Épica | Nombre | Cerrada | Bitácora de cierre |
| :---- | :----- | :------ | :----------------- |
| — | — | — | — |

## 3. Backlog

Lo comprometido que falta construir, ordenado por prioridad. Un elemento asignado a una iteración muestra su número; al cerrar la iteración se actualizan su fila y las de este backlog. Los terminados se quedan al final hasta que su épica se cierra; entonces pasan a `registro-archivo.md`.

| Prioridad | Elemento | Tipo | Especificación | Iteración | Estado |
| :-------- | :------- | :--- | :------------- | :-------- | :----- |
| Alta | Reemplazar el WhatsApp de relleno de contacto por el número real, o retirarlo (AUD-01-001) | Corrección | — | — | Bloqueada |
| Media | Enlaces reales de Instagram, Pinterest, términos y usuario de contacto (AUD-01-002) | Corrección | — | Épica 03 | Bloqueada |
| Media | Refinamiento visual de las cinco páginas (RDA-009) | Mejora | — | 04-01 a 04-08 | Pendiente |
| Media | «Explorar Catálogo Completo» enlazado a la galería (AUD-02-001) | Corrección | — | 04-04 | Pendiente |
| Media | Botones sin acción convertidos en enlaces (AUD-02-002) | Corrección | — | 04-05, 04-06 | Pendiente |
| Media | Leyendas de obras visibles sin pasar el mouse (AUD-02-003) | Corrección | — | 04-04 | Pendiente |
| Media | Jerarquía de encabezados sin saltos (AUD-02-004) | Corrección | — | 04-05, 04-06 | Pendiente |
| Media | Inventario de la configuración actual de Cloudflare Pages: compilación, rutas, cabeceras, redirecciones, scripts inyectados y archivos internos publicados (AUD-01-010) | Técnico | — | 02-01 | Terminada |
| Media | Sitio publicable en `public/`, con `.dev.vars` y `.wrangler/` en `.gitignore` | Técnico | — | 02-02 | Terminada |
| Media | Migrar el sitio a Cloudflare Workers con la configuración versionada y URL limpias (AUD-01-010; 02-03 Terminada: configuración versionada, AUD-01-010 parcial y sin efecto aún en producción, se cierra en la 02-05) | Técnico | — | 02-03, 02-05 | En curso |
| Media | Cloudflare Web Analytics: *snippet* manual versionado en las cinco páginas con el token del sitio `nataliamartinez.cl` (RDA-013, B2); 02-04 Terminada (publicado, dos *beacons* por página hasta el DNS, el manual contó la visita de prueba); falta verificarlo tras el cambio de DNS (02-05) | Técnico | — | 02-04, 02-05 | En curso |
| Media | `natalia-martinez.pages.dev` (hoy `200`, sin redirigir) y `*.workers.dev` desactivados o con redirección al canónico | Técnico | — | 02-05 | Pendiente |
| Media | Verificar que las copias antiguas de `/AGENTS.md`, `/README.md`, `/package.json`, `/_planificacion/README.md`, `/.claude/settings.json` y `/.mcp.json` dejaron de servirse en el dominio (riesgo aceptado de la 02-02): medir solo después del cambio de dominio, con `HEAD` y `GET`, sin parámetro y con `?cb=`, leyendo `Age`; si la 02-05 ocurre después del 2026-12-18 01:49 UTC, comprueba también el vencimiento | Técnico | — | 02-05 | Pendiente |
| Media | Rendimiento en Workers igual o mejor que la línea base §1.7 (peso, peticiones y Lighthouse móvil, mediana de 3) | Técnico | — | 02-06 | Pendiente |
| Media | Migrar el sitio a Astro como generador estático, con head, navegación y pie escritos una sola vez y sin cambios visibles (RDA nueva en la 05-01) | Técnico | — | 05-01 a 05-07 | Pendiente |
| Media | Rótulos, navegación y botones en una sans geométrica libre cercana a la referencia de Cartier, en vez de Cinzel (RDA-006 se reemplaza parcialmente) | Mejora | — | 06-01 | Pendiente |
| Media | Guía de tallas de pulsera, collar y anillo en una página propia (referencia: La Diamantería, con textos e ilustración propios) | Mejora | — | 06-04, 06-05 | Pendiente |
| Media | Fotografías propias de la clienta en `public/static/img/` (trasladado desde la 03-03) | Mejora | — | 06-02, 06-03 | Bloqueada |
| Baja | Marca unificada en `<title>` y pie, y año del pie (AUD-01-008) | Corrección | — | Épica 03 | Bloqueada |
| Alta | Configurar Playwright MCP con uso restringido (RDA-008) | Técnico | — | 01-01 | Terminada |
| Alta | Medir la línea base de producción | Técnico | — | 01-02 | Terminada |
| Media | Metadatos (`meta description`, Open Graph, canonical) en las cinco páginas (AUD-01-005) | Mejora | — | 01-03 | Terminada |
| Media | `<h1>` en `contacto.html` (AUD-01-006) | Corrección | — | 01-03 | Terminada |
| Media | Dimensiones explícitas en las 18 imágenes (AUD-01-004) | Mejora | — | 01-04 | Terminada |
| Media | Licencias documentadas de las imágenes en uso (AUD-01-003) | Técnico | — | 01-04 | Terminada |
| Baja | Atributo `loading` en las imágenes que no lo tienen (AUD-01-007; eran 5, no 4) | Mejora | — | 01-04 | Terminada |
| Baja | Retirar `font-script`, `font-nav` y el comentario «PROPUESTA» de `tailwind.config.js` (AUD-01-009) | Técnico | — | 01-05 | Terminada |
| Media | Reducir Material Symbols (1 146 960 B, el 66 % al 89 % del peso de cada página, línea base 01-02) | Mejora | — | 01-06 | Terminada |

## 4. Datos pendientes del cliente

Mientras falten, se usa `PENDIENTE_CLIENTE` donde corresponda. Una regla de negocio sin confirmar vive aquí como «Regla de negocio candidata: …» hasta que el desarrollador la incorpore a `reglas-de-negocio.md`; ninguna regla sin confirmar entra a ese archivo.

| Dato | Hallazgo | Necesario para | Estado |
| :--- | :------- | :------------- | :----- |
| Número de WhatsApp | AUD-01-001 | Corrección fuera de iteración | Pendiente |
| URL de Instagram y Pinterest, y usuario de contacto (`@nataliamartinez.cl`) | AUD-01-002 | Épica 03 (03-01) | Pendiente |
| Si existe una página de términos y su texto | AUD-01-002 | Épica 03 (03-04) | Pendiente |
| Confirmación del correo `hola@nataliamartinez.cl` | — | Épica 03 (03-01) | Pendiente |
| Nombre de la marca: «Orfebrería Sustentable» o «Joyería Sustentable» (`DESIGN.md`, sección 10) | AUD-01-008 | Épica 03 (03-02) | Pendiente |
| Si «Brazalete / Bronce Texturizado» de la galería es una pieza del portafolio, como está hoy | — | Épica 03 (03-02) | Pendiente |
| Fotografías reales del hero, el taller, la galería y las clases: 19 fotos en 8 ranuras (inventario de la bitácora 01-04) | AUD-01-003 | 06-02, 06-03 (antes 03-03) | Pendiente |
| Textos de la guía de tallas, tabla de tallas de anillo que usa en su taller (rango completo), largos de collar que ofrece y canal para pedir una talla a medida | — | 06-04 | Pendiente |
| Aprobación de las descripciones de página y del `<h1>` de contacto | AUD-01-005, AUD-01-006 | 01-03 | Aprobadas por el desarrollador el 2026-12-10 (sin «Providencia, con cita previa»); falta la confirmación de la clienta |
| Situación y condiciones de uso del público, e indicadores de éxito (`producto.md`) | — | Revisión de `producto.md` | Pendiente |

## 5. Decisiones por tomar

Decisiones del desarrollador que bloquean o condicionan trabajo. Mientras falten, se usa `PENDIENTE_DESARROLLADOR`.

| Tema | RDA o hallazgo | Responsable |
| :--- | :------------- | :---------- |
| Código de las redirecciones de URL limpias: Workers documenta `307` con `auto-trailing-slash` (`/galeria.html`, `/galeria/`) y Pages responde hoy `308`. Opciones: aceptar `307` y ajustar el criterio de término de la épica, o forzar `308` con `public/_redirects` (reglas para los `.html`, `/index.html` y la barra final). Recomendación: decidir con la medición de `wrangler dev` de la 02-03; si se confirma `307`, forzar `308` para no cambiar redirecciones ya indexadas. **Decidido el 2026-12-11:** el criterio de la épica sigue en `308` y su definición no cambia; la 02-03 mide en `wrangler dev` (lo ejecuta el desarrollador) qué código da cada `html_handling`, y si Workers no da `308` el agente informa las opciones y el desarrollador decide entonces | 02-03, 02-05 | Desarrollador |
| `www.nataliamartinez.cl` en la 02-05: pasarlo al Worker como `custom_domain` o mantener un registro DNS proxied solo para que actúe la regla «Redirect from WWW to root». Recomendación: `custom_domain`, porque deja `www` declarado en la configuración versionada, igual que hoy está en el proyecto de Pages, en vez de un registro suelto en el DNS | 02-05, bitácora 02-01 (línea 21) | Desarrollador |
| Cómo verificar el Worker antes del corte, con `workers_dev` y `preview_urls` en `false`: subdominio de prueba con `custom_domain` (recomendado por el agente; riesgos y condiciones en el plan técnico de la 02-05), `workers_dev: true` por un despliegue o ninguna verificación previa. Detalle en el plan técnico de la 02-05 | 02-05 | Desarrollador |
| Mecanismo de despliegue (manual con `pnpm dlx wrangler@<versión> deploy` o Workers Builds) y comportamiento final de `pages.dev` | 02-05 | Desarrollador |
| Orden entre la 02-02 (mueve el sitio a `public/`) y la Épica 04, cuyas iteraciones citan rutas de la raíz. **Decidido el 2026-12-11:** la 02-02 va antes de la Épica 04; las rutas de las iteraciones 04-01 a 04-08 se actualizan al cerrar la 02-02, en un solo pase solo de documentos `.md` y sin tocar código | 02-02, Épica 04 | Desarrollador (decidido) |
| Restaurar `DESIGN.md`: desde el commit `32a16e0` contiene el texto de las propuestas y no el sistema de diseño. La versión anterior (`32a16e0^`) no basta: hay que reaplicar P-004 a P-007 (seis cambios con su texto exacto en P-009). **Decidido el 2026-12-11:** lo restaura el desarrollador; debe estar hecho antes de la 04-01 | P-009 | Desarrollador (decidido) |
| Formatos y optimización de las fotografías reales (`DESIGN.md`, sección 7). Recomendación en la 06-02: WebP con calidad cercana a 80, un tamaño por ranura y Open Graph en JPEG | 06-02 | Desarrollador |
| Razones originales para no usar un framework ni subir a Tailwind 4 | RDA-002 | Desarrollador |
| Licencia del código y reserva de marca (`README.md`, sección 8) | — | Desarrollador |
| Propuesta o brief de la clienta como documento base (`producto.md`) | — | Desarrollador |
| Fecha del hito de migración a Workers (`producto.md`, sección 7) | — | Desarrollador |
| Versión de Astro y de Node para la Épica 05 (Astro 6 exige Node 22.12 o superior en el equipo y en el entorno que compila el despliegue) | 05-01 | Desarrollador |
| Telemetría de Astro: activada o desactivada | 05-01 | Desarrollador |
| Caché larga (`immutable`) para los archivos con hash de `/_astro/` en `public/_headers`. Recomendación: sí | 05-06 | Desarrollador |
| Familia de los rótulos que reemplaza a Cinzel: Montserrat 400 (recomendada: ya se carga y el sitio deja de descargar Cinzel), Jost o Josefin Sans; se elige con las capturas de la tarea 2 | 06-01 | Desarrollador |
| Enlace a la guía de tallas: (a) en el nav de todas las páginas, como exige `AGENTS.md` §9.9, o (b) solo en el pie y desde contacto, con una excepción a §9.9. Recomendación: (b) | 06-04 | Desarrollador |
| Aplicar P-010 (épica permanente en `_planificacion/README.md`, `AGENTS.md` y `.claude/commands/iteracion.md`) y P-011 (alcance de seis páginas en `AGENTS.md` §1) | RDA-011 | Desarrollador |

## 6. Propuestas fuera de alcance

Ideas detectadas durante el trabajo que no forman parte de lo comprometido, incluidos los documentos nuevos que un agente crea necesarios (nunca se crean sin aprobación). Se anotan aquí y las decide el desarrollador. Si se aprueba una, pasa al backlog con una fila de historial.

| Propuesta | Origen | Fecha |
| :-------- | :----- | :---- |
| `sitemap.xml` y `robots.txt` | Auditoría 01 | 2026-12-08 |
| Revisar los tokens de la paleta cruda que quizás no se usan (`surface.light-secondary`, `metallic.*`, etc.) al definir las bases visuales; asignada a la 04-01 | Iteración 01-05 | 2026-12-10 |
| `.claude/settings.json` o `.mcp.json`: las herramientas permitidas `browser_take_screenshot`, `browser_snapshot`, `browser_console_messages`, `browser_network_requests` (y las sin regla `browser_find` y `browser_network_request`) aceptan `filename` y escriben archivos relativos a la raíz del proyecto. Evaluar fijar `--output-dir` fuera del repositorio o pasar esas escrituras a revisión | Iteración 01-01 | 2026-12-10 |
| Verificación automatizada mínima (formateador o validador de HTML) en `package.json` | Auditoría 01 | 2026-12-08 |
| A 768 px el nav de escritorio se monta sobre el logotipo («Natalia MartínezINICIO») en las cinco páginas; revisar en la 04-02 | Iteración 01-06 | 2026-12-10 |
| A 390 px el correo de `contacto.html` se corta en dos líneas («…martinez.c / l»); revisar en la 04-07 | Iteración 01-06 | 2026-12-10 |
| **Aplicada el 2026-12-11 (consulta aprobada por el desarrollador):** agregar `*.stackdump` a `.gitignore`. `sh.exe.stackdump`, un volcado de fallo de Git Bash, ya entró una vez al historial (agregado en `6027291` y eliminado en `74de567`, ambos en `main`), reapareció sin seguimiento en la 01-06 y se reescribió el 2026-12-11 a las 12:52; hoy ningún patrón lo ignora | Iteración 02-02 | 2026-12-11 |
| Optimizar las imágenes con `astro:assets` (`<Image>`, formatos modernos y tamaños por pantalla), después de la Épica 05 y con las fotografías reales de la Épica 03 | Planificación de la Épica 05 | 2026-12-11 |
| Enlaces internos con URL limpias (`/galeria` en vez de `galeria.html`), para evitar una redirección por clic; cambia lo publicado, así que va fuera de la migración | Planificación de la Épica 05 | 2026-12-11 |
| `aria-current="page"` en el enlace activo del nav: con `Nav.astro` se agrega en un solo lugar | Planificación de la Épica 05 | 2026-12-11 |
| Página 404 propia (`public/404.html`). Contenido y diseño nuevos, no se planifica. Impacto: Épica 04 (`AGENTS.md` §1 fija el alcance en cinco páginas, §9.9 pide enlace en el nav de toda página nueva, y la 04-08 revisa «los cinco HTML»); Épica 05 (sería `src/pages/404.astro` y saldría como `dist/404.html` con `build.format: "file"`; su definición dice que la página 404 depende de lo que decida la Épica 02 con `not_found_handling`, y su criterio «`public/` ya no contiene ningún `.html`» fallaría si se crea antes en `public/`); Épica 06 (la 06-04 ya suma una sexta página con P-011 y esta sería otra; `content` de Tailwind cubre `./public/*.html`). Medido en la 02-03 con `404-page` y sin el archivo: una ruta inexistente responde `404` sin cuerpo ni `Content-Type`, es decir una página en blanco, mientras hoy Pages muestra el inicio con `200`. El desarrollador aceptó ese comportamiento el 2026-12-11 como cambio visible hasta que exista esta página | Iteración 02-03 | 2026-12-11 |

## 7. Historial

Una fila por cambio, en una sola línea, con enlace a la bitácora que tiene el detalle. Nada se borra: si un cambio queda sin efecto, se agrega una fila que lo dice. Cuando el historial pasa de 50 filas, las más antiguas se mueven a `registro-archivo.md`.

| Fecha | Cambio |
| :---- | :----- |
| 2026-12-08 | Creación de la documentación del proyecto: nivel pequeño, 3 épicas y 5 iteraciones previstas; Épica 00 (línea base) y [Auditoría 01](auditorias/auditoria-01.md) sobre el commit `7817753`. Los commits pasan del formato `Fase N - …` a `Épica N - Iteración NN-NN: …`. |
| 2026-12-08 | Épica 04 · Refinamiento visual creada con 8 iteraciones, tras aprobar la vista previa del inicio ([RDA-009](decisiones.md)); [Auditoría 02](auditorias/auditoria-02.md) de diseño con 8 hallazgos. |
| 2026-12-10 | Iteración 01-01 en revisión: `.mcp.json` con `@playwright/mcp@0.0.86` vía `pnpm dlx`; el desarrollador aplicó la propuesta de `deny` para `browser_run_code_unsafe` y `browser_drop`; RDA-008 aceptada ([bitácora](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-01.md)). |
| 2026-12-10 | Se cierra el `PENDIENTE_DESARROLLADOR` del dominio de producción: `https://natalia-martinez.pages.dev`, `https://nataliamartinez.cl` y `https://www.nataliamartinez.cl`, ya en `--allowed-origins` de `.mcp.json`. Queda por decidir el canónico y las redirecciones. |
| 2026-12-10 | Se aplican las propuestas de la 01-01: actualización de RDA-008 (`pnpm dlx`, `deny` nuevo, `--bind 127.0.0.1`, sin `filename`), plan técnico de la iteración con `pnpm dlx` y navegador con ventana visible; queda solo la propuesta de `--output-dir` ([bitácora](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-01.md)). |
| 2026-12-10 | Iteración 01-01 Terminada tras la revisión del desarrollador ([bitácora](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-01.md)). |
| 2026-12-10 | El desarrollador fija el dominio canónico `https://nataliamartinez.cl` al iniciar la 01-02. |
| 2026-12-10 | Iteración 01-02 en revisión: [línea base de producción](linea-base-produccion.md) creada, con Material Symbols como principal peso y Lighthouse móvil 56–73 en una corrida única ([bitácora](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-02.md)). |
| 2026-12-10 | Ajustes de la revisión de la 01-02: Lighthouse móvil pasa a mediana de 3 corridas por página (puntaje 70–74, LCP 8,8–10,0 s) e INP queda «sin datos» ([bitácora](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-02.md)). |
| 2026-12-10 | Decisiones del desarrollador: `pages.dev` no redirige por ahora (Épica 02); los enlaces siguen con `.html` y `canonical`/`og:url` de la 01-03 usan la URL limpia; se reduce Material Symbols en una iteración nueva de la Épica 01; Web Analytics de la Épica 02 se reformula porque ya está activo. Propuesta P-003 para `AGENTS.md` §1. |
| 2026-12-10 | Iteración [01-06 · Reducción de la fuente de íconos](../10_epicas/epica-01-estabilizacion-y-medicion/iteracion-01-06-reduccion-fuente-iconos.md) creada (Pendiente, depende de 01-02); la 04-01 pasa a depender también de 01-06. Regla de `icon_names` en las iteraciones 04-01 a 04-07 y propuesta P-004 para `DESIGN.md`. |
| 2026-12-10 | Iteración 01-02 Terminada tras la revisión del desarrollador ([bitácora](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-02.md)). |
| 2026-12-10 | Iteración 01-03 en revisión: description, canonical y Open Graph en las cinco páginas; `og-imagen.jpg` de 1200 × 630 (206 677 B); `<h1 class="sr-only">` en contacto; AUD-01-005 y AUD-01-006 cerrados; se decide `og:image` y se propone P-005 ([bitácora](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-03.md)). |
| 2026-12-10 | Iteración 01-03 Terminada tras verificarla en producción: 11 metaetiquetas una vez por página, `canonical` = `og:url` = URL final sin redirección, `og-imagen.jpg` con `200` `image/jpeg` de 206 677 B ([bitácora](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-03-produccion.md)). |
| 2026-12-10 | Decisión del desarrollador: todas las imágenes actuales son marcadores de posición que se reemplazan en la Épica 03; las 2 de `lh3` se mantienen con su riesgo aceptado (licencia desconocida, URL no permanente) y los autores de Unsplash no se investigan. |
| 2026-12-10 | Iteración 01-04 en revisión: `width`/`height` medidos y `loading` en las 18 `<img>` (eran 5 sin `loading`), CLS 0,000 en 15/15 corridas, inventario de licencias y de ranuras de foto; AUD-01-003, 004 y 007 cerrados; propuesta P-006 ([bitácora](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-04.md)). |
| 2026-12-10 | Iteración 01-04 Terminada tras verificarla en producción: 18 `<img>` con `width`, `height` y `loading`, idénticas al repositorio; consola solo con el beacon bloqueado ([bitácora](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-04-produccion.md)). |
| 2026-12-10 | Iteración 01-05 en revisión: `font-script`, `font-nav` y el comentario «PROPUESTA» retirados de `tailwind.config.js` con el CSS idéntico (mismo SHA-256); AUD-01-009 cerrado; actualización en RDA-004 y RDA-006; propuesta P-007 ([bitácora](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-05.md)). |
| 2026-12-10 | Iteración 01-05 Terminada tras verificarla en producción: CSS publicado con el mismo SHA-256 (`E681B79F…3CC6`); consola de las cinco páginas solo con el beacon bloqueado ([bitácora](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-05-produccion.md)). |
| 2026-12-10 | Iteración 01-06 en revisión: `icon_names` con 6 íconos en las cinco páginas; Material Symbols 2 684 B; `woff2` por página 105 348 B (inicio 143 752 B) en local, meta ≤ 150 000 B cumplida; 2 propuestas de diseño previas ([bitácora](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-06.md)). |
| 2026-12-10 | Iteración 01-06 Terminada tras verificarla en producción: `icon_names` publicado, `woff2` 105 348 B por página (inicio 143 752 B); Lighthouse 12.8.2: LCP 3,3–3,4 s en galería, taller y clases (antes 9,0–10,0 s), inicio y contacto no concluyentes ([bitácora](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-06-produccion.md)). |
| 2026-12-10 | Épica 02 planificada en 6 iteraciones (02-01 a 02-06, [definición](../10_epicas/epica-02-migracion-a-workers/definicion-epica-02.md)); decisiones: Pages compila con `pnpm run build` (RDA-003), se publica `public/` y `wrangler` lo ejecuta el desarrollador. |
| 2026-12-11 | Iteración 02-01 en revisión: Pages publica la raíz (salida vacía) con los 7 documentos internos en `200`; inexistente → `200` con el inicio; *beacon* del proyecto de Pages; HTTPS, `www`, caché 4 h y ofuscación de la zona ([bitácora](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-01.md)). |
| 2026-12-11 | Iteración 02-01 Terminada tras la revisión del desarrollador; AUD-01-010 sigue Abierto hasta versionar la configuración (02-03) ([bitácora](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-01.md)). |
| 2026-12-11 | Ajustes por el inventario 02-01: 02-04 obligatoria antes del DNS y opción A en dos variantes; redirecciones `/index.html` y barra final en 02-03 y 02-05; salida del build en `public/` (02-02); cabeceras en `wrangler dev` (02-03); reglas de zona verificadas en 02-05. Cuatro decisiones nuevas en la sección 5. |
| 2026-12-11 | Decisiones del desarrollador al aprobar los ajustes: la 02-02 va antes de la Épica 04 (sus rutas se actualizan al cerrar la 02-02, solo en `.md`); el criterio de redirecciones sigue en `308` y la 02-03 mide `html_handling` en `wrangler dev`; `Access-Control-Allow-Origin`, `Link`, `www` y el nombre del Worker siguen por decidir (02-03 y 02-05); la 02-05 se propone partir cuando le toque. |
| 2026-12-11 | Iteración 02-02 En curso en la rama `iteracion/02-02-sitio-en-carpeta-public` (`main` y `origin/main` en `abf3e52`, con el cierre de la 02-01). |
| 2026-12-11 | Iteración 02-02 en revisión: sitio movido a `public/` con 18 renombres, build y `content` ajustados con el CSS idéntico (mismo SHA-256), 30 cargas locales sin mensajes en la consola, RDA-010, propuestas P-008 y P-009 y rutas de la Épica 04 actualizadas en 26 líneas de `.md`; falta el despliegue y su verificación en producción ([bitácora](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-02.md)). |
| 2026-12-11 | Hallazgo: `DESIGN.md` contiene desde el commit `32a16e0` el texto de las propuestas y no el sistema de diseño; se registra como P-009 y como decisión por tomar, sin tocar el archivo. |
| 2026-12-11 | Revisión de la 02-02 (commit `e0cad9f`): comentario de `tailwind.config.js` actualizado con el CSS idéntico; P-009 completada con los seis cambios a reaplicar tras restaurar `DESIGN.md`; «Rollback» decidido para el paso (d); propuesta `*.stackdump`; `sh.exe.stackdump` sí estuvo versionado una vez ([bitácora](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-02-correccion.md)). |
| 2026-12-11 | La 02-02 se fusionó a `main` con el directorio de salida de Pages en `public` y el despliegue salió exitoso; el desarrollador aprueba la bitácora de corrección, deja `DESIGN.md` para restaurarlo él (P-009) y elimina `sh.exe.stackdump` sin reescribir historial. |
| 2026-12-11 | Verificación en producción de la 02-02 ([bitácora](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-02-produccion.md)): páginas, recursos, SHA-256 del CSS (`e681b79f…3cc6`), *beacon*, `email-decode`, redirecciones y cabeceras iguales a la 02-01; consola solo con el *beacon* bloqueado. Seis de los siete documentos internos siguen reales en el dominio desde una copia en caché (`Age` ≈ 14 h 25 min); `pages.dev` los devuelve como el inicio. La iteración sigue En revisión. |
| 2026-12-11 | `*.stackdump` agregado a `.gitignore` (línea 79) con la consulta aprobada; la propuesta de la sección 6 queda aplicada. |
| 2026-12-11 | Criterio de producción de la 02-02 ajustado por el desarrollador a «los seis documentos internos no responden con su contenido real»; `/static/css/input/styles.css` se publica a propósito (RDA-010). Cuatro redacciones de la 02-03 corregidas (cuatro `.html`, tarea 5, contenido real en lugar de «no responden `200`» y el CSS de entrada publicado). |
| 2026-12-11 | Segunda medición en producción tras el «Purge Everything» del desarrollador ([bitácora](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-02-produccion-2.md)): los seis documentos siguen reales sin parámetro, con el mismo `ETag` y la misma hora de almacenamiento (`Age` 56 655 a 56 799 s); siete rutas más de la raíz devuelven el inicio; páginas, CSS, *beacon*, redirecciones y cabeceras sin cambios (los `ETag` de CSS, JS y SVG pasan de débiles a fuertes). La 02-02 sigue En revisión. |
| 2026-12-11 | Diagnóstico de las copias ([bitácora](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-02-produccion-3.md)): la purga de zona fue exitosa (Audit Log, 17:29:44 UTC) y las seis copias siguen, así que la hipótesis de la caché de zona queda descartada (corrige a las dos bitácoras anteriores, que hablan de «caché»). Medido: `HEAD` con `Content-Length: 32` frente a un `GET` con el tamaño real, `x-robots-tag: noindex` y `s-maxage=604800` solo en esas seis respuestas, `304` a `If-None-Match`, ignoran `no-cache`; guardadas hacia las 01:49:46 UTC; vencimiento supuesto el 2026-12-18 a las 01:49:46 UTC. Mecanismo sin identificar; opciones listadas para que el desarrollador decida. La 02-02 sigue En revisión. |
| 2026-12-11 | **Riesgo aceptado por el desarrollador** (criterio (b) de la 02-02): `/AGENTS.md`, `/README.md`, `/package.json`, `/_planificacion/README.md`, `/.claude/settings.json` y `/.mcp.json` siguen sirviendo su contenido real en el dominio desde una capa que no controla, hasta el vencimiento calculado (2026-12-18 01:49:46 UTC) o la migración a Workers, lo que ocurra primero. Los archivos no contienen secretos y no se hacen cambios en Cloudflare. Supuestos: `Age` no se reinicia, la capa respeta `s-maxage` y nada la renueva; que la migración las retire no está verificado ([bitácora 3](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-02-produccion-3.md)). Seguimiento en la 02-05. |
| 2026-12-11 | Iteración 02-02 Terminada con una excepción documentada: el criterio de producción se parte en (a) «el despliegue no publica los documentos internos», cumplido (`pages.dev`, `?cb=` y siete rutas más de la raíz), y (b) «el dominio no sirve copias antiguas de los seis documentos», abierto como riesgo aceptado. Se agrega a la 02-05 la regla de medir solo después del cambio de dominio y se anota el aprendizaje H2 (consultar una ruta pública antes de retirarla puede dejar una copia). |
| 2026-12-11 | Épica 05 · Migración a Astro planificada en 7 iteraciones (05-01 a 05-07, [definición](../10_epicas/epica-05-migracion-a-astro/definicion-epica-05.md)), después de las épicas 02, 03 y 04; se revisan al cerrar la épica anterior. |
| 2026-12-11 | Corrección del registro: el commit `3ea5b59` (Épica 05) lo reescribió (causa probable, sin confirmar: se editó sobre una versión anterior al cierre de la 02-02) y revirtió su estado `Terminada`, tres bitácoras de producción, la fila de seguimiento de la 02-05 y siete filas de historial. Se restauran desde `5174c53` y se conservan los agregados de la Épica 05. |
| 2026-12-11 | Épica 06 · Ajustes continuos creada como épica permanente ([RDA-011](decisiones.md), [definición](../10_epicas/epica-06-ajustes-continuos/definicion-epica-06.md)) con 5 iteraciones: tipografía de rótulos (06-01), fotografías propias (06-02 y 06-03, trasladadas desde la 03-03) y guía de tallas (06-04 y 06-05). La 04-01 pasa a depender de la 06-01; propuestas P-010 y P-011. |
| 2026-12-11 | Iteración 02-03 En curso en la rama `iteracion/02-03-configuracion-workers`. Decisiones del desarrollador: Worker `natalia-martinez` con `workers_dev: false`, `not_found_handling: 404-page` sin crear `404.html`, `Access-Control-Allow-Origin: *` y `Link` descartados; se retiran de «Decisiones por tomar» y quedan en la RDA-012 (`Propuesta`). Propuesta de la página 404 propia en la sección 6. El agente propone `wrangler` 4.173.1 y `compatibility_date` 2026-12-08, a la espera de la confirmación del desarrollador para crear `wrangler.jsonc`. En la línea de la corrección de `606fee6`, la causa pasa a «causa probable». |
| 2026-12-11 | 02-03: el desarrollador elige `wrangler@4.172.1` y `compatibility_date` 2026-12-07 (inferida del número de `workerd`, sin comprobar): la 4.172.1 exige Node ≥ 22.12.0 y el build de Pages usa 22.13.0; la 4.173.1 exige ≥ 22.19.0. Se crea `wrangler.jsonc` con consulta aprobada (JSON válido, sin `main` ni `routes`) y se actualizan la iteración y la RDA-012. |
| 2026-12-11 | 02-03, primera medición en `wrangler dev`: URL limpias y recursos correctos, documentos internos en `404`; ruta inexistente en `404` sin cuerpo ni `Content-Type` (aceptado como cambio visible); redirecciones en `307` y sin `nosniff` ni `referrer-policy`. Decisiones del desarrollador: opción B con `public/_redirects` (9 reglas en `308`) y `public/_headers` (dos cabeceras). Archivos creados; la remedición espera el reinicio de `wrangler dev`. Riesgo anotado: al fusionar, Pages también leerá esos archivos y `wrangler.jsonc`. |
| 2026-12-11 | 02-03, remedición en `wrangler dev` (19:34 UTC) tras crear `public/_redirects` y `public/_headers`: las 9 redirecciones en `308` y sin bucles, `nosniff` y `referrer-policy` en todas las rutas medidas, `/_headers` y `/_redirects` sin servirse, y el `404` y los documentos internos igual que antes. Quedan por hacer el `--dry-run` y la bitácora. |
| 2026-12-11 | Iteración 02-03 en revisión: `wrangler.jsonc`, `public/_redirects` (9 reglas en `308`) y `public/_headers` creados; medido en `wrangler dev` y con `--dry-run` sin errores; el `404` sin `404.html` queda sin cuerpo (cambio visible aceptado); RDA-012 en `Propuesta`. AUD-01-010 sigue abierto hasta decidir si se cierra aquí o en la 02-05 ([bitácora](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-03.md)). |
| 2026-12-11 | Verificación en producción de la 02-03 ([bitácora](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-03-produccion.md)): cinco páginas, nueve redirecciones en `308`, `www` y `http://` sin cambios, `nosniff` y `referrer-policy` una sola vez, `/_headers` y `/_redirects` sin servirse, CSS con el SHA-256 esperado, *beacon* y `email-decode`. Observación: la cabecera `Link` dejó de enviarse tras la fusión. El despliegue en el panel lo declara el desarrollador como revisado y correcto. |
| 2026-12-11 | Iteración 02-03 Terminada. AUD-01-010 queda abierto como «parcial: configuración versionada, aún sin efecto en producción» y se cierra en la 02-05; RDA-012 sigue en `Propuesta` hasta que la 02-05 la haga regir. La 02-05 incorpora `wrangler@4.172.1`, la comparación de `/index`, `/index/`, `/galeria.html/` y `/Galeria`, y la fecha de compatibilidad por confirmar. |
| 2026-12-11 | Hallazgos del panel (declarados por el desarrollador): existen dos sitios de Web Analytics, el de Pages (`14df16cd…ffda`) y uno `nataliamartinez.cl` (`c03f3b12…4667`) que estaba en «Automatic setup» con 0 vistas, lo que contradice la bitácora 02-01; el desarrollador lo deja en «JS Snippet». Decisión B2 (RDA-013). |
| 2026-12-12 | Iteración 02-04 en revisión: *snippet* manual idéntico en las cinco páginas (un *beacon* por página en local, consola solo con el bloqueo esperado), RDA-013 `Aceptada`, P-012 propuesta, traslape de dos *beacons* hasta la 02-05 documentado, y la 02-05 ajustada (verificación previa del Worker, corte con interrupción, `www`, prueba `/zz-prueba-dominio`). Falta medir producción tras la fusión ([bitácora](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-04.md)). |
| 2026-12-12 | La 02-04 se trabajó directamente en `main`, sin rama, y el desarrollador la commiteó ahí (`031ceb3`), con Pages desplegando; no se reescribió historia. Se propone la regla de inicio P-013 (si la rama es `main`, el agente se detiene y pide crearla antes de editar). |
| 2026-12-12 | Iteración 02-04 Terminada tras verificarla en producción ([bitácora](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-04-produccion.md)): CSS publicado `415e474d…d6e0` (igual al build), dos *beacons* por página (manual `c03f3b12…4667` antes de `index.js`, Pages `14df16cd…ffda` después), cabeceras, redirecciones y consola como en la 02-03 (`Link` volvió en las páginas HTML). Prueba del desarrollador en el panel (declarada, una sola visita): `/zz-prueba-dos` apareció en el sitio `nataliamartinez.cl` y no en el de Pages. `.static` (+24 B) aceptada sin `blocklist`; RDA-013 `Aceptada`; la 02-05 queda solo con la verificación posterior al DNS y la recomendación del subdominio de prueba. |
