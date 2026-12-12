# Iteración 02-06 · Rendimiento en Workers contra la línea base

- **Épica:** 02 · Migración a Cloudflare Workers y Web Analytics
- **Estado:** Terminada
- **Rama sugerida:** iteracion/02-06-rendimiento-contra-linea-base
- **Depende de:** 02-05
- **Especificación:** —
- **Reglas de negocio:** —
- **RDA relacionadas:** RDA-012, RDA-013
- **Hallazgos que cierra:** —

## Objetivo

Medir el sitio servido desde Workers con los mismos métodos de la línea base §1.7 y comprobar que el peso, las peticiones y las métricas de Lighthouse móvil no empeoraron con la migración.

## Punto de partida

- Cifra vigente: `linea-base-produccion.md` §1.7 (2026-12-10, después de la 01-06). La §1.2 queda como referencia histórica; no se compara contra ella.
- §1.7, Lighthouse 12.8.2 (mediana [mín.–máx.]), en el orden inicio, galería, taller, clases, contacto:
  - Puntaje: 80 [80–82], 90 [87–96], 86 [86–89], 90 [88–91], 91 [88–97].
  - LCP: 4,0 s [3,8–4,1], 3,3 s [2,1–3,4], 3,4 s [3,3–3,5], 3,4 s [3,3–3,4], 3,1 s [2,2–3,2].
  - Peso total: 621 173, 621 980, 274 735, 275 061, 200 632 B. Peticiones: 30, 25, 24, 24, 23.
- §1.7, `woff2`: 143 752 B en el inicio y 105 348 B en las otras cuatro.
- Comando de Lighthouse de la 01-06: `pnpm dlx lighthouse@12.8.2 <url> --form-factor=mobile --only-categories=performance --output=json --chrome-flags="--headless=new" --quiet`.
- El *beacon* de Web Analytics sigue presente tras la 02-05, así que la medición es comparable con §1.7, que lo incluye: §1.7 midió el *beacon* inyectado por Pages (uno por página); desde la 02-04 el del repositorio es el manual (uno por página tras el DNS; hasta entonces, dos).
- `tailwind.css` publicado desde la 02-04: SHA-256 `415e474d…d6e0`, 31 910 B (+24 B por `.static`, aceptada por el desarrollador); la `e681b79f…3cc6` (31 886 B) de las bitácoras anteriores ya no rige.

## Alcance y entregables

- Sección 1.8 de `linea-base-produccion.md` con la medición en Workers, sin borrar las anteriores.
- Tabla de comparación en `bitacora-02-06.md` con la regla «no concluyente».

## Plan técnico

- **Lighthouse:** 3 tandas en el orden inicio → contacto, con el comando de la 01-06, en el equipo del desarrollador y sin otras cargas pesadas. Cifra: mediana de 3 por página; rango mín.–máx. entre corchetes. JSON en el scratchpad, fuera del repositorio. Se registra la advertencia de CPU por corrida.
- **Regla de comparación** (la misma de `bitacora-01-06-produccion.md`): si los rangos [mín.–máx.] de §1.7 y de la medición nueva se tocan o se solapan, el resultado es **no concluyente**. Solo «empeoró» si el rango nuevo queda entero por encima (tiempos, peso, peticiones) o por debajo (puntaje) del de §1.7.
- **Peso y peticiones:** los de Lighthouse (`total-byte-weight` y `network-requests`), comparables con §1.7. `woff2` con Playwright (390 × 844, navegador cerrado entre páginas) y bytes con `curl`, como en §1.7.
- Sin cambios en el sitio: si algo empeora, se registra y se propone, no se corrige aquí.

## Tareas

1. Confirma con `curl` que el canónico responde desde el Worker (criterios de la 02-05 vigentes) y anota el commit desplegado.
2. Pide aprobación para `pnpm dlx lighthouse@12.8.2` y ejecuta las 15 corridas (3 por página); comprueba `exit=0` y `lighthouseVersion` 12.8.2 en cada JSON.
3. Calcula mediana y rango por página de puntaje, FCP, LCP, CLS, TBT, Speed Index, peso total y peticiones. **No uses los datos de campo de Web Analytics (RUM) como línea base ni como comparación:** el panel (declarado el 2026-12-12) mezcla el servicio por Pages y por Workers y tiene muy pocas muestras (5 vistas; carga P75 3 791 ms, FCP P75 2 908 ms, LCP P75 2 064 ms con solo 2 muestras, INP sin datos). La referencia sigue siendo la medición de laboratorio de `linea-base-produccion.md` §1.7.
4. Mide el `woff2` por página con Playwright y `curl`.
5. Agrega la sección 1.8 a la línea base y escribe la comparación en la bitácora con la regla de arriba.
6. Si es la última iteración pendiente de la épica, sigue con el cierre (AGENTS.md §11.10); si no, actualiza el registro.
7. (Heredada de la 02-05, decisión del 2026-12-12) Propón, **con consulta previa** (`public/_headers` es archivo de configuración), una regla `Cache-Control` para `/static/*` que restituya 4 h (`max-age=14400`), que la 02-05 midió en `max-age=0, must-revalidate`. Decide con mediciones antes y después (cabeceras con `curl -sI` y Lighthouse en visita repetida); no apliques la regla sin el OK del desarrollador. Antes de elegir la regla de `_headers`, consulta en la documentación oficial de Cloudflare qué controla **«Cache: Disabled»** de Settings → Runtime del Worker (el desarrollador lo vio en el panel el 2026-12-12 y no sabe qué es); anota la fuente y si afecta al `Cache-Control` o a la caché de borde.
8. (Heredada de la 02-05, cierre 3) Aplica, con consulta previa, el diff del comentario de `compatibility_date` de `wrangler.jsonc` propuesto en la [bitácora de cierre 2 de la 02-05](bitacoras/bitacora-02-05-cierre-2.md), para no provocar un despliegue extra en la 02-05. Cualquier cambio de ese archivo en `main` despliega por Workers Builds.

