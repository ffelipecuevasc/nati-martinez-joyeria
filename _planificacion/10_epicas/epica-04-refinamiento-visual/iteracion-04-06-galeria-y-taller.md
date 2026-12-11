# Iteración 04-06 · Páginas de galería y taller

- **Épica:** 04 · Refinamiento visual
- **Estado:** Pendiente
- **Rama sugerida:** iteracion/04-06-galeria-y-taller
- **Depende de:** 04-01
- **Especificación:** —
- **Reglas de negocio:** —
- **RDA relacionadas:** RDA-009
- **Hallazgos que cierra:** AUD-02-002, AUD-02-004

## Objetivo

Llevar el sistema refinado a `public/galeria.html` y `public/taller.html`: sin rótulos ni numeración sobre los títulos, rótulos de 11 px, enlaces reales y citas semánticas.

## Punto de partida

- `public/galeria.html`: rótulo «Archivo 2024» sobre el `h1` «Exhibición de Autor»; cuatro obras con su `h2`, material de 10 px y un `<button>` «Consultar Pieza» sin acción; barra de progreso con rótulos de 9 px; cierre «¿Deseas una pieza personalizada?» como `h3`.
- `public/taller.html`: rótulo «Manifiesto» sobre el `h1` «El Taller»; tres filas con rótulos numerados («01. La Filosofía», «02. La Materia Prima», «03. Transmitir el Fuego») sobre sus `h2`; la cita del martillo como `h3`.

## Alcance y entregables

- Sin rótulos sobre los `h1` ni sobre los `h2`, y sin numeración. El dato «Archivo 2024» se retira junto con su rótulo.
- **Galería:** «Consultar Pieza» como enlace `.link-line` → `contacto.html`; materiales y rótulos de la barra de progreso en `.label`; el cierre como `h2` con «Agendar Cita» en `.btn-outline`; fotos con `.photo .unveil`; leyendas con el mismo tratamiento que las obras del inicio.
- **Taller:** títulos de fila en `text-section`; la cita como `blockquote` con el estilo de la cita del inicio, a mayor tamaño (`clamp(1.8rem, 1.2rem + 2vw, 3rem)`); fotos con `.photo .unveil` y `.frame-craft` donde ya hay marco.
- Títulos de página (`h1`) a `clamp(3rem, 2rem + 4vw, 5.5rem)` en Playfair itálica.

## Tareas

1. En `public/galeria.html`, retira el rótulo y convierte los cuatro «Consultar Pieza» en enlaces a `contacto.html`.
2. En `public/galeria.html`, aplica `.label`, `.photo .unveil` y el cierre como `h2` con su botón.
3. En `public/taller.html`, retira «Manifiesto» y los tres rótulos numerados.
4. En `public/taller.html`, convierte la cita en `blockquote` y aplica `text-section`, `.photo .unveil` y el marco.
5. Ajusta el tamaño del `h1` de ambas páginas.
6. Ejecuta `pnpm run build` y toma capturas de ambas páginas a 390, 768 y 1440 px, en claro y en oscuro; comprueba que la barra de progreso de la galería sigue funcionando.
7. Registra la propuesta para `DESIGN.md`, escribe la bitácora y actualiza `auditoria-tecnica.md` y el registro.

## Criterios de aceptación

- [ ] `public/galeria.html` no tiene `<button>` salvo los de apariencia y menú, y sus cuatro «Consultar Pieza» llevan a `contacto.html`.
- [ ] `grep` no encuentra `text-[9px]` ni `text-[10px]` en `public/galeria.html` ni en `public/taller.html`.
- [ ] No quedan rótulos sobre los títulos ni la numeración «01.», «02.», «03.» (captura).
- [ ] La cita del taller es un `blockquote` y la jerarquía de encabezados de ambas páginas no tiene saltos.
- [ ] La barra de progreso de la galería avanza de 0 % a 100 % al recorrer la página.

## Fuera de alcance

- Cambiar textos, nombres de obras o fotos.

## Datos requeridos

### Del cliente

- Ninguno.

### Del desarrollador

- Si la iteración agrega un ícono de Material Symbols, su nombre se suma a `icon_names` del `<link>` de las cinco páginas, en orden alfabético (regla de la 01-06; propuesta P-004 para `DESIGN.md`). Sin eso, el ícono se ve como texto.
