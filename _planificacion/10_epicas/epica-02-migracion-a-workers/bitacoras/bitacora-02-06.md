# Bitácora 02-06 · Rendimiento en Workers contra la línea base

- **Fecha:** 2026-12-12
- **Agente:** Claude Code, Claude Sonnet 5.5
- **Rama:** `iteracion/02-06-rendimiento-contra-linea-base`
- **Estado final:** En revisión (abiertas: criterio de peso, decisiones de las tareas 6, 7 y 8)

## Resumen

Se midió el sitio servido desde el Worker con los métodos de la §1.7: `curl` (tarea 1), 15 corridas de Lighthouse 12.8.2 (tarea 2) y `woff2` con Playwright y `curl` (tarea 4). Las 30 comparaciones de puntaje, FCP, LCP, CLS, TBT y Speed Index entre §1.7 y hoy quedan **no concluyentes** por rangos solapados: ninguna empeoró. Las peticiones son iguales o una menos y los `woff2` son idénticos. **El peso total de Lighthouse empeoró en galería, taller y clases** (+905, +988 y +1 045 B, de +0,15 % a +0,38 %) según la regla de rangos; su causa no está establecida. Las tareas 6, 7 y 8 quedan como propuesta, sin aplicar.

## Archivos creados o modificados

| Archivo | Cambio |
| :------ | :----- |
| `_planificacion/00_producto/linea-base-produccion.md` | Sección 1.8 con la medición en Workers |
| `_planificacion/10_epicas/epica-02-migracion-a-workers/iteracion-02-06-rendimiento-contra-linea-base.md` | `En curso`, evidencia de cada criterio |
| `_planificacion/10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-06.md` | Nueva |
| `_planificacion/00_producto/registro-pendientes.md` | Estado de la iteración, backlog, decisiones por tomar e historial |

No se tocaron `public/_headers`, `wrangler.jsonc`, el sitio ni ningún documento protegido.

## Verificación

- **Tarea 1 · `curl` (2026-12-12, DNS normal, sin `--resolve`):** `/` y las cuatro páginas, `200`; `www` y `http://`, `301` al canónico; los cuatro `.html`, `/index.html` y `/galeria/`, `308`; `/index` y `/index/`, `307`; `/galeria.html/`, `/Galeria` y `/zz-inexistente`, `404`; `/AGENTS.md`, `/README.md`, `/package.json`, `/_headers`, `/_redirects` y `*.workers.dev`, `404`. Cabeceras: `Cache-Control: public, max-age=0, must-revalidate`, `x-content-type-options` y `referrer-policy` una vez, `Content-Encoding: br`, `CF-Cache-Status: HIT`.
- **Commit y versión:** `main` está en `97a585d`; `git diff --name-only cce9c7b..HEAD` solo lista archivos de `_planificacion/`, así que lo publicado es el contenido de `cce9c7b`. SHA-256 de los 5 HTML, el CSS (`415e474d…`) y los 9 módulos JS = `git show HEAD:ruta`. La versión `48a6eba2-6aa2-43dd-82ed-78b05b6481b5` es la que declaró el desarrollador: el agente no la puede consultar, y no sabe si los commits posteriores generaron otra versión.
- **Peso del HTML:** 24 940, 14 900, 17 451, 22 489 y 11 234 B sin comprimir (inicio, galería, taller, clases, contacto); el inicio coincide con lo declarado (25 341 → 24 940 B por el paso a LF).
- **Tarea 2 · Lighthouse:** `pnpm dlx lighthouse@12.8.2 <url> --form-factor=mobile --only-categories=performance --output=json --chrome-flags="--headless=new" --quiet`, 3 tandas inicio → contacto entre 19:28 y 19:33 UTC. 15 de 15 con `exit=0` y `lighthouseVersion` 12.8.2. **Advertencia de CPU: 0 de 15** (`runWarnings` vacío; `benchmarkIndex` 1 207 a 1 899). JSON en el scratchpad, fuera del repositorio.
- **Tarea 4 · `woff2`:** Playwright 390 × 844, navegador cerrado entre páginas. Con `curl` sobre las URL de Playwright: 143 752 B en el inicio (Material Symbols 2 684 + Playfair 38 804 + Cinzel 25 904 + Montserrat 37 956 + Playfair itálica 38 404) y 105 348 B en las otras cuatro. Consola: 1 error (`ERR_BLOCKED_BY_CLIENT` del *beacon*) y 0 advertencias en las cinco.
- **Tarea 5:** sección 1.8 de la línea base con las tablas completas.

