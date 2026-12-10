# Bitácora 01-05 · Limpieza de tokens sin uso

- **Fecha:** 2026-12-10
- **Agente:** Claude Code · Claude Opus 5.5
- **Rama:** iteracion/01-05-limpieza-de-tokens
- **Estado final:** En revisión

## Resumen

Retiré `fontFamily.script` y `fontFamily.nav` de `tailwind.config.js`. También reemplacé dos comentarios: el «PROPUESTA» de `brand.deep` y el encabezado «v2 — adoptados…», que ya no describía nada. El CSS compilado quedó **idéntico byte a byte** (mismo SHA-256), así que ninguna página cambia. La propuesta para `DESIGN.md` (§3 y §9) está registrada como P-007, y RDA-004 y RDA-006 tienen su línea de actualización.

## Archivos creados o modificados

| Archivo | Cambio |
| :------ | :----- |
| `tailwind.config.js` | Quita `script` y `nav` de `fontFamily`. El comentario de `brand.deep` pasa a ser «acento de texto e interacción en claro (rol accent)», con el texto de `DESIGN.md` §2.2, y el de la sección de fuentes pasa a ser «Pila por defecto del documento». Son 2 líneas nuevas y 4 retiradas. |
| `decisiones.md` | Línea «Actualización 2026-12-10» al final de RDA-004 y de RDA-006 |
| `propuestas-documentos-protegidos.md` | P-007 (`DESIGN.md` §3 y §9) |
| `auditoria-tecnica.md`, `registro-pendientes.md`, iteración 01-05 | AUD-01-009 cerrado, estado, backlog, propuesta fuera de alcance e historial |

`static/css/output/tailwind.css` no cambió: `git status` no lo lista.

## Verificación

- **Usos antes de editar:** busqué con `Grep` en `*.html`, `static/` (JS, CSS de entrada y SVG), `tailwind.config.js`, `DESIGN.md`, `decisiones.md` y las iteraciones 04-01 a 04-08 los términos `font-script`, `font-nav`, `Pinyon`, `Great Vibes`, `Jost` y `Tenor Sans`. Solo aparecían en la configuración, en `DESIGN.md` §3 (descritos como «no se usan») y en RDA-004 y RDA-006. La Épica 04 no los usa.
- **Usos después de editar:** `git grep -n -E "font-script|font-nav|PROPUESTA" -- "*.html" static tailwind.config.js` no encuentra nada (salida vacía, código de salida 1).
- **SHA-256 de `static/css/output/tailwind.css`:**
  - Versionado en `main`: `E681B79F89C286CB42D671D53481DD377E4E36DFB7C4E213FE8ED51F1FBC3CC6`
  - `pnpm run build` antes de editar: `E681B79F89C286CB42D671D53481DD377E4E36DFB7C4E213FE8ED51F1FBC3CC6`
  - `pnpm run build` después de editar: `E681B79F89C286CB42D671D53481DD377E4E36DFB7C4E213FE8ED51F1FBC3CC6`, **idéntico**.
- **Copia de referencia:** la guardé en el scratchpad (`css-antes.css`, fuera del repositorio) con `git show main:static/css/output/tailwind.css`, y tiene el mismo hash. Los permisos bloquearon `Copy-Item` y `cp` sobre el CSS del repositorio.
- **`pnpm run build`:** «Done» sin errores ni la advertencia `No utility classes were detected`. Hay exactamente 1 aparición de `.flex{`, `.bg-background{`, `.font-primary{`, `.font-secondary{` y `.font-body{`, y 0 de `.font-script` y `.font-nav`. Tailwind 3 solo genera las utilidades que encuentra en `content`, por eso los tokens retirados nunca producían CSS.
- **Revisión visual:** con `python -m http.server 8000 --bind 127.0.0.1` y Playwright (sin `filename`), tomé capturas de control de index (390 px, claro) y clases (1440 px, oscuro), y cargué galería, taller y contacto. La consola tiene **0 mensajes**. Servidor y navegador quedaron cerrados.
- **Por qué no hay un par completo de capturas antes y después:** el HTML no cambió y el CSS tiene el mismo SHA-256, así que el navegador recibe exactamente los mismos bytes en las cinco páginas, en claro y en oscuro, a 390 y a 1440 px. El hash idéntico es una prueba más fuerte que comparar píxeles.

## Criterios de aceptación

- [x] `grep` no encuentra `font-script` ni `font-nav` en `*.html`, `static/` ni `tailwind.config.js`.
- [x] `git diff --stat static/css/output/tailwind.css` no muestra cambios después de `pnpm run build` (SHA-256 idéntico).
- [x] `pnpm run build` sin errores ni la advertencia.
- [x] Propuesta para `DESIGN.md` registrada (P-007).

## Decisiones tomadas

- No se retiran `brand.light` (favicon y texto marfil del nav en la 04-02), `sans` (pila por defecto del documento) ni el resto de la paleta cruda.
- A pedido del desarrollador, la revisión de los tokens que quizás no se usan (`surface.light-secondary`, `metallic.*`, etc.) queda en «Propuestas fuera de alcance», asignada a la 04-01.

## Revisión

- **Resultado frente al objetivo:** cumplido, con un CSS idéntico al anterior.
- **Qué aprendimos:** en Tailwind 3, un token sin uso no genera CSS. Retirarlo es limpieza de configuración y no afecta el peso. El hash del CSS basta como prueba de que nada cambió.
- **Qué cambia para lo que sigue:** la 04-01 revisa el resto de la paleta cruda sin uso.

## Commit sugerido

`Épica 01 - Iteración 01-05: retira font-script y font-nav de tailwind.config.js con CSS idéntico (mismo SHA-256), actualiza RDA-004 y RDA-006 y registra P-007`
