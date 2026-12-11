# Bitácora 01-06 · Reducción de la fuente de íconos (verificación en producción)

- **Fecha:** 2026-12-10
- **Agente:** Claude Code · Claude Opus 5.5
- **Rama:** main (solo observación)
- **Estado final:** Terminada

## Resumen

Después de que el desarrollador fusionó y desplegó la 01-06, se verificó en `https://nataliamartinez.cl` lo siguiente:

- Las cinco páginas publican `icon_names`.
- El `woff2` por página cumple la meta: 105 348 B en cuatro páginas y 143 752 B en el inicio.
- La consola solo muestra el error esperado del *beacon* bloqueado.
- Se repitió Lighthouse móvil con la misma versión y el mismo comando que la línea base. Las cifras quedaron en `linea-base-produccion.md` §1.7.

No se editó ningún archivo del sitio.

## Archivos creados o modificados

| Archivo | Cambio |
| :------ | :----- |
| `_planificacion/00_producto/linea-base-produccion.md` | Nueva sección 1.7, sin borrar las cifras anteriores |
| `_planificacion/10_epicas/epica-01-estabilizacion-y-medicion/iteracion-01-06-reduccion-fuente-iconos.md` | Estado Terminada |
| `_planificacion/00_producto/registro-pendientes.md` | Estado, backlog, iteración activa e historial |
| `_planificacion/10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-06-produccion.md` | Esta bitácora |

## Verificación

1. **HTML publicado:** `curl -s https://nataliamartinez.cl/<página> | grep -c 'icon_names=arrow_forward,close,contrast,east,format_quote,menu'` da 1 en `/`, `/galeria`, `/taller`, `/clases` y `/contacto`.
2. **Lighthouse:** `pnpm dlx lighthouse@12.8.2 <url> --form-factor=mobile --only-categories=performance --output=json --chrome-flags="--headless=new" --quiet`, aprobado por el desarrollador.
   - Se hicieron 3 tandas inicio → contacto, entre las 00:15 y las 00:19 UTC del 2026-12-11.
   - Las 15 corridas terminaron con `exit=0`, y todos los JSON reportan `lighthouseVersion` 12.8.2.
   - La advertencia de CPU apareció en 0 de 15.
   - Los JSON quedaron en el scratchpad de la sesión, fuera del repositorio.
3. **`woff2`:** Playwright a 390 × 844, con el navegador cerrado entre páginas y `browser_network_requests` filtrado por `gstatic`. Las URL son las mismas que en la medición local de la 01-06. Bytes con `curl`:
   - Material Symbols: 2 684 B.
   - Playfair Display: 38 804 B.
   - Cinzel: 25 904 B.
   - Montserrat: 37 956 B.
   - Playfair Display itálica (solo en el inicio): 38 404 B.
4. **Consola:** en las cinco páginas, 1 error (`net::ERR_BLOCKED_BY_CLIENT` en `static.cloudflareinsights.com/beacon.min.js`) y 0 advertencias. Es el error esperado.
5. **Captura del inicio a 390 px:** los íconos `contrast` y `menu` se ven como glifo y la portada carga.

## Comparación con la línea base

Regla: si los rangos [mín.–máx.] de la base y de la medición nueva se tocan o se solapan, el resultado es **no concluyente**.

| Métrica | Mejoró | No concluyente | Sin cambio | Empeoró |
| :------ | :----- | :------------- | :--------- | :------ |
| `woff2` | Las cinco: de 1 249 624 a 105 348 B (inicio: de 1 277 644 a 143 752 B) | — | — | — |
| Puntaje | Galería 73→90, taller 73→86, clases 73→90 | Inicio 70 [56–86] → 80 [80–82]; contacto 74 [73–88] → 91 [88–97] | — | — |
| LCP | Galería 10,0→3,3 s, taller 9,3→3,4 s, clases 9,0→3,4 s | Inicio 10,0 [4,0–10,2] → 4,0 [3,8–4,1]; contacto 8,8 [3,1–9,0] → 3,1 [2,2–3,2] | — | — |
| FCP | — | Las cinco (los rangos se solapan; en el inicio y el taller la mediana subió: 2,7→3,3 s y 1,9→2,9 s) | — | — |
| Speed Index | — | Inicio, taller, clases, contacto | — | Galería: 2,6 [2,6–2,7] → 2,9 [2,9–3,2] s |
| CLS | — | — | 0,000 en las cinco | — |
| TBT | — | — | 0 ms de mediana en las cinco | — |
| Peticiones (Lighthouse) | — | — | 30 / 25 / 24 / 24 / 23, iguales a la corrida única base | — |
| Peso total (Lighthouse) | Las cinco bajan en unos 1,14 MB (por ejemplo, galería: 1 756 156 → 621 980 B) ¹ | — | — | — |

¹ La base del peso total es la corrida única de las 18:01 UTC, porque la línea base no guardó la mediana del peso. La diferencia (más de 1 MB contra variaciones de decenas de bytes entre corridas) coincide con la reducción de Material Symbols.

## Criterios de aceptación

- [x] `woff2` ≤ 150 000 B por página, ahora también en producción: 105 348 B en cuatro páginas y 143 752 B en el inicio.
- [x] `<link>` con `icon_names` publicado en las cinco páginas (curl + grep).
- [x] Consola sin errores propios del sitio (solo el *beacon* bloqueado).
- [x] Los íconos se ven en producción (captura del inicio a 390 px). La revisión completa por tema y ancho se hizo en local (bitacora-01-06.md).

## No se pudo verificar

- **Causa de que empeorara el Speed Index de la galería:** son 0,3 s y la medición no la aísla.
- **Causa de que la mediana de FCP del inicio y del taller subiera:** puede ser el intercambio de fuentes de texto con `display=swap`, ahora que la fuente de íconos ya no domina la carga. Es una hipótesis que no se probó.
- **INP:** sigue sin datos.

## Revisión

- **Resultado frente al objetivo:** cumplido en producción. La fuente de íconos deja de ser el mayor peso, y el peso total por página que mide Lighthouse baja en unos 1,14 MB.
- **Qué aprendimos:** el LCP y el puntaje mejoran claramente en las páginas con rangos estables (galería, taller, clases). En el inicio y el contacto, la variabilidad de la base impide afirmarlo.
- **Qué cambia para lo que sigue:** la 04-01 ya no tiene esta dependencia pendiente. Conviene vigilar el FCP y el Speed Index, que ahora dependen de las fuentes de texto y de las imágenes.

## Commit sugerido

`Épica 01 - Iteración 01-06: verifica en producción icon_names y woff2 de 105 348 B por página (inicio 143 752 B), repite Lighthouse 12.8.2 y deja la iteración Terminada`