### Comparación con §1.7 (regla «no concluyente»)

Mediana [mín.–máx.]. «Solapa» incluye rangos que se tocan.

| Métrica | Inicio | Galería | Taller | Clases | Contacto |
| :------ | :----- | :------ | :----- | :----- | :------- |
| Puntaje (80 [80–82], 90 [87–96], 86 [86–89], 90 [88–91], 91 [88–97]) | 81 [80–81] · no concluyente | 86 [85–89] · no concluyente | 86 [85–89] · no concluyente | 90 [86–91] · no concluyente | 88 [88–91] · no concluyente |
| LCP (4,0 [3,8–4,1], 3,3 [2,1–3,4], 3,4 [3,3–3,5], 3,4 [3,3–3,4], 3,1 [2,2–3,2] s) | 3,9 [3,7–3,9] · no concluyente | 3,4 [3,4–3,5] · no concluyente (toca en 3,4) | 3,4 [3,3–3,4] · no concluyente | 3,3 [3,3–3,4] · no concluyente | 3,2 [3,0–3,2] · no concluyente |
| FCP, CLS, TBT y Speed Index | no concluyente | no concluyente | no concluyente | no concluyente | no concluyente |
| Peso total, B (621 173, 621 980, 274 735, 275 061, 200 632) | 621 136 · menor (−37) | 622 885 · **empeoró (+905)** | 275 723 · **empeoró (+988)** | 276 106 · **empeoró (+1 045)** | 200 506 · menor (−126) |
| Peticiones (30, 25, 24, 24, 23) | 29 · menor | 25 · igual | 24 · igual | 24 · igual | 22 · menor |
| `woff2`, B | 143 752 · igual | 105 348 · igual | 105 348 · igual | 105 348 · igual | 105 348 · igual |

CLS vale 0,000 en las 15 corridas (igual a §1.7; por la regla, «no concluyente»). TBT: 0 ms salvo 2 ms en taller y 17 ms en contacto en una corrida cada una.

## Criterios de aceptación

- [x] *(cumplido)* 15 corridas de Lighthouse 12.8.2 con `exit=0` y el comando de la 01-06; mediana de 3 por página en §1.8 (`exit.log` y `lighthouseVersion` de los 15 JSON).
- [x] *(cumplido)* Ninguna métrica de Lighthouse queda como «empeoró»: las 30 comparaciones tienen rangos solapados, sin afirmar mejora ni empeoramiento.
- [ ] *(incumplido)* Peso total y peticiones iguales o menores que §1.7, o con rangos solapados: las peticiones cumplen, pero el peso de galería, taller y clases queda por encima de §1.7 con rangos que no se tocan (622 855–622 910 frente a 621 963–621 987; 275 713–275 756 frente a 274 735–274 756; 276 105–276 111 frente a 275 036–275 080). No se corrige aquí: se registra y se propone.
- [x] *(cumplido)* `woff2` por página igual a §1.7, medido con `curl`: 143 752 B en el inicio y 105 348 B en las otras cuatro.

## Diferencias entre lo planificado y lo encontrado

- **Peso mayor en tres páginas.** El aumento es parecido (905 a 1 045 B) en tres páginas con imágenes distintas, lo que apunta a una causa común y no a las imágenes de terceros (esto es una inferencia, no una medición). Las dos páginas donde baja (inicio y contacto) son las que tenían `email-decode.min.js` (611 B de cuerpo) en §1.2, que hoy no se inyecta (ofuscación sin acción, 02-05). Hipótesis sin verificar: cabeceras de respuesta distintas entre Pages y Workers, o el tamaño actual de `beacon.min.js` (10 474 B transferidos en la galería) o de las imágenes de terceros. §1.7 no guarda el desglose por petición, así que no hay con qué comparar cada recurso. Mediciones de hoy en la galería: cabeceras del HTML 736 B, del CSS 785 B, de un módulo JS 788 B; el HTML no trae `ETag`.
- **`curl` con las URL de Lighthouse da otro tamaño.** El Chrome de Lighthouse recibe archivos `woff2` distintos de los del Chrome de Playwright (por ejemplo `…nogkk7yRZrPA.woff2`, 38 888 B, frente a `…nogkk7.woff2`, 38 804 B); la comparación con §1.7 es válida solo con las URL de Playwright, como hizo la 01-06.

