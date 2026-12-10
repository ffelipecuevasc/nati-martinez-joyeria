# Bitácora 01-03 · Metadatos y encabezado de contacto

- **Fecha:** 2026-12-10
- **Agente:** Claude Code · Claude Opus 5.5
- **Rama:** iteracion/01-03-metadatos-y-encabezado-contacto
- **Estado final:** En revisión

## Resumen

Las cinco páginas tienen ahora en el `<head>` su `meta description`, su `<link rel="canonical">` y las etiquetas Open Graph (`og:type`, `og:locale`, `og:url`, `og:title`, `og:description`, `og:image` con su ancho, alto y `alt`). Todas usan las URL limpias del dominio canónico `https://nataliamartinez.cl`. `contacto.html` tiene un `<h1 class="sr-only">Contacto</h1>`, que no cambia el aspecto de la página. La imagen `og:image` es un recorte de 1200 × 630 del colgante «Tierra Nómada» (Unsplash), guardado en `static/img/og-imagen.jpg`. El desarrollador aprobó todos los textos en el chat antes de implementarlos.

## Archivos creados o modificados

| Archivo | Cambio |
| :------ | :----- |
| `index.html`, `galeria.html`, `taller.html`, `clases.html`, `contacto.html` | 12 líneas nuevas en el `<head>`, después de `<title>` (description, canonical y bloque Open Graph) |
| `contacto.html` | `<h1 class="sr-only">Contacto</h1>` al comienzo del bloque central de `<main>` |
| `static/img/og-imagen.jpg` | Nuevo: 1200 × 630, JPEG, 206 677 B |
| `static/css/output/tailwind.css` | Regenerado; agrega `.sr-only` |
| `iteracion-01-03-metadatos-y-encabezado-contacto.md` | Contenido aprobado, criterio de encabezados ajustado (con aprobación), estado y casillas |
| `registro-pendientes.md`, `auditoria-tecnica.md` | Estado, backlog, datos pendientes, decisiones e historial; AUD-01-005 y AUD-01-006 cerrados |
| `propuestas-documentos-protegidos.md` | Nueva propuesta P-005 (`DESIGN.md` §7, imagen Open Graph local) |

## Verificación

- Conteo de caracteres con PowerShell (`.Length`): index 152, galeria 152, taller 152, clases 151 y contacto 154. Además, el script de inserción se detiene si alguna description queda fuera del rango 150–160.
- Conteo por página con expresión regular sobre el HTML: las 11 etiquetas (`description`, `canonical`, `og:type`, `og:locale`, `og:url`, `og:title`, `og:description`, `og:image`, `og:image:width`, `og:image:height` y `og:image:alt`) aparecen **1 vez** cada una en las cinco páginas. `canonical` y `og:url` coinciden: `/`, `/galeria`, `/taller`, `/clases` y `/contacto` sobre `https://nataliamartinez.cl`.
- `og:title` se copió del `<title>` de cada página con el mismo script, así que son idénticos por construcción.
- Secuencia de encabezados: index `1 2 3 3 3 3 2 4 4 4 3`, galeria `1 2 2 2 2 3`, taller `1 2 3 2 2`, clases `1 2 2 2` y contacto `1`. Hay un solo `<h1>` por página. El único salto (`h2`→`h4` en index) ya existía.
- `pnpm run build`: termina sin errores y sin `No utility classes were detected`. `.sr-only{` y `.bg-background{` están en el CSS generado.
- Imagen: la URL de Unsplash con `fm=jpg&fit=crop&crop=entropy&w=1200&h=630&q=75` entrega 1200 × 630 en JPEG, de 206 677 B (menos de 300 KB). La revisé a la vista antes de copiarla al repositorio: el colgante queda centrado. No hizo falta ninguna herramienta de edición.
- `python -m http.server 8000 --bind 127.0.0.1`: las cinco páginas, `og-imagen.jpg`, `tailwind.css` e `index.js` responden `200`. El servidor quedó detenido al terminar.
- Playwright MCP, solo observando y sin `filename`: capturas de contacto a 390 × 844 y 1440 × 900, en claro y oscuro, de **antes** (producción `https://nataliamartinez.cl/contacto`, que equivale a `main`) y **después** (local). Las ocho se ven iguales. El snapshot muestra `heading "Contacto" [level=1]` en el árbol de accesibilidad.
- Consola: en local, ningún error ni advertencia. En producción aparece solo `ERR_BLOCKED_BY_CLIENT` del beacon de Cloudflare Web Analytics, que ya estaba registrado en la línea base 01-02.

