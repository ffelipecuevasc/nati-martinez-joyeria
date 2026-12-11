# Iteración 06-05 · Ilustración de largos de collar

- **Épica:** 06 · Ajustes continuos
- **Estado:** Pendiente
- **Rama sugerida:** iteracion/06-05-ilustracion-largos-de-collar
- **Depende de:** 06-04
- **Especificación:** —
- **Reglas de negocio:** —
- **RDA relacionadas:** RDA-005, RDA-011
- **Hallazgos que cierra:** —

## Objetivo

Sumar a la sección «Talla de collar» de la guía de tallas una ilustración propia en SVG: un busto de línea fina con los largos de collar marcados. Debe verse bien en claro y en oscuro y ser accesible para lectores de pantalla.

## Punto de partida

- La 06-04 dejó la sección de collar con la lista de largos en texto (35, 40, 45, 50, 60, 70 y 80 cm, o los que confirmó la clienta).
- Referencia: el diagrama de La Diamantería de las capturas del desarrollador (busto de frente con una curva por largo y su rótulo en cm). **No se copia ni se calca:** se dibuja una ilustración nueva, con trazo y proporciones propios y la paleta del sitio.
- `public/static/img/` ya tiene `favicon.svg` como precedente de SVG propio.

## Alcance y entregables

- `public/static/img/largos-de-collar.svg`: busto simplificado de línea fina y una curva por cada largo confirmado, con su rótulo en cm.
- El SVG usa `currentColor` en los trazos y en el texto, para heredar el rol de color de la página y funcionar en claro y en oscuro. Por eso va **en línea** en el HTML o con `<svg><use href="./static/img/largos-de-collar.svg#busto"/></svg>`, nunca como `<img>`, que no hereda `currentColor` (decidir en la tarea 2, con el peso medido).
- Texto alternativo: `role="img"` con `<title>` y `<desc>` que listen los largos y dónde cae cada uno. La lista en texto de la 06-04 se mantiene.

## Tareas

1. Lee la sección de collar de la 06-04, los largos confirmados y la sección de iconografía e imágenes de `DESIGN.md`.
2. Dibuja el SVG a mano con un `viewBox` fijo, sin metadatos de editor y con el trazo fino coherente con los filetes del sitio. Decide `<use>` o en línea según el peso medido.
3. Insértalo en la sección de collar con `width` y `height` (o `aspect-ratio`) explícitos, para que no haya saltos de diseño, y un ancho máximo legible a 390 px.
4. Comprueba que los rótulos en cm no se pisan a 390 px. Si se pisan, se alternan a izquierda y derecha.
5. Verifica a 390, 768 y 1440 px, en claro y en oscuro: contraste de los rótulos (4,5:1 o más) y del trazo (3:1 o más, por ser un gráfico), consola y CLS.
6. Registra en `propuestas-documentos-protegidos.md` lo que `DESIGN.md` debe decir de las ilustraciones propias en SVG, y escribe la bitácora.

## Criterios de aceptación

- [ ] El SVG pesa 6 KB o menos sin comprimir y no contiene `style` en línea, scripts ni referencias externas (`grep` de `<script`, `style=` y `http`).
- [ ] Cambia de color con el tema: capturas en claro y en oscuro sin trazos invisibles.
- [ ] Un lector de pantalla recibe el título y la descripción con todos los largos (comprobado en el árbol de accesibilidad de Playwright).
- [ ] Contraste medido de rótulos (4,5:1 o más) y trazos (3:1 o más) en ambos temas.
- [ ] CLS de la guía en 0,000 y consola sin errores.

## Fuera de alcance

- Ilustraciones para pulsera o anillo: si se piden, son una iteración nueva de la épica.
- Animaciones de la ilustración.

## Datos requeridos

### Del cliente

- Ninguno nuevo (los largos se confirman en la 06-04).

### Del desarrollador

- Aprobación del dibujo en la captura de la tarea 5.
