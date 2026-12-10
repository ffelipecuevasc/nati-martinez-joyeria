# Iteración 04-04 · Inicio · obras de autor y contacto

- **Épica:** 04 · Refinamiento visual
- **Estado:** Pendiente
- **Rama sugerida:** iteracion/04-04-inicio-obras-y-contacto
- **Depende de:** 04-01
- **Especificación:** —
- **Reglas de negocio:** —
- **RDA relacionadas:** RDA-009
- **Hallazgos que cierra:** AUD-02-001, AUD-02-003

## Objetivo

Que las obras de autor del inicio se presenten en una composición editorial con leyendas siempre visibles y enlaces reales, y que el cierre de contacto gane presencia.

## Punto de partida

- `#galeria`: rótulo «Colección Destacada», `h2` centrado, tres `figure` iguales de 3:4 (la segunda bajada 64 px) con leyenda solo al pasar el mouse y `cursor-pointer`; «Explorar Catálogo Completo» al final, enlazado a `contacto.html` (AUD-02-001, AUD-02-003).
- `#contacto`: rótulo «Consultas & Encargos», `h3` «¿Hablamos?» y el correo en Montserrat.

## Alcance y entregables

- **Cabecera de obras:** `h2` «Obras de Autor» (`text-section`, Playfair itálica) alineado a la izquierda, un filete suave que ocupa el espacio intermedio y, a la derecha, «Explorar Catálogo Completo» con `.link-line` → `galeria.html`. Sin rótulo superior. En móvil, el enlace baja bajo el título.
- **Composición en 12 columnas:** «Génesis» ocupa 6 columnas en 4:5; «Tierra Nómada» y «Luz de Viento» ocupan 3 columnas cada una en 3:4, bajadas `clamp(64px, 10vw, 160px)` y `clamp(24px, 4vw, 56px)`. Bajo 900 px: «Génesis» a todo el ancho y las otras dos en dos columnas, la segunda bajada 48 px.
- **Cada obra es un enlace** a `galeria.html` con la foto en `.photo .unveil` y su leyenda siempre visible debajo: un filete suave, el nombre en Playfair itálica (de 1.6 a 2.1rem en la grande y 1.35rem en las pequeñas) y el material en `.label` al 70 %, a la derecha en la grande y debajo en las pequeñas. Al pasar el mouse: zoom de la foto, un marco interior de 1 px marfil que entra 18 px y el nombre en `accent`.
- **Contacto:** `h2` «¿Hablamos?» centrado a `clamp(3rem, 2rem + 4vw, 5.5rem)`; «Consultas & Encargos» debajo del título en `.label`, entre dos filetes de `ornament` de 40 px; el correo en Playfair itálica, `clamp(1.5rem, (100vw − 3rem) / 14, 3.4rem)`, con un subrayado de `accent` que se dibuja en 0.9 s.

## Tareas

1. Reescribe la cabecera de `#galeria` sin el rótulo y con el enlace a `galeria.html`.
2. Reemplaza las tres `figure` por enlaces con foto y leyenda visible, en la composición de 12 columnas y su versión móvil.
3. Agrega a `styles.css` la leyenda (`.piece-caption`) y el marco interior al pasar el mouse.
4. Reescribe `#contacto` con `h2`, el subtítulo entre filetes y el correo grande.
5. Ejecuta `pnpm run build` y toma capturas de ambas secciones a 390, 768 y 1440 px, en claro y en oscuro.
6. Registra la propuesta para `DESIGN.md` (sección 5), escribe la bitácora y actualiza `auditoria-tecnica.md` y el registro.

## Criterios de aceptación

- [ ] «Explorar Catálogo Completo» y las tres obras enlazan a `galeria.html`.
- [ ] Los nombres y materiales de las tres obras se ven sin pasar el mouse a 390 px (captura).
- [ ] No queda `cursor-pointer` en elementos que no son enlaces.
- [ ] El correo no desborda a 360 px (captura).
- [ ] Ambas secciones tienen un `h2` y ningún rótulo sobre el título.

## Fuera de alcance

- La página `galeria.html` (iteración 04-06).

## Datos requeridos

### Del cliente

- Ninguno.

### Del desarrollador

- Si la iteración agrega un ícono de Material Symbols, su nombre se suma a `icon_names` del `<link>` de las cinco páginas, en orden alfabético (regla de la 01-06; propuesta P-004 para `DESIGN.md`). Sin eso, el ícono se ve como texto.
