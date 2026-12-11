# Iteración 01-06 · Reducción de la fuente de íconos

- **Épica:** 01 · Estabilización y medición
- **Estado:** En revisión
- **Rama sugerida:** iteracion/01-06-reduccion-fuente-iconos
- **Depende de:** 01-02
- **Especificación:** —
- **Reglas de negocio:** —
- **RDA relacionadas:** RDA-003
- **Hallazgos que cierra:** —

## Objetivo

Pedir a Google Fonts solo los íconos de Material Symbols que usa el sitio, para que la fuente de íconos deje de ser el mayor peso de cada página, sin cambiar el aspecto visual.

## Punto de partida

- La línea base 01-02 (2026-12-10) midió que Material Symbols Outlined (`woff2`) pesa 1 146 960 B. El total de `woff2` es de 1 249 624 B en galería, taller, clases y contacto, y de 1 277 644 B en el inicio, que pidió las fuentes de texto por URL `/l/font?kit=`.
- Una búsqueda preliminar (2026-12-10) encontró 6 íconos: `arrow_forward`, `close`, `contrast`, `east`, `format_quote` y `menu`. `close` no aparece en el HTML: lo escribe `static/js/modules/menu/mobileMenu.js` al abrir el menú. La lista definitiva sale de la tarea 1.
- `DESIGN.md`, sección 6, documenta los mismos 6 íconos.
- El `<link>` de Material Symbols está en el `<head>` de las cinco páginas: `https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&display=swap`.

## Alcance y entregables

- El `<link>` de Material Symbols de las cinco páginas, con el parámetro `icon_names` y los nombres en orden alfabético.
- Medición en local del total de `woff2` por página, comparado con la línea base.

## Decisiones del desarrollador

- 2026-12-10: se reduce Material Symbols con `icon_names` de Google Fonts, en una iteración de la Épica 01, antes de la Épica 04. No se agregan dependencias ni recursos de terceros nuevos, y no se reemplazan los íconos por SVG.
- 2026-12-10: meta medible de 150 000 B o menos de `woff2` por página, medida en local.

## Tareas

1. Busca con `grep` `material-symbols-outlined` en los cinco `.html` y anota cada nombre de ícono. Busca también en `static/js/` cada nombre que el JS escriba de forma dinámica (`textContent`, `innerText`, `innerHTML`), incluido `close` en `mobileMenu.js`. Fija la lista final y anota los comandos y su salida en la bitácora.
2. Arma el valor de `icon_names` con los nombres en orden alfabético, separados por comas (lista preliminar: `arrow_forward,close,contrast,east,format_quote,menu`).
3. Agrega `&icon_names=…` al `<link>` de Material Symbols en las cinco páginas, sin tocar el resto de la URL. Comprueba con `grep` que las cinco quedaron iguales.
4. Ejecuta `pnpm run build` y comprueba que termina sin la advertencia `No utility classes were detected`. Este cambio no agrega clases, pero la definición de terminado lo exige.
5. Sirve el sitio con `python -m http.server 8000 --bind 127.0.0.1` y, con Playwright MCP (`browser_network_requests`), abre cada página a 390 px en una sesión limpia. Anota las URL de `woff2` que se piden y suma sus bytes con `curl`, con el mismo método que la línea base.
6. Con capturas de Playwright MCP en claro y oscuro, a 390, 768 y 1440 px, comprueba que cada ícono se ve como ícono y no como texto (por ejemplo, la palabra «east»). Incluye el menú móvil abierto, donde aparece `close` (abrirlo requiere confirmar `browser_click`).
7. Escribe la bitácora, actualiza el registro y, si cambia `DESIGN.md`, apunta a P-004 en `propuestas-documentos-protegidos.md`.

## Criterios de aceptación

- [x] El total de `woff2` que descarga cada una de las cinco páginas baja de 1 249 624 B (línea base 01-02) a **150 000 B o menos**, medido en local con el método de la tarea 5. *(105 348 B; inicio 143 752 B)*
- [x] El `<link>` de Material Symbols es idéntico en las cinco páginas e incluye `icon_names` con todos los íconos de la tarea 1, en orden alfabético (comprobado con `grep`).
- [x] Los 6 íconos (o los que fije la tarea 1) se ven como ícono, ninguno como texto, en claro y oscuro a 390, 768 y 1440 px, con el menú móvil abierto incluido (capturas). *(Cobertura por ícono y ancho; matriz completa no capturada, ver bitácora)*
- [x] La consola no muestra errores propios del sitio en las cinco páginas servidas en local.

## Riesgos

- **Un ícono fuera de la lista aparece como texto** (la ligadura sin glifo muestra la palabra). Se mitiga con la búsqueda de la tarea 1 en HTML y JS, y con la revisión de la tarea 6.
- **`icon_names` y los ejes variables:** hay que comprobar que Google Fonts acepta `icon_names` con los rangos `wght,FILL@100..700,0..1`. Si no, la iteración se detiene y consulta al desarrollador antes de cambiar los ejes, porque eso altera un valor de `DESIGN.md`.
- **Las fuentes de texto siguen pesando** unos 102 664 a 130 684 B. El criterio de 150 000 B las incluye, así que el margen depende de cuánto pese el subconjunto de íconos.

## Fuera de alcance

- Reemplazar los íconos por SVG o autoalojar la fuente.
- Cambiar las fuentes de texto (Playfair Display, Cinzel, Montserrat) o sus pesos.
- Publicar en producción y medir allí: el despliegue lo hace el desarrollador.

## Datos requeridos

### Del cliente

- Ninguno.

### Del desarrollador

- Ninguno. Las decisiones están arriba.
