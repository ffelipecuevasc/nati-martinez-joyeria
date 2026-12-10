# Iteración 04-03 · Portada del inicio

- **Épica:** 04 · Refinamiento visual
- **Estado:** Pendiente
- **Rama sugerida:** iteracion/04-03-portada-inicio
- **Depende de:** 04-02
- **Especificación:** —
- **Reglas de negocio:** —
- **RDA relacionadas:** RDA-009
- **Hallazgos que cierra:** AUD-02-008

## Objetivo

Refinar el tríptico de la portada: rótulo de oficio en cada panel, nombre más presente con una línea que se traza, dos accesos y costuras que no cruzan el nombre.

## Punto de partida

- `header.hero` de `h-screen` con tres paneles, velo cálido, `h1` con viñetas, `.hero-rule`, «Jewelry Studio» y «Silvestre & Sustentable», sin acciones (AUD-02-008).

## Alcance y entregables

- Alto `100svh`, mínimo 640 px y máximo 1100 px.
- Cada panel lleva su rótulo en `.label` con un filete de 28 px encima, centrado a `clamp(28px, 6vh, 56px)` del borde inferior: «Creación», «Reparación» y «Clases» (los tres oficios que `DESIGN.md` ya asigna a los paneles). En móvil (paneles apilados), el rótulo va a la izquierda con un filete de 18 px y se oculta el del panel central.
- Costuras entre paneles con un degradado que se desvanece entre el 36 % y el 64 % del alto, para no cruzar el nombre.
- Velo: radial al centro (`rgb(28 24 20 / .72)` a `.25`) más un degradado vertical arriba y abajo, para que la barra transparente y los rótulos se lean.
- `h1` con `clamp(2rem, (100vw − 3rem) / 8.6, 6rem)`, como hoy; la `.hero-rule` se traza de 0 a 240 px en 1.6 s (`scaleX`), 0.7 s después de la carga.
- «Jewelry Studio» en Cinzel de 13 a 16 px con `letter-spacing: .34em`; «Silvestre & Sustentable» en `.label` al 78 %.
- Acciones con `.link-line` en marfil y filete `ornament`: «Ver la colección» → `galeria.html` y «Clases de orfebrería» → `clases.html`, con el ícono `east`. En móvil, una sobre otra.
- Indicador de scroll: un filete vertical de `ornament` de `clamp(40px, 7vh, 72px)` centrado en el borde inferior, sin animación.
- Las fotos se asientan de `scale(1.06)` a `scale(1)` en 2.4 s, escalonadas 0.15 s, como única animación de los paneles.

## Contenido aprobado (copiar tal cual)

- «Ver la colección»
- «Clases de orfebrería»

## Decisiones del desarrollador

- Textos nuevos y retiro de rótulos aprobados el 2026-12-08 (RDA-009).

## Tareas

1. Ajusta el alto, el velo y las costuras de `.hero` en `styles.css`.
2. Agrega los rótulos de los paneles y sus estilos de escritorio y móvil.
3. Ajusta la entrada del `h1`, la `.hero-rule` que se traza y los tamaños de las dos líneas inferiores.
4. Agrega las dos acciones y el indicador de scroll.
5. Agrega el asentamiento de las fotos y comprueba que todo se desactiva con movimiento reducido.
6. Ejecuta `pnpm run build` y toma capturas de la portada a 390, 768 y 1440 px, en claro y en oscuro; mide el contraste de los rótulos sobre el velo.
7. Registra la propuesta para `DESIGN.md` (secciones 3.1, 5 y 8), escribe la bitácora y actualiza `auditoria-tecnica.md` y el registro.

## Criterios de aceptación

- [ ] «• Natalia Martínez •» sigue en una línea desde 360 px (captura a 360 y 390 px).
- [ ] Las dos acciones llevan a `galeria.html` y `clases.html` y tienen 44 px de alto como mínimo.
- [ ] Los rótulos de los paneles y las acciones tienen contraste ≥ 4,5:1 sobre el velo (medido y anotado).
- [ ] Ninguna costura se ve detrás del nombre a 1440 px (captura).
- [ ] Con movimiento reducido, el nombre, la línea y las acciones aparecen sin animación.

## Fuera de alcance

- Reemplazar las fotos de los paneles (Épica 03).

## Datos requeridos

### Del cliente

- Ninguno.

### Del desarrollador

- Si la iteración agrega un ícono de Material Symbols, su nombre se suma a `icon_names` del `<link>` de las cinco páginas, en orden alfabético (regla de la 01-06; propuesta P-004 para `DESIGN.md`). Sin eso, el ícono se ve como texto.