## Criterios de aceptación

- [x] Cada página tiene exactamente una vez cada etiqueta, con URL absolutas del dominio de producción (conteo de arriba).
- [x] Los textos publicados son idénticos a los de «Contenido aprobado»: se insertaron desde las mismas cadenas aprobadas.
- [x] `contacto.html` tiene un único `<h1>` y no hay saltos de encabezado nuevos (criterio ajustado con aprobación del desarrollador).
- [x] Las capturas de contacto antes y después no difieren (el `<h1>` es `sr-only`).
- [x] `pnpm run build` sin errores ni la advertencia.

## Diferencias entre lo planificado y lo encontrado

- El criterio original pedía una jerarquía sin saltos en las cinco páginas, pero `index.html` salta de `h2` («Aprende el Oficio») a `h4` (tarjetas de clases). Eso es AUD-02-004, asignado a las iteraciones 04-05 y 04-06. Con aprobación del desarrollador, el criterio quedó como «contacto con un único `<h1>` y ningún salto de encabezados nuevo».
- La captura «antes» se tomó en producción y no en un `main` local, para no tener que cambiar de rama a mitad del trabajo.

## No se pudo verificar

- Cómo se ven las tarjetas al compartir en redes (Facebook, WhatsApp, LinkedIn): hace falta el sitio desplegado. Tampoco revisé 768 px, porque `<head>` y `sr-only` no cambian el diseño.

## Revisión manual del desarrollador

- Después del despliegue, pega `https://nataliamartinez.cl/contacto` en el depurador de Facebook o en un chat de WhatsApp y confirma la tarjeta: imagen, título y descripción.

## Decisiones tomadas

- `<h1>` de contacto solo para lectores de pantalla (opción B). **Nota para la 04-07:** darle a contacto un título visible y retirar `sr-only`.
- `og:image` guardada en el repositorio (`static/img/og-imagen.jpg`) y no enlazada directamente a Unsplash. Se usa la licencia Unsplash que ya documenta `DESIGN.md` §7 (Lena Laurentez). Se reemplaza cuando lleguen las fotos propias (Épica 03).
- La description de contacto omite «Providencia, con cita previa», porque la clienta no ha confirmado ese dato.

## Pendientes y riesgos

- `DESIGN.md` §7 documenta las imágenes remotas, pero no `static/img/og-imagen.jpg` ni dice que ya hay una foto local además del favicon. Queda registrado como propuesta en `propuestas-documentos-protegidos.md`.
- Las descripciones dicen «metales reciclados» y «en Chile», tomados de los textos actuales de la galería y de `producto.md`. Si la clienta cambia esos textos en la Épica 03, hay que revisar las descripciones.

## Revisión

- **Resultado frente al objetivo:** cumplido. Las cinco páginas tienen sus metadatos y contacto tiene su `<h1>`, sin ningún cambio visual.
- **Qué aprendimos:** Unsplash recorta y comprime desde la URL, así que no hace falta instalar herramientas de imagen. La comparación «antes» se puede hacer contra producción.
- **Qué cambia para lo que sigue:** la 04-07 debe hacer visible el `<h1>` de contacto. La 01-04 debe incluir `og-imagen.jpg` en el inventario de licencias.

## Commit sugerido

`Épica 01 - Iteración 01-03: agrega meta description, canonical y Open Graph con og-imagen.jpg en las cinco páginas y un h1 sr-only en contacto`
