# Iteración 04-07 · Páginas de clases y contacto

- **Épica:** 04 · Refinamiento visual
- **Estado:** Pendiente
- **Rama sugerida:** iteracion/04-07-clases-y-contacto
- **Depende de:** 04-01, 01-03
- **Especificación:** —
- **Reglas de negocio:** —
- **RDA relacionadas:** RDA-009
- **Hallazgos que cierra:** AUD-02-005, AUD-02-006

## Objetivo

Llevar el sistema refinado a `public/clases.html` y `public/contacto.html`: sin rótulos sobre los títulos, el nivel de cada programa como dato bajo su título y rótulos de 11 px.

## Punto de partida

- `public/clases.html`: rótulo «Transmisión del Oficio» sobre el `h1` «Programas de Estudio»; tres bloques con «Nivel 01/02/03» sobre su `h2`, 17 rótulos de 10 px (duración, materiales, requisitos…) y enlaces a contacto.
- `public/contacto.html`: rótulo «Piezas a medida, Reparaciones & Asesorías» al inicio, el `<h1>` que agrega la iteración 01-03, el correo grande y tres datos con rótulos de 9 px.

## Alcance y entregables

- **Clases:** sin el rótulo sobre el `h1`. En cada bloque, el `h2` primero y debajo «Nivel 01», «Nivel 02» o «Nivel 03» en `.label` `accent` precedido de un filete de `ornament` de 32 px (el nivel es un dato de secuencia, no un rótulo). Rótulos técnicos en `.label`; bloques con el fondo y los filetes de la banda de clases del inicio; fotos con `.photo .unveil`; enlaces a contacto con `.link-line` o `.btn-outline`, como estén hoy.
- **Contacto:** el rótulo superior se retira; si el `h1` aprobado en 01-03 no lo incluye, «Piezas a medida, Reparaciones & Asesorías» pasa debajo del `h1` en `.label` entre filetes de `ornament` de 40 px, como el subtítulo del contacto del inicio. Rótulos de los tres datos en `.label`; el correo mantiene `.contact-email` con el subrayado de `accent`.
- Títulos de página (`h1`) a `clamp(3rem, 2rem + 4vw, 5.5rem)`.

## Tareas

1. En `public/clases.html`, retira el rótulo del `h1` y mueve los tres niveles debajo de su `h2`.
2. En `public/clases.html`, aplica `.label`, `.photo .unveil` y el fondo de banda a los bloques.
3. En `public/contacto.html`, retira el rótulo superior y ubica su texto según el `h1` de 01-03.
4. En `public/contacto.html`, aplica `.label` a los tres datos.
5. Ajusta el tamaño del `h1` de ambas páginas.
6. Ejecuta `pnpm run build` y toma capturas de ambas páginas a 390, 768 y 1440 px, en claro y en oscuro; comprueba que el hover-reveal de contacto sigue funcionando.
7. Registra la propuesta para `DESIGN.md`, escribe la bitácora y actualiza `auditoria-tecnica.md` y el registro.

## Criterios de aceptación

- [ ] `grep` no encuentra `text-[9px]` ni `text-[10px]` en `public/clases.html` ni en `public/contacto.html`.
- [ ] En `public/clases.html`, cada «Nivel 0N» está debajo de su `h2` (captura) y no hay rótulos sobre el `h1`.
- [ ] Los textos de ambas páginas son idénticos a los actuales, salvo la posición del rótulo de contacto.
- [ ] El hover-reveal de contacto aparece con el cursor y con el foco del teclado.

## Fuera de alcance

- Los datos de contacto pendientes (AUD-01-001, AUD-01-002).

## Datos requeridos

### Del cliente

- Ninguno.

### Del desarrollador

- Si la iteración agrega un ícono de Material Symbols, su nombre se suma a `icon_names` del `<link>` de las cinco páginas, en orden alfabético (regla de la 01-06; propuesta P-004 para `DESIGN.md`). Sin eso, el ícono se ve como texto.
