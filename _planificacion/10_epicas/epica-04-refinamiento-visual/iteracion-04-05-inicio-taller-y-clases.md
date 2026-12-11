# Iteración 04-05 · Inicio · taller y clases

- **Épica:** 04 · Refinamiento visual
- **Estado:** Pendiente
- **Rama sugerida:** iteracion/04-05-inicio-taller-y-clases
- **Depende de:** 04-01
- **Especificación:** —
- **Reglas de negocio:** —
- **RDA relacionadas:** RDA-009
- **Hallazgos que cierra:** AUD-02-004

## Objetivo

Dar a las secciones de taller y clases del inicio una jerarquía clara y una composición editorial, con enlaces reales en lugar de botones sin acción.

## Punto de partida

- `#taller`: rótulo «El Taller», `h3` «Raíces & Materia», cuatro párrafos (el último, «También realizo reparaciones de joyas.») y un `<button>` «Conocer Más» sin acción.
- `#clases`: `h2` «Aprende el Oficio» centrado, tres columnas con `h4` en Cinzel y `<button>` «Ver Detalles» sin acción (AUD-02-002, AUD-02-004).

## Alcance y entregables

- **Taller:** imagen en 5 columnas a la izquierda, en 4:5, con el marco `.frame-craft` de esquinas `ornament` de 56 px desplazadas 14 px hacia afuera, que crecen a 96 px al pasar el mouse. Bajo la imagen, la cita «La huella del martillo es la firma del artesano.» en un `blockquote` en Playfair itálica (`clamp(1.3rem, 1rem + .9vw, 1.7rem)`) con un filete vertical de `ornament` a la izquierda. Texto en 6 columnas a la derecha: `h2` «Raíces & Materia» (`text-section`); el primer párrafo como entrada, a `clamp(17px, 1rem + .35vw, 20px)` en `title`; los otros dos a 15–17 px y 58 caracteres de ancho como máximo.
- **Fila de reparaciones** entre filetes suaves: «Reparaciones» en `.label` `accent`, la frase «También realizo reparaciones de joyas.» y «Consultar» con `.link-line` → `contacto.html`. En móvil, apilada.
- «Conocer Más» como enlace `.btn-outline` → `taller.html`.
- **Clases:** banda a todo el ancho con fondo `secondary` al 6 % y filetes `--hairline-faint-alpha` arriba y abajo. Cabecera con `h2` «Aprende el Oficio» a la izquierda y el párrafo introductorio a la derecha (40 caracteres de ancho), alineados por la base. Tres columnas separadas por filetes verticales suaves, bajo un filete superior; cada columna con un filete de `ornament` que ocupa el 12 % y crece al 100 % al pasar el mouse. Nombre del nivel como `h3` en Playfair itálica `clamp(1.7rem, 1.3rem + 1vw, 2.2rem)`; ítems de 15 px separados por filetes tenues, con un rombo de `ornament` de 5 px; «Ver Detalles» con `.link-line` → `clases.html`. Bajo 900 px, columnas apiladas con filetes horizontales.

## Contenido aprobado (copiar tal cual)

- «Reparaciones»
- «Consultar»

## Decisiones del desarrollador

- Textos nuevos aprobados el 2026-12-08 (RDA-009). La cita usa una frase que ya está en el segundo párrafo.

## Tareas

1. Reescribe `#taller` con el `h2`, la imagen enmarcada, la cita, el párrafo de entrada y la fila de reparaciones.
2. Convierte «Conocer Más» en enlace a `taller.html`.
3. Reescribe `#clases` como banda, con la cabecera en dos columnas y los tres niveles como `article` con `h3`.
4. Convierte los tres «Ver Detalles» en enlaces a `clases.html`.
5. Agrega a `styles.css` lo que falte (cita, fila de reparaciones, columnas de niveles y su filete superior).
6. Ejecuta `pnpm run build` y toma capturas de ambas secciones a 390, 768 y 1440 px, en claro y en oscuro.
7. Registra la propuesta para `DESIGN.md` (sección 5), escribe la bitácora y actualiza `auditoria-tecnica.md` y el registro.

## Criterios de aceptación

- [ ] `public/index.html` no tiene `<button>` salvo los de apariencia y menú.
- [ ] La jerarquía de encabezados del inicio es `h1` → `h2` por sección → `h3` dentro de ella, sin saltos (lista de encabezados anotada en la bitácora).
- [ ] «Conocer Más», «Consultar» y los tres «Ver Detalles» llevan a `taller.html`, `contacto.html` y `clases.html`.
- [ ] Los cuatro párrafos originales del taller siguen con el mismo texto.

## Fuera de alcance

- Las páginas `taller.html` y `clases.html` (iteraciones 04-06 y 04-07).

## Datos requeridos

### Del cliente

- Ninguno.

### Del desarrollador

- Si la iteración agrega un ícono de Material Symbols, su nombre se suma a `icon_names` del `<link>` de las cinco páginas, en orden alfabético (regla de la 01-06; propuesta P-004 para `DESIGN.md`). Sin eso, el ícono se ve como texto.
