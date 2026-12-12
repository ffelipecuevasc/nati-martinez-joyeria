# Bitácora 02-06 · Decisiones del desarrollador y cierre de la iteración

- **Fecha:** 2026-12-12
- **Agente:** Claude Code, Claude Sonnet 5.5
- **Rama:** `iteracion/02-06-rendimiento-contra-linea-base`
- **Estado final:** Terminada (por orden explícita del desarrollador; la Épica 02 sigue `En curso`)

> Continúa [bitacora-02-06.md](bitacora-02-06.md), que no se edita.

## Resumen

El desarrollador decidió las cuatro cuestiones abiertas de la 02-06: acepta el mayor peso de galería, taller y clases; elige la opción A para el `Cache-Control` de `/static/*`; aprueba el diff del comentario de `compatibility_date`; y pasa la iteración a `Terminada` sin cerrar la épica. Antes de aceptar el peso se hizo un análisis de cabeceras con los JSON de las 15 corridas, que siguen en el scratchpad (no se repitió Lighthouse). Resultado: la suma de las dos cabeceras de seguridad es numéricamente compatible con el aumento, pero la hipótesis no se sostiene porque Pages ya las enviaba.

## Archivos creados o modificados

| Archivo | Cambio |
| :------ | :----- |
| `wrangler.jsonc` | Solo el comentario de la línea 1 (sin «estado Propuesta») y el de `compatibility_date` (línea 5); `git diff --numstat`: 2 añadidas y 2 eliminadas |
| `_planificacion/10_epicas/epica-02-migracion-a-workers/iteracion-02-06-rendimiento-contra-linea-base.md` | `Terminada`, criterio de peso como *(incumplido aceptado)*, resultado de las tareas 6 a 8 |
| `_planificacion/10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-06-decisiones.md` | Nueva |
| `_planificacion/00_producto/registro-pendientes.md` | Estado, backlog, dos filas retiradas de «Decisiones por tomar», nota de mediciones e historial |
| `_planificacion/00_producto/decisiones.md` | Actualización 2026-12-12 (02-06) en la RDA-012 |
| `_planificacion/00_producto/linea-base-produccion.md` | §1.8: aceptación del peso y nota sobre el desglose por petición |

No se tocó `public/_headers`, el sitio ni ningún documento protegido. No se ejecutó `wrangler` ni se tocó Cloudflare.

## Verificación

### Análisis de cabeceras (decisión 1)

- **Datos:** los 15 JSON de Lighthouse de la bitácora 02-06 (`network-requests`), en el scratchpad. No se repitió Lighthouse.
- **Cálculo:** `x-content-type-options: nosniff` (33 B con su CRLF) más `referrer-policy: strict-origin-when-cross-origin` (50 B) = 83 B sin comprimir por respuesta. Respuestas del origen `nataliamartinez.cl` por página: 12 en las cinco páginas y en las tres corridas de cada una (todas `2xx`).

| Página | Respuestas del mismo origen | 83 B × respuestas | Aumento observado | Cifra / aumento |
| :----- | --------------------------: | ----------------: | ----------------: | --------------: |
| Galería | 12 | 996 B | +905 B | 110 % |
| Taller | 12 | 996 B | +988 B | 101 % |
| Clases | 12 | 996 B | +1 045 B | 95 % |
| Inicio | 12 | 996 B | −37 B | n/a |
| Contacto | 12 | 996 B | −126 B | n/a |

