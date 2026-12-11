# Épica 04 · Refinamiento visual

- **Estado:** Pendiente
- **Objetivo:** que las cinco páginas se vean notoriamente más elegantes y profesionales, manteniendo su estructura, la paleta v2 y la tipografía, y corrigiendo las fallas de interacción de la Auditoría 02.

## Alcance

1. Bases del sistema: escala tipográfica, rótulos de 11 px como mínimo, enlaces con filete, botón de contorno, revelado de fotos, tratamiento de color de las fotos y superficies del navegador.
2. Navegación y pie de las cinco páginas.
3. Página de inicio completa: portada, obras de autor, taller, clases y contacto.
4. Galería, taller, clases y contacto con el mismo sistema.
5. Propuestas de actualización de `DESIGN.md` con los componentes y reglas nuevas.

## Fuera de alcance

- Cambiar la estructura de páginas o de secciones, la paleta, las familias tipográficas o los textos de la clienta (salvo los cuatro textos nuevos aprobados).
- Reemplazar imágenes de maqueta por fotografías propias (Épica 03) y datos de contacto pendientes (AUD-01-001, AUD-01-002).
- Metadatos e `<h1>` de contacto (iteración 01-03), dimensiones de imágenes (01-04).

## Iteraciones

| Iteración | Nombre |
| :-------- | :----- |
| 04-01 | Bases del refinamiento visual |
| 04-02 | Navegación y pie |
| 04-03 | Portada del inicio |
| 04-04 | Inicio · obras de autor y contacto |
| 04-05 | Inicio · taller y clases |
| 04-06 | Páginas de galería y taller |
| 04-07 | Páginas de clases y contacto |
| 04-08 | Verificación integral y cierre visual |

## Decisiones de la épica

- RDA-009: reglas del refinamiento visual (2026-12-08).
- Referencia visual: la vista previa de la página de inicio aprobada por el desarrollador el 2026-12-08 (artefacto «Natalia Martínez · Inicio propuesto», `https://claude.ai/artifact/5pWFunCmuCxTFnmMgtw7dj`). El agente no la abre: los valores que necesita están escritos en cada iteración. Las imágenes de la vista previa son ilustraciones; en el sitio se mantienen las fotografías.
- Textos nuevos aprobados el 2026-12-08: «Ver la colección», «Clases de orfebrería», «Reparaciones» y «Consultar».
- Se quitan los rótulos sobre los títulos en las cinco páginas (aprobado el 2026-12-08).
- La 04-01 depende de la 06-01: la familia de los rótulos, la navegación y los botones deja de ser Cinzel. «Familias tipográficas» del fuera de alcance se lee como «las que deje la 06-01», y las líneas de 04-01, 04-03 y 04-05 que citan Cinzel las actualiza la 06-01 (2026-12-11).

## Reglas comunes de la épica

- Ningún texto de la clienta cambia, salvo la posición de los rótulos retirados y los cuatro textos nuevos.
- Toda clase o componente nuevo va en `public/static/css/input/styles.css` o en `tailwind.config.js` y consume roles semánticos; nada de CSS ni JavaScript en línea.
- Cada iteración verifica las páginas que toca a 390, 768 y 1440 px, en claro y en oscuro, con capturas antes y después en la bitácora, y con `prefers-reduced-motion: reduce` activo.
- Cada iteración registra en `propuestas-documentos-protegidos.md` lo que `DESIGN.md` debe decir de lo que implementó, con los valores reales; no se edita `DESIGN.md`.
- Los contrastes de todo texto nuevo se miden y se anotan en la bitácora.

## Criterio de término

- Las ocho iteraciones están `Terminada`.
- AUD-02-001 a AUD-02-008 figuran como `Resuelto en 04-NN` en `auditoria-tecnica.md`.
- `grep` no encuentra `text-[9px]`, `text-[10px]`, `mix-blend-luminosity` ni `shadow-sm` en los cinco HTML, ni `<button>` sin comportamiento.
- El CLS y el peso por página no empeoran respecto de `linea-base-produccion.md`, salvo lo que el desarrollador acepte con su constancia.
- Las propuestas para `DESIGN.md` están registradas y el desarrollador las aplicó o descartó.

## Cierre

Al cerrar la épica se escribe `bitacoras/bitacora-04-cierre.md`, con la revisión al cierre. Aquí solo se enlaza.

- **Bitácora de cierre:** —
