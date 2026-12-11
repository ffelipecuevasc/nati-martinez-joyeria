# Bitácora 01-06 · Reducción de la fuente de íconos

- **Fecha:** 2026-12-10
- **Agente:** Claude Code · Claude Opus 5.5
- **Rama:** iteracion/01-06-reduccion-fuente-iconos
- **Estado final:** En revisión

## Resumen

Se agregó `&icon_names=arrow_forward,close,contrast,east,format_quote,menu` al `<link>` de Material Symbols de las cinco páginas, sin tocar los ejes ni el resto de la URL. La fuente de íconos pasa de 1 146 960 B a 2 684 B. El total de `woff2` por página baja de 1 249 624 B a 105 348 B en galería, taller, clases y contacto, y de 1 277 644 B a 143 752 B en el inicio. No cambia el aspecto ni las clases de Tailwind.

## Archivos creados o modificados

| Archivo | Cambio |
| :------ | :----- |
| `index.html`, `galeria.html`, `taller.html`, `clases.html`, `contacto.html` | Línea 44: `icon_names` en el `<link>` de Material Symbols |
| `_planificacion/10_epicas/epica-01-estabilizacion-y-medicion/iteracion-01-06-reduccion-fuente-iconos.md` | Estado y criterios |
| `_planificacion/00_producto/registro-pendientes.md` | Estado, backlog, propuestas e historial |
| `_planificacion/00_producto/linea-base-produccion.md` | Nota con la medición local posterior a la 01-06 |
| `_planificacion/10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-06.md` | Esta bitácora |

## Verificación

**Tarea 1: búsqueda de íconos.**

- Grep `material-symbols-outlined[^>]*>[^<]*<` en `*.html`: 19 coincidencias, el mismo número que el conteo de la clase (index 6, clases 5, taller 4, galería 2, contacto 2). No hay spans con el nombre en otra línea. Los nombres son `arrow_forward` (3), `contrast` (5), `east` (5), `format_quote` (1) y `menu` (5).
- Grep `textContent|innerText|innerHTML|material` en `static/js/`:
  - `mobileMenu.js:33` escribe `"close"`.
  - `mobileMenu.js:42` escribe `"menu"`.
  - `scrollProgress.js:28` escribe un porcentaje, que no es un ícono.
- Lista final: `arrow_forward, close, contrast, east, format_quote, menu`. Coincide con la preliminar y con `DESIGN.md` §6.

**Antes de editar: aceptación de Google Fonts.**

- `curl` del CSS con `icon_names` y los ejes `wght,FILL@100..700,0..1`: responde `HTTP 200`, con un `@font-face` de `font-weight: 100 700` y un `woff2` en `/l/font?kit=…&v=v391`.
- Ese `woff2` pesa 2 684 B (`font/woff2`). La respuesta no expone el eje `FILL`. Hoy ningún ícono usa relleno.

**Tareas 3 y 4.**

- Grep de la URL de Material Symbols: es idéntica en las cinco páginas (línea 44) e incluye `icon_names` en orden alfabético.
- `pnpm run build`: termina con «Done in 396ms», sin la advertencia `No utility classes were detected`. `.bg-background` está presente. `tailwind.css` no cambió (git no lo marca como modificado).

**Tarea 5: medición local.** Con `python -m http.server 8000 --bind 127.0.0.1`, Playwright a 390 px y `browser_network_requests` filtrado por `gstatic`, se sumaron los bytes con `curl`:

| Archivo `woff2` | Bytes |
| :-------------- | ----: |
| Material Symbols (subconjunto) | 2 684 |
| Playfair Display normal (`nuFkD…`) | 38 804 |
| Cinzel (`8vIJ7…`) | 25 904 |
| Montserrat (`JTUSj…`) | 37 956 |
| Playfair Display itálica (`nuFiD…`, solo en el inicio) | 38 404 |

| Página | `woff2` antes (01-02) | `woff2` después | Diferencia |
| :----- | ----: | ----: | ----: |
| Inicio | 1 277 644 | 143 752 | −88,7 % |
| Galería | 1 249 624 | 105 348 | −91,6 % |
| Taller | 1 249 624 | 105 348 | −91,6 % |
| Clases | 1 249 624 | 105 348 | −91,6 % |
| Contacto | 1 249 624 | 105 348 | −91,6 % |