## Criterios de aceptación

- [x] *(cumplido)* 15 corridas de Lighthouse 12.8.2 con `exit=0` y el comando de la 01-06; mediana de 3 por página registrada en §1.8. Evidencia: 15 de 15 `exit=0` y `lighthouseVersion` 12.8.2, 0 advertencias de CPU ([bitácora 02-06](bitacoras/bitacora-02-06.md)).
- [x] *(cumplido)* Ninguna métrica de Lighthouse (puntaje, FCP, LCP, CLS, TBT, Speed Index) queda como «empeoró» frente a §1.7; las de rangos solapados quedan como «no concluyente», sin afirmar mejora ni empeoramiento. Evidencia: las 30 comparaciones quedan no concluyentes.
- [x] *(incumplido aceptado)* Peso total y peticiones (Lighthouse) por página iguales o menores que §1.7, o con rangos solapados. Evidencia: peticiones 29, 25, 24, 24 y 22 (cumplen); peso total mayor con rangos que no se tocan en galería (+905 B), taller (+988 B) y clases (+1 045 B), menor en inicio (−37 B) y contacto (−126 B). **Motivo de la aceptación (desarrollador, 2026-12-12):** el aumento es de 0,15 % a 0,38 % y su causa no es atribuible con los datos que hay (sin línea base por petición). Sin destino: no se corrige ni se programa. Análisis de cabeceras en la [bitácora de decisiones](bitacoras/bitacora-02-06-decisiones.md).
- [x] *(cumplido)* `woff2` por página igual al de §1.7 (143 752 B en el inicio y 105 348 B en las otras cuatro), medido con `curl`. Evidencia: 143 752 y 105 348 B exactos.

## Resultado de las tareas 6 a 8 (decisiones del desarrollador, 2026-12-12)

- **Tarea 6:** la Épica 02 sigue `En curso`; el cierre de `AGENTS.md` §11.10 se hace tras el merge de esta rama, en una rama aparte.
- **Tarea 7:** opción A, se mantiene `Cache-Control: public, max-age=0, must-revalidate`; `public/_headers` no se toca; «Cache» queda en `Disabled`. Registrado en la RDA-012.
- **Tarea 8:** aplicado en `wrangler.jsonc` el diff del comentario de `compatibility_date` (dos líneas). El merge de esta rama dispara un build en Workers Builds de todas formas.

## Riesgos

- La variabilidad del equipo puede dar rangos amplios (pasó en la 01-02). La regla «no concluyente» evita afirmar cambios que la medición no sostiene; si una página queda no concluyente en todo, se puede repetir la tanda con aprobación.
- Si una métrica empeora, la causa probable son cabeceras de caché o de compresión distintas entre Pages y Workers: se compara con el inventario 02-01 y se propone el ajuste.
- Desde el despliegue por Workers Builds (`cce9c7b`, 2026-12-12) el HTML y los módulos se sirven con el contenido de git (LF); el despliegue manual anterior subía la copia local (CRLF), unos 1,5 a 1,8 % más grande por página (inicio 25 341 → 24 940 B). La medición de esta iteración se hace sobre el contenido LF.
- Los archivos de `static/` no llevan hash en el nombre: con una caché de 4 h, tras cada despliegue puede servirse una copia vieja hasta 4 h. Es el riesgo de la regla de la tarea 7 y se pesa en la decisión.

## Fuera de alcance

- Optimizar imágenes, fuentes o caché (salvo la propuesta de la regla `Cache-Control` de la tarea 7, que no se aplica sin el OK del desarrollador).
- INP y datos de campo (sin datos, línea base §2).

## Datos requeridos

### Del cliente

- Ninguno.

### Del desarrollador

- Aprobación para ejecutar `pnpm dlx lighthouse@12.8.2`.
