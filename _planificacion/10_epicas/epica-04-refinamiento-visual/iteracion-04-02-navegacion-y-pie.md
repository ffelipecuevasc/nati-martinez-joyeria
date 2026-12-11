# Iteración 04-02 · Navegación y pie

- **Épica:** 04 · Refinamiento visual
- **Estado:** Pendiente
- **Rama sugerida:** iteracion/04-02-navegacion-y-pie
- **Depende de:** 04-01
- **Especificación:** —
- **Reglas de negocio:** —
- **RDA relacionadas:** RDA-009
- **Hallazgos que cierra:** —

## Objetivo

Refinar la barra de navegación y el pie en las cinco páginas: navegación transparente sobre la portada del inicio y sólida en el resto, indicador de página activa con filete corto, y pie en dos niveles.

## Punto de partida

- La barra es siempre sólida (`bg-background/90`, `border-b border-hairline`), de 5 px de relleno vertical, y la página activa se marca con un borde inferior completo.
- El pie está en una fila de tres columnas: logotipo, copyright y redes.

## Alcance y entregables

- **Barra:** alto de 84 px (68 px en móvil). En `public/index.html`, transparente con texto marfil `#f5efe8` mientras la portada está a la vista, y sólida al salir de ella: fondo `background` al 90 % con desenfoque de 12 px y un filete inferior en `--hairline-soft-alpha`; transición de 0.6 s con `--expo-out`. En las otras páginas, siempre sólida.
- **Enlaces:** subrayado que crece desde el centro en 0.5 s; página activa en `ornament` sobre la portada y en `accent` sobre fondo sólido, con un filete fijo de 18 px centrado debajo.
- **Botones de ícono** (apariencia y menú): área de 44 × 44 px.
- **Pie:** nivel superior con el logotipo (Playfair itálica, 2rem) a la izquierda y los enlaces Galería, Taller, Clases y Contacto a la derecha (`.label`); filete en `--hairline-faint-alpha`; nivel inferior con el copyright a la izquierda (13 px, `main` al 80 %) y las redes a la derecha. En móvil, ambos niveles se apilan alineados a la izquierda.
- Un módulo `public/static/js/modules/nav/navScroll.js` con `initNavScroll()` auto-protegido (no hace nada sin `.hero`), que alterna la clase `is-solid` con un `IntersectionObserver` sobre la portada.

## Tareas

1. Crea `navScroll.js` y regístralo en `bootstrap()`.
2. Agrega a `styles.css` los estados de la barra (`.nav-bar` y `.nav-bar.is-solid`) y el indicador de página activa.
3. Aplica la barra nueva en las cinco páginas, conservando el menú móvil, su `aria-expanded` y su cierre con `Escape`.
4. Aplica el pie nuevo en las cuatro páginas que lo tienen, sin cambiar sus textos ni sus enlaces.
5. Comprueba que el snippet anti-parpadeo y el cambio de tema siguen funcionando con la barra transparente.
6. Ejecuta `pnpm run build` y toma capturas de la barra sobre la portada y al bajar, y del pie, a 390 y 1440 px, en claro y en oscuro.
7. Registra la propuesta para `DESIGN.md` (secciones 4 y 5), escribe la bitácora y actualiza el registro.

## Criterios de aceptación

- [ ] En `public/index.html`, la barra es transparente con la portada a la vista y sólida después de ella (capturas en ambos estados).
- [ ] En galería, taller, clases y contacto, la barra es sólida desde el inicio.
- [ ] Los botones de apariencia y menú miden 44 × 44 px como mínimo (medido en el navegador).
- [ ] El menú móvil se abre, se cierra con `Escape` y mantiene `aria-expanded` correcto.
- [ ] Sin JavaScript, la barra del inicio se ve legible (sólida) sobre la portada.

## Fuera de alcance

- Cambiar los enlaces del pie que apuntan a `#` (Épica 03).

## Datos requeridos

### Del cliente

- Ninguno.

### Del desarrollador

- Si la iteración agrega un ícono de Material Symbols, su nombre se suma a `icon_names` del `<link>` de las cinco páginas, en orden alfabético (regla de la 01-06; propuesta P-004 para `DESIGN.md`). Sin eso, el ícono se ve como texto.
