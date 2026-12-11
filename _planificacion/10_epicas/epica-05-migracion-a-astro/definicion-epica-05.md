# Épica 05 · Migración a Astro

- **Estado:** Pendiente
- **Objetivo:** construir el sitio con Astro como generador estático, con la cabecera, la navegación y el pie escritos una sola vez, sin que cambie lo que ve ni lo que recibe quien visita el sitio: mismas páginas, mismas URL, mismos textos y mismo aspecto, y rendimiento igual o mejor que la medición vigente de `linea-base-produccion.md`.

## Alcance

1. Astro instalado como generador estático (sin adaptador ni código de servidor), con la salida en `dist/` y el Worker de la Épica 02 publicando esa carpeta.
2. Un layout base con el `<head>` común (anti-parpadeo, fuentes, favicon, `noscript`, metadatos por página) y componentes para la navegación y el pie, con la página activa como propiedad.
3. Las cinco páginas migradas a `src/pages/*.astro`, una o dos por iteración, con el sitio publicable en cada paso.
4. La hoja de Tailwind y los módulos de JavaScript procesados por Astro en vez de la CLI de Tailwind y los archivos sueltos de `public/static/`.
5. Las propuestas de cambio a `AGENTS.md`, `README.md`, `DESIGN.md` y `.claude/` que la migración vuelve necesarias.

## Fuera de alcance

- Cambios de diseño, de contenido o de estructura de páginas: la migración es invisible para quien visita el sitio. Lo que se detecte se anota en «Propuestas fuera de alcance» del registro.
- Subir a Tailwind CSS 4 (RDA-002): se mantiene la 3.4 con PostCSS. Si se quiere subir, es otra épica con su RDA.
- Optimización de imágenes con `astro:assets` (`<Image>`, formatos nuevos): cambia pesos y marcado; se propone como trabajo aparte.
- Integraciones de Astro que no hacen falta para migrar (`@astrojs/sitemap`, MDX, frameworks de componentes, `@astrojs/cloudflare`, `@astrojs/check`). `sitemap.xml` sigue como propuesta fuera de alcance.
- Renderizado en el servidor, formularios o cualquier lógica en el Worker: si aparece, se revisa el nivel de proceso (RDA-001).
- Cambiar el formato de los enlaces internos (`galeria.html`) o de las URL publicadas.
- Página `404` propia: depende de lo que decida la Épica 02 con `not_found_handling`.

## Iteraciones

Escritas en detalle el 2026-12-11, por adelantado. Las épicas 02, 03 y 04 cambian el HTML, la configuración de Workers y los documentos protegidos antes de que esta épica empiece, así que al cerrar la épica anterior se revisan según la sección 4.4, paso 5, de `_planificacion/README.md`: no se rehacen, pero se ajustan rutas, conteos y decisiones que hayan cambiado.

| Iteración | Nombre | Depende de |
| :-------- | :----- | :--------- |
| 05-01 | [Astro instalado sin cambiar el sitio](iteracion-05-01-astro-sin-cambios-en-el-sitio.md) | Épicas 02, 03 y 04 cerradas |
| 05-02 | [Layout, navegación, pie y página de contacto](iteracion-05-02-layout-componentes-y-contacto.md) | 05-01 |
| 05-03 | [Páginas de galería y taller](iteracion-05-03-galeria-y-taller.md) | 05-02 |
| 05-04 | [Página de clases](iteracion-05-04-clases.md) | 05-02 |
| 05-05 | [Página de inicio](iteracion-05-05-inicio.md) | 05-02 |
| 05-06 | [Estilos y JavaScript dentro de Astro](iteracion-05-06-css-y-js-en-astro.md) | 05-03, 05-04, 05-05 |
| 05-07 | [Verificación integral y documentos protegidos](iteracion-05-07-verificacion-y-cierre.md) | 05-06 |

## Decisiones de la épica