- **Lectura:** en las tres páginas con aumento, 996 B queda entre el 95 % y el 110 % de lo observado, así que la hipótesis es numéricamente compatible. Es solo eso: no prueba la causa.
- **Contra la hipótesis (dato nuevo):** la [bitácora 02-01](bitacora-02-01.md), tabla 3 y su nota, registra que Pages ya enviaba `nosniff` y `referrer-policy` (más `Access-Control-Allow-Origin: *`, que Workers ya no envía) el 2026-12-11, un día después de §1.7. Si estaban en las respuestas de §1.7, no pueden explicar un aumento frente a §1.7; la coincidencia de magnitud sería casual. Supone que la configuración de Pages no cambió entre el 2026-12-10 y el 2026-12-11 (no verificado).
- **Límites del análisis:** la compresión de cabeceras de HTTP/2 puede reducir la cifra real; no hay línea base por petición (§1.7 no guardó el desglose); el cálculo cuenta las 12 respuestas del origen sin distinguir cuáles llevan las cabeceras en la práctica; y inicio y contacto bajan, lo que la hipótesis tampoco explica.
- **`git diff` de `wrangler.jsonc`:** solo dos líneas cambiadas (`-1 +1` y `-5 +5`); el archivo sigue siendo JSON válido (se parseó sin comentarios: `name` `natalia-martinez`, `compatibility_date` `2026-12-07`, `assets` iguales). `git diff --check` sin avisos.

## Criterios de aceptación

- [x] *(cumplido)* 15 corridas con `exit=0`, mediana de 3 en §1.8.
- [x] *(cumplido)* Ninguna métrica de Lighthouse «empeoró»: 30 comparaciones no concluyentes.
- [x] *(incumplido aceptado)* Peso total y peticiones: peticiones cumplen; el peso total de galería, taller y clases aumenta entre 0,15 % y 0,38 %. Motivo: aumento pequeño y causa no atribuible. Sin destino.
- [x] *(cumplido)* `woff2` idénticos a §1.7 (143 752 y 105 348 B).

## Decisiones tomadas

- **Peso total:** aceptado por el desarrollador, sin destino. Nota para futuras mediciones en la sección 6 del registro: guardar el desglose por petición.
- **Tarea 7, opción A:** se mantiene `Cache-Control: public, max-age=0, must-revalidate`; `public/_headers` no se modifica; «Cache» de Settings → Runtime queda en `Disabled`. Registrada en la RDA-012 (`decisiones.md`); se retira la fila de «Decisiones por tomar» y se conserva la de la Épica 05 (hash e `immutable` en `/_astro/`).
- **Tarea 8:** aplicado el diff de la bitácora 02-06, las dos líneas. El merge de esta rama dispara de todos modos un build en Workers Builds (build de unos 58 s en el último despliegue verificado); el contenido publicado no cambia, solo se crea una versión nueva del Worker.
- **Estado:** la 02-06 pasa a `Terminada` por orden explícita del desarrollador, con el criterio de peso como *(incumplido aceptado)*.
- **Épica 02:** sigue `En curso`. El cierre de `AGENTS.md` §11.10 (bitácora de cierre, revisión como experto en el stack y propuesta de la siguiente épica) se hace tras el merge, en una rama aparte.

## Pendientes y riesgos

- El desglose por petición no existe para §1.7 ni §1.8; si más adelante se necesita atribuir una diferencia de peso, hay que medir de nuevo y guardarlo.
- La relación de «Cache: Disabled» con Workers Cache sigue sin confirmar en la documentación (se dejó en `Disabled`).
- El merge dispara un build en Workers Builds: conviene que el desarrollador verifique después que el despliegue terminó sin errores (el agente no ve el panel).

## Revisión

- **Resultado frente al objetivo:** el sitio en Workers no empeora ninguna métrica de laboratorio y conserva peticiones y fuentes; el aumento de peso queda aceptado y registrado.
- **Qué aprendimos:** una hipótesis puede coincidir en magnitud (996 B frente a 905 a 1 045 B) y aun así contradecirse con un registro anterior; conviene revisar los registros del inventario antes de atribuir una causa.
- **Qué cambia para lo que sigue:** el cierre de la Épica 02 se hace en una rama aparte tras el merge; las mediciones futuras guardan el desglose por petición.

## Commit sugerido

`Épica 02 - Iteración 02-06: cierra con las decisiones del desarrollador (peso aceptado, caché sin cambios, comentario de compatibility_date aplicado), analiza las cabeceras y deja la iteración Terminada`