Las fuentes de texto suman 102 664 B, igual que en la línea base. En el inicio se pidieron por `/s/`, no por `/l/font?kit=` como en la 01-02. El margen del inicio frente a la meta es de 6 248 B.

**Tarea 6: revisión visual.** Capturas con Playwright y `prefers-reduced-motion: reduce`, sin `filename`. Quedaron en `.playwright-mcp/`, que está en `.gitignore`.

| Ancho | Claro | Oscuro |
| :---- | :---- | :----- |
| 390 | inicio, taller y clases (página completa) | galería (con el menú abierto) y contacto (vista), inicio (página completa) |
| 768 | taller (página completa) | clases (página completa), galería (vista) |
| 1440 | inicio (página completa), contacto (vista) | clases y taller (página completa) |

- Los 6 íconos se ven como glifo en todas las capturas. Ninguno aparece como palabra.
- En la captura ampliada de `format_quote` se ve la comilla.
- En clases a 1440 px, `east` rota correctamente con `xl:rotate-180`.
- `close` aparece con el menú abierto en galería, a 390 px en oscuro (clic confirmado por el desarrollador).

**Consola:** `browser_console_messages` (nivel warning, toda la sesión) dio 0 errores y 0 advertencias.

El servidor y el navegador quedaron cerrados.

## Criterios de aceptación

- [x] El total de `woff2` es de 150 000 B o menos por página: 105 348 B en cuatro páginas y 143 752 B en el inicio.
- [x] El `<link>` es idéntico en las cinco páginas, con `icon_names` alfabético (grep).
- [x] Los 6 íconos se ven como ícono en claro y oscuro a 390, 768 y 1440 px, con el menú abierto: cada ancho tiene capturas en los dos temas, y cada ícono aparece en las capturas. La matriz completa de página × tema × ancho no se capturó (ver «No se pudo verificar»).
- [x] Sin errores en la consola (0 errores y 0 advertencias en las cinco páginas).

## Diferencias entre lo planificado y lo encontrado

- El inicio pidió las fuentes de texto por `/s/` y no por `/l/font?kit=`. Su total de texto es de 141 068 B, y no los 130 684 B que estimaba la iteración, porque incluye la itálica de Playfair Display.

## No se pudo verificar

- No se capturaron todas las combinaciones de página × tema × ancho (30). Faltan, entre otras:
  - `arrow_forward` a 768 px y a 1440 px en oscuro.
  - `format_quote` a 390 px y a 768 px en oscuro.
  - `close` en claro.

  El glifo sale del mismo archivo en ambos temas (solo cambia el color), así que el riesgo es bajo. Se pueden completar si el desarrollador lo pide.
- La medición fue en local. La de producción queda para después del despliegue.

## Decisiones tomadas

- Se mantienen los ejes `wght,FILL@100..700,0..1`, porque Google los acepta con `icon_names`.
- La regla para íconos nuevos sigue como P-004. No requiere ajustes.

## Pendientes y riesgos

- Un ícono nuevo que no se agregue a `icon_names` aparecerá como texto (P-004 y las iteraciones 04-01 a 04-07).
- Observaciones previas al cambio, que no provoca esta iteración, registradas como propuestas:
  - A 768 px, el nav de escritorio se monta sobre el logotipo («Natalia MartínezINICIO»).
  - A 390 px, el correo de contacto se corta en dos líneas.
- El archivo `sh.exe.stackdump` apareció sin seguimiento en la raíz, por una falla de `sh` durante la sesión. Queda para que el desarrollador lo elimine.

## Revisión

- **Resultado frente al objetivo:** cumplido. La fuente de íconos deja de ser el mayor peso (2 684 B) y el aspecto no cambia.
- **Qué aprendimos:** `icon_names` funciona con los ejes variables. Ahora el inicio es la página que más se acerca al límite, por la itálica de Playfair.
- **Qué cambia para lo que sigue:** la 04-01 queda sin esta dependencia. Conviene medir en producción tras el despliegue (`bitacora-01-06-produccion.md`) y actualizar ahí la línea base.

## Commit sugerido

`Épica 01 - Iteración 01-06: agrega icon_names a Material Symbols en las cinco páginas; woff2 por página baja de 1 249 624 B a 105 348 B (inicio 143 752 B)`