- La épica va después de las épicas 02, 03 y 04, por decisión del desarrollador (2026-12-11).
- Si la iteración 06-04 (guía de tallas) termina antes de la 05-01, el sitio tiene seis páginas: al revisar estas iteraciones según la sección 4.4, paso 5, de `_planificacion/README.md`, se suma `guia-de-tallas.html` a la iteración que corresponda y los conteos «cinco páginas» de esta definición pasan a seis (2026-12-11).
- Astro funciona solo como generador estático (`output: "static"`, el valor por defecto) y sin adaptador: la documentación de Astro indica que un sitio estático no necesita `@astrojs/cloudflare` para publicarse en Cloudflare.
- Las páginas se generan con `build.format: "file"` (`dist/galeria.html`, no `dist/galeria/index.html`), para que Workers siga resolviendo `/galeria` y redirigiendo `/galeria.html` igual que tras la Épica 02.
- Migración por pasos: lo que todavía no se migra queda en `public/` y Astro lo copia tal cual a `dist/`. Así, cada iteración deja el sitio completo y publicable, y una página migrada convive con las que aún no lo están.
- Cada página se mueve con `git mv public/<pagina>.html src/pages/<pagina>.astro` antes de editarla, para conservar su historial.
- La migración se registra como una RDA nueva, en la 05-01, que reemplaza parcialmente a RDA-002 (framework) y, en la 05-06, actualiza la RDA de hosting vigente (el CSS compilado deja de versionarse).
- Versiones de Astro y de Node: PENDIENTE_DESARROLLADOR hasta la 05-01. Astro 6 exige Node 22.12 o superior, en el equipo del desarrollador y en el entorno donde se compila el despliegue.

## Reglas comunes de la épica

- Ningún texto, enlace, imagen, metadato ni clase de Tailwind cambia al migrar una página. Si una página tiene algo que corregir, se anota como propuesta; no se corrige de paso.
- Cada página migrada se compara con su versión de referencia, guardada antes de moverla en un directorio temporal **fuera del repositorio**: árbol de accesibilidad de Playwright, lista de `href`, `src` y atributos de `<img>`, metaetiquetas del `<head>`, consola, y capturas a 390, 768 y 1440 px en claro y en oscuro. La verificación se hace siempre sobre `astro build` + `astro preview`, no sobre `astro dev`.
- `<script>` y `<style>` que deben llegar tal cual al navegador (el anti-parpadeo, el `<style>` del `noscript`, el módulo de entrada mientras siga en `public/`) llevan `is:inline`. Sin esa directiva, Astro los procesa y cambia su comportamiento.
- Toda dependencia nueva se consulta antes de instalarla, con su peso y su alternativa (`AGENTS.md`, sección 7). Las previstas son `astro` y nada más; Tailwind, PostCSS y Autoprefixer ya están.
- `dist/` y `.astro/` no se versionan.
- Cada iteración registra en `propuestas-documentos-protegidos.md` lo que `AGENTS.md`, `README.md`, `DESIGN.md` o `.claude/` deben decir de lo que implementó; no los edita.
- El despliegue y `wrangler` siguen siendo del desarrollador.

## Criterio de término

- `src/pages/` contiene las cinco páginas en `.astro` y `public/` ya no contiene ningún `.html` (`find public -name '*.html'` sin resultados).
- El `<nav>` y el pie existen una sola vez en el código fuente, en `src/components/` (`grep` del marcado del nav en `src/pages/` sin resultados).
- `pnpm run build` termina sin errores ni advertencias de Tailwind, y `dist/` contiene las cinco páginas con `build.format: "file"`.
- En producción, por cada página: árbol de accesibilidad idéntico al de la referencia previa a la épica, mismos `href`, `src` y metaetiquetas, consola sin errores nuevos y capturas sin diferencias visibles a 390, 768 y 1440 px, en claro y en oscuro.
- URL medidas con `curl` en las cinco páginas con el mismo resultado que dejó la Épica 02 (URL limpia `200` y `.html` con su redirección).
- Peso total y número de peticiones por página iguales o menores que en la medición vigente de `linea-base-produccion.md`, y Lighthouse móvil (mediana de 3 corridas por página, con el comando de esa medición) sin métricas que empeoren; si los rangos se solapan, el resultado es «no concluyente» y no se afirma mejora ni empeoramiento.
- Las propuestas a los documentos protegidos están registradas y el desarrollador las aplicó o descartó.

## Cierre

Al cerrar la épica se escribe `bitacoras/bitacora-05-cierre.md`, con la revisión al cierre. Aquí solo se enlaza.

- **Bitácora de cierre:** —
