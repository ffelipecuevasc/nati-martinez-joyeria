# Bitácora 02-02 · Sitio publicable en la carpeta `public/` (correcciones de la revisión)

- **Fecha:** 2026-12-11
- **Agente:** Claude Code · Claude Sonnet 5.5
- **Rama:** iteracion/02-02-sitio-en-carpeta-public (sobre el commit `e0cad9f` del desarrollador)
- **Estado final:** En revisión

## Resumen

Se aplican las decisiones del desarrollador sobre la [bitácora 02-02](bitacora-02-02.md), que no se edita porque ya estaba entregada (`_planificacion/README.md` §5.4): se actualiza el comentario de `tailwind.config.js` (el CSS no cambia), se completa P-009 con el análisis del commit `32a16e0` y los seis cambios exactos a reaplicar en `DESIGN.md`, se deja escrito el uso de «Rollback» en el despliegue y se corrige un dato de esa bitácora sobre `sh.exe.stackdump`. `DESIGN.md` no se tocó.

## Archivos creados o modificados

| Archivo | Cambio |
| :------ | :----- |
| `tailwind.config.js` | Comentario de la línea 11: `static/css/input/styles.css` pasa a `public/static/css/input/styles.css`. Nada más |
| `_planificacion/00_producto/propuestas-documentos-protegidos.md` | P-009 reescrita; P-004 a P-007 marcadas «se reaplica con P-009»; P-008 sin el ítem de la línea 228 de `DESIGN.md`, que pasa a P-009 |
| `_planificacion/10_epicas/epica-02-migracion-a-workers/iteracion-02-02-sitio-en-carpeta-public.md` | Paso (d) y riesgo con el «Rollback» decidido; decisiones de la revisión |
| `_planificacion/00_producto/registro-pendientes.md` | Propuesta `*.stackdump`, decisión de `DESIGN.md` e historial |

## Verificación

- **Comentario de `tailwind.config.js`:** `git diff -U0` muestra una sola línea cambiada. `pnpm run build`: código 0 y SHA-256 del CSS `e681b79f89c286cb42d671d53481dd377e4e36dfb7c4e213fe8ed51f1fbc3cc6`, igual al de la bitácora 02-02. El cambio no altera el CSS.
- **`.gitignore` (variante de verificación):** `git grep` con `.dev.vars` lo bloquea el hook `proteger-secretos.sh`, que es el comportamiento esperado y no se sortea. Evidencia aceptada: la lectura de `.gitignore` con la herramienta de lectura (líneas 118 y 119: `.dev.vars` y `.wrangler/`) y el `git diff` del archivo.
- **Alcance aceptado de la verificación local:** 2 capturas (inicio en claro a 390 px y en oscuro a 1440 px) más consola y red en las 30 combinaciones, porque el HTML y el CSS son idénticos y todo fue renombre.
- **P-009, `32a16e0` frente a `32a16e0^`:** comparación línea a línea con `difflib`, sobre blobs leídos con `git show` (scripts de solo lectura en el directorio temporal). El texto del commit es 97 % igual al archivo de propuestas de `44506e9`; difiere en 8 líneas, las de estado de P-004 a P-007 (`Pendiente` pasa a `Aplicada 2026-12-10 (aplicada por el desarrollador)`).
- **P-009, textos a reaplicar:** los 5 «Texto actual» (uno de ellos de 8 líneas, párrafo y tabla) son literales en `32a16e0^` (líneas 142, 215, 228, 231 a 238 y 250); ninguno de los textos propuestos está presente. El cambio 4 es texto nuevo.

## Diferencias entre lo planificado y lo encontrado

- **`sh.exe.stackdump` sí se versionó una vez.** La [bitácora 02-02](bitacora-02-02.md) decía que apareció «a las 10:48» sin más. Medido el 2026-12-11 12:55:
  - `6027291` (2026-12-10 16:09, 01-02) lo agregó (30 líneas) y `74de567` (16:18) lo eliminó. Ambos están en `main` y en todas las ramas remotas desde la `01-02`.
  - No está hoy en el árbol de `HEAD`, `main` ni `origin/main`, y ningún patrón de `.gitignore` lo cubre. Está sin seguimiento (`??`).
  - El archivo actual se reescribió a las 12:52, durante esta sesión, con contenido distinto (`md5sum` distinto; otra dirección en el primer marco). Ni ese ni el commiteado traen rutas ni nombres de usuario (0 coincidencias).
  - La [bitácora 01-06](../../epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-06.md) ya registró su aparición en esa sesión «por una falla de `sh`». El origen sigue sin confirmar.
- **`DESIGN.md`:** el hallazgo era más preciso que «contiene las propuestas»: era una copia del archivo de propuestas con P-004 a P-007 ya marcadas como aplicadas. Al restaurar `32a16e0^` se perderían las cuatro.

## No se pudo verificar

- Si el `DESIGN.md` que el desarrollador editó antes del commit `32a16e0` tenía otros cambios además de P-004 a P-007: Git no conserva esa versión.
- Qué proceso genera `sh.exe.stackdump`.

## Decisiones tomadas

- Del desarrollador, 2026-12-11: actualizar solo la ruta del comentario de `tailwind.config.js`; P-008 la aplica él y hasta entonces no se edita `public/static/css/output/tailwind.css` a mano; el bloqueo del hook sobre `.dev.vars` es el comportamiento esperado; restaura él `DESIGN.md`, a partir de P-009; si falla el paso (d) usa «Rollback» antes de tocar el ajuste; se aceptan los cambios de ruta en la Épica 03 y el backlog.
- Del agente, sin aplicar: proponer `*.stackdump` para `.gitignore` (fila en «Propuestas fuera de alcance» del registro). Razón: el archivo ya entró una vez a un commit, reapareció en la 01-06 y reapareció hoy, y hoy nada lo ignora.

## Pendientes y riesgos

- **`DESIGN.md` sigue con el contenido equivocado** en `main` y en esta rama hasta que el desarrollador lo restaure con P-009. Ninguna iteración de la Épica 04 debería empezar antes.
- **`sh.exe.stackdump` sin seguimiento** en la raíz: no debe entrar al próximo commit. Si el desarrollador lo borra, puede reaparecer.
- **Despliegue:** sin cambios; el desarrollador fusiona y avisa para la verificación en producción (`bitacora-02-02-produccion.md`).

## Revisión

- **Resultado frente al objetivo:** las decisiones del desarrollador quedan aplicadas y documentadas; el objetivo de la iteración no cambia.
- **Qué aprendimos:** dos suposiciones del encargo no se sostuvieron al medirlas (`sh.exe.stackdump` nunca se había versionado; `DESIGN.md` solo necesitaba volver atrás), así que conviene comprobar con `git log --all` antes de afirmar que un archivo nunca entró al historial.
- **Qué cambia para lo que sigue:** nada en el orden de las iteraciones; la restauración de `DESIGN.md` va antes de la 04-01.

## Commit sugerido

`Épica 02 - Iteración 02-02: corrige el comentario de tailwind.config.js, completa P-009 con los cambios a reaplicar en DESIGN.md y registra el Rollback y la propuesta de *.stackdump`