## No se pudo verificar

- La versión vigente del Worker y si hubo despliegues después de `cce9c7b` (no se ejecuta `wrangler` ni se consulta el panel).
- La causa del mayor peso en galería, taller y clases.
- Lighthouse en visita repetida y el efecto de la regla de la tarea 7 «después»: no se aplica la regla y Lighthouse mide cargas en frío.

## Tarea 7 · Propuesta de regla `Cache-Control` para `/static/*` (sin aplicar)

**«Cache: Disabled» (Settings → Runtime).** Fuentes leídas: [Workers Cache](https://developers.cloudflare.com/workers/cache/), [su configuración](https://developers.cloudflare.com/workers/cache/configuration/) y [Headers de static assets](https://developers.cloudflare.com/workers/static-assets/headers/).

- **Verificado (texto de las páginas):** Workers Cache «lets Cloudflare return cached HTTP responses from your Worker without executing your Worker code»; se configura por Worker con `cache.enabled` en el archivo de Wrangler (Wrangler 4.69.0 o superior); «Only `fetch()` invocations go through the cache»; la duración la determinan las directivas `Cache-Control` de la respuesta que devuelve el Worker; «When caching is enabled, every request to your Worker is charged at the standard Workers request rate, including requests that are normally free: static asset requests».
- **No verificado:** ninguna de las tres páginas menciona el panel ni «Settings → Runtime → Cache». Que ese interruptor del panel sea esta función es una suposición (es el único ajuste «Cache» activable que encontré).
- **Inferencia:** el ajuste decide si Cloudflare guarda respuestas del código del Worker; no cambia la cabecera `Cache-Control` que recibe el navegador. Este Worker no tiene código (`wrangler.jsonc` sin `main`), así que habilitarlo no ayudaría y, según el texto de precios, podría sumar cobro por peticiones de recursos estáticos. Recomendación: dejarlo en «Disabled».
- **Cómo se fija el `Cache-Control` de los recursos (verificado):** el valor por defecto de los recursos estáticos es `public, max-age=0, must-revalidate` y `public/_headers` lo sobrescribe; la documentación ejemplifica `/static/*` con `Cache-Control: public, max-age=31556952, immutable` solo para archivos con hash en el nombre; si dos reglas fijan `Cache-Control`, los valores se unen con coma y quedan directivas contradictorias sin error. La regla actual `/*` de `_headers` no fija `Cache-Control`, así que una regla en `/static/*` no choca.
- **Costo de la revalidación hoy (medido con `curl`):** un `GET` condicional con `If-None-Match` a CSS, JS y favicon responde `304` sin cuerpo y con unos 740 B de cabeceras. El HTML no trae `ETag` y se descarga completo cada vez (3 789 B comprimidos en la galería).

| Opción | Efecto | Riesgo |
| :----- | :----- | :----- |
| A. Mantener `max-age=0, must-revalidate` (no tocar `_headers`) | Una consulta `304` por recurso en cada visita; nunca hay copia vieja | Más peticiones en visitas repetidas; sin mejora medible aquí |
| B. Restituir 4 h: `/static/*` con `Cache-Control: public, max-age=14400` | Visitas repetidas sin consultar durante 4 h (lo que hacía Pages por la zona) | Sin hash en el nombre, tras cada despliegue el navegador puede usar CSS o JS viejo hasta 4 h con HTML nuevo (por ejemplo, clases de Tailwind que la copia vieja no tiene); el despliegue es automático al hacer merge |
| C. Intermedia, de minutos (suposición del agente: p. ej. `max-age=300`) | Menos consultas con riesgo de desfase acotado | Mismo desfase, más corto; añade una cifra arbitraria sin medición |
| D. Esperar a la Épica 05 (hash en `/_astro/` e `immutable`, ya en «Decisiones por tomar») | Caché larga sin desfase en los archivos con hash | Mientras tanto vale la opción A |

**Recomendación del agente:** A hasta la Épica 05, porque el peso de las visitas repetidas no es un criterio de esta épica, el desfase entre HTML nuevo y CSS viejo es un riesgo real con `Cache-Control` sin hash y no hay medición «después» que lo respalde. Decide el desarrollador; `public/_headers` no se edita sin su OK.

## Tarea 8 · Diff del comentario de `compatibility_date` (sin aplicar)

```diff
--- a/wrangler.jsonc
+++ b/wrangler.jsonc
@@ -1 +1 @@
-// Worker de recursos estáticos de nataliamartinez.cl (RDA-012, estado Propuesta).
+// Worker de recursos estáticos de nataliamartinez.cl (RDA-012).
@@ -5 +5 @@
-  // Inferida del número de workerd 1.20261207.1, el que trae wrangler 4.172.1; no se comprobó ejecutando wrangler.
+  // Confirmada en el panel (Settings → Runtime, declarado el 2026-12-12) y sin advertencias en el deploy; workerd 1.20261207.1 es el de wrangler 4.172.1. La fecha máxima admitida sigue inferida.
```

La segunda línea es la propuesta de la bitácora 02-05 cierre 2; la primera es la opcional de la misma bitácora (la RDA-012 ya está `Aceptada`). Es solo un comentario: no cambia la fecha, pero al estar en `main` despliega por Workers Builds (build de unos 58 s) y crea una versión nueva del Worker.

## Tarea 6 · Cierre de la Épica 02 (descrito, sin ejecutar)

La 02-06 es la última iteración de la épica. Tras tu OK, el agente ejecutaría `AGENTS.md` §11.10 y `_planificacion/README.md` §4.4: (1) bitácora de cierre `bitacora-02-06-cierre.md` con la revisión de la épica frente a su definición; (2) revisión como experto en el stack; (3) en `registro-pendientes.md`, mover las filas de la Épica 02 a `registro-archivo.md`, agregar la épica a la sección 2 con enlace a la bitácora y actualizar el historial; (4) proponer nombre y objetivo de las iteraciones de la Épica 03 (o de la siguiente que corresponda) y esperar tu aprobación antes de generarlas. No ejecuta nada de esto hasta que lo apruebes; además conviene decidir antes qué se hace con el criterio de peso incumplido.

## Decisiones tomadas

- Ninguna estructural. Se aplica la regla «no concluyente» y el aumento de peso se registra y se propone, no se corrige.

## Pendientes y riesgos

- Decidir qué hacer con el peso mayor en galería, taller y clases: aceptarlo (0,15 % a 0,38 %), investigar su causa (cabeceras, *beacon*, imágenes de terceros) o repetir la tanda.
- OK del desarrollador para las tareas 7 (regla de `_headers`, opción recomendada A) y 8 (diff de `wrangler.jsonc`), y para el cierre de la épica.
- «Cache: Disabled»: la relación con Workers Cache es una suposición; el desarrollador puede confirmarla en el panel.

## Revisión

- **Resultado frente al objetivo:** el sitio en Workers no empeora ninguna métrica de laboratorio de Lighthouse (todas no concluyentes), conserva los `woff2` y baja o mantiene las peticiones. El peso total sube entre 0,15 % y 0,38 % en tres páginas y el criterio correspondiente queda incumplido.
- **Qué aprendimos:** comparar peso con un rango de tres corridas es muy estricto cuando la dispersión es de decenas de bytes: cambios de cabeceras o de un solo recurso lo cruzan. §1.7 no guardó el desglose por petición, lo que impide atribuir la diferencia; las mediciones siguientes deberían conservarlo. El Chrome de Lighthouse y el de Playwright reciben `woff2` de distinto tamaño.
- **Qué cambia para lo que sigue:** decidir las tareas 6, 7 y 8; si se investiga el peso, guardar el desglose por petición de §1.8 en el JSON y no en la línea base.

## Commit sugerido

`Épica 02 - Iteración 02-06: mide el rendimiento en Workers contra la línea base (Lighthouse no concluyente, peso mayor en tres páginas) y propone regla de caché y comentario de compatibility_date`
