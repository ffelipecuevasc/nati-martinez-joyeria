# Iteración 04-01 · Bases del refinamiento visual

- **Épica:** 04 · Refinamiento visual
- **Estado:** Pendiente
- **Rama sugerida:** iteracion/04-01-bases-visuales
- **Depende de:** 01-04, 01-05, 01-06, 06-01 (tipografía de rótulos)
- **Especificación:** —
- **Reglas de negocio:** —
- **RDA relacionadas:** RDA-009, RDA-005, RDA-006
- **Hallazgos que cierra:** AUD-02-007

## Objetivo

Dejar en `tailwind.config.js` y `public/static/css/input/styles.css` las piezas comunes del refinamiento (escala tipográfica, rótulo de 11 px, enlace con filete, botón de contorno, revelado de fotos, tratamiento de color y superficies del navegador), y quitar de las fotos los filtros que las apagan y las sombras.

## Punto de partida

- 15 imágenes con `mix-blend-luminosity`, `grayscale` y `sepia`, y 3 con `shadow-sm` en `public/index.html` (AUD-02-007).
- Los títulos de sección usan `text-5xl md:text-6xl`; los rótulos usan valores sueltos de 9 a 12 px y `tracking-[0.2em]`, `[0.3em]`.

## Alcance y entregables

- Tokens en `tailwind.config.js` (`theme.extend.fontSize`): `section` = `clamp(2.5rem, 1.6rem + 3.2vw, 4.25rem)` con interlínea 1.02 y tracking −0.01em; `label` = 11px con interlínea 1.4.
- Componentes en `styles.css`:
  - `.label`: Cinzel 400, 11 px, `letter-spacing: .25em`, mayúsculas.
  - `.link-line`: enlace de texto con filete inferior en `--hairline-alpha` y un segundo filete de `accent` que se dibuja de izquierda a derecha en 0.7 s con `--expo-out` al pasar el mouse o con foco; el ícono `east` se desplaza 6 px. Área táctil de 44 px de alto como mínimo.
  - `.btn-outline` revisado: alto mínimo de 52 px y 40 px de relleno lateral, manteniendo el barrido ascendente de `accent`.
  - `.unveil`: la foto dentro del contenedor aparece con `clip-path` de `inset(0 0 100% 0)` a `inset(0)` en 1.4 s, solo cuando hay JavaScript (`html.js`) y sin movimiento reducido. Lo activa el módulo de revelado existente, observando el contenedor (no la imagen recortada).
  - `.photo`: tratamiento único de las fotos, `filter: saturate(.9) sepia(.06)` en claro y además `brightness(.92)` en oscuro; zoom de 1.04 en 1.6 s al pasar el mouse sobre su enlace.
  - Superficies del navegador: `::selection` con fondo `accent` y texto `background`; `caret-color: accent`; `scrollbar-color` con `ornament` al 60 %; `:focus-visible` con 1 px de `accent` y `outline-offset: 6px`.

## Tareas

1. Agrega los tokens `section` y `label` a `tailwind.config.js` (requiere consulta).
2. Agrega `.label`, `.link-line`, `.unveil`, `.photo` y las superficies del navegador a `styles.css`, y ajusta `.btn-outline`.
3. Ajusta `revealOnScroll.js` (o agrega un módulo `unveil` con su `init*()` auto-protegido) para observar los contenedores `.unveil`.
4. En los cinco HTML, reemplaza `mix-blend-luminosity`, `grayscale-[…]`, `sepia-[…]`, `dark:opacity-85` y `dark:mix-blend-normal` de las imágenes por `.photo`, y quita `shadow-sm`.
5. Ejecuta `pnpm run build` y comprueba que el CSS contiene `.link-line`, `.unveil`, `.photo` y las utilidades `text-section` y `text-label`.
6. Toma capturas de las cinco páginas antes y después, a 390 y 1440 px, en claro y en oscuro.
7. Registra en `propuestas-documentos-protegidos.md` la propuesta para `DESIGN.md` (secciones 3, 5, 7, 8 y 9) con los valores implementados.
8. Escribe la bitácora, actualiza `auditoria-tecnica.md` y el registro.

## Criterios de aceptación

- [ ] `grep` no encuentra `mix-blend-luminosity` ni `shadow-sm` en los cinco HTML.
- [ ] El CSS compilado contiene `.link-line`, `.unveil`, `.photo`, `.text-section` y `.text-label`.
- [ ] Con `prefers-reduced-motion: reduce` y sin JavaScript, todas las fotos se ven completas (captura).
- [ ] La selección de texto y el foco con teclado usan `accent` en claro y en oscuro (captura).
- [ ] `pnpm run build` termina sin errores ni la advertencia `No utility classes were detected`.

## Fuera de alcance

- Aplicar los componentes nuevos a las secciones (iteraciones 04-02 a 04-07).

## Datos requeridos

### Del cliente

- Ninguno.

### Del desarrollador

- Si la iteración agrega un ícono de Material Symbols, su nombre se suma a `icon_names` del `<link>` de las cinco páginas, en orden alfabético (regla de la 01-06; propuesta P-004 para `DESIGN.md`). Sin eso, el ícono se ve como texto.
