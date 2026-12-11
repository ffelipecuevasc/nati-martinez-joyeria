# Bitácora 02-02 · Sitio publicable en la carpeta `public/` (verificación en producción, segunda medición)

- **Fecha:** 2026-12-11
- **Agente:** Claude Code · Claude Sonnet 5.5
- **Rama:** main (solo observación; `main` en `d6c5ef1`)
- **Estado final:** En revisión (la iteración no se marca `Terminada`, ver «Resultado»)

## Resumen

El desarrollador vació el caché de la zona con «Purge Everything» y pidió repetir la medición de la [primera verificación](bitacora-02-02-produccion.md), que queda intacta como registro de la falla. Se midió `https://nataliamartinez.cl` entre las 17:35 y las 17:38 UTC. **Los seis documentos internos siguen respondiendo su contenido real sin parámetro**, con la misma copia de antes: mismo `ETag` y misma hora de almacenamiento, y un `Age` que sigue corriendo. Con `?cb=` devuelven el inicio. El muestreo de siete rutas más de la raíz y todo lo demás pasa. No se cierra la iteración y no se hizo ni se propone ningún cambio en Cloudflare.

## Verificación

Solo lectura. De los documentos internos se leyó en memoria el código, el `content-type`, el tamaño, `Age`, el `ETag` y si el cuerpo tiene el `<title>` del inicio o un texto propio del archivo; el cuerpo no se guardó.

**1. Los seis documentos internos**

| Ruta | Sin parámetro (17:35:38 UTC) | Con `?cb=` (aleatorio) |
| :--- | :--------------------------- | :--------------------- |
| `/AGENTS.md` | `200` `text/markdown` 23 768 B, **contenido real**, `Age` 56 655 | `200` `text/html` 25 170 B, inicio |
| `/README.md` | `200` `text/markdown` 5 184 B, **real**, `Age` 56 657 | inicio |
| `/package.json` | `200` `application/json` 650 B, **real**, `Age` 56 660 | inicio |
| `/_planificacion/README.md` | `200` `text/markdown` 22 761 B, **real**, `Age` 56 663 | inicio |
| `/.claude/settings.json` | `200` `application/json` 10 089 B, **real**, `Age` 56 665 | inicio |
| `/.mcp.json` | `200` `application/json` 445 B, **real**, `Age` 56 668 | inicio |

- **Misma copia que antes de la purga:** `AGENTS.md` tenía `Age` 51 940 a las 16:17:04 y 56 655 a las 17:35:38; la diferencia (4 715 s) es el tiempo transcurrido entre ambas lecturas (4 714 s). Hora de almacenamiento resultante: 01:51:24 UTC en las dos. El `ETag` de `/AGENTS.md` (`"636033a93faf5c209e6336dc15baff25"`) es el mismo que el de las 16:14. Una lectura posterior (17:38:01 UTC) da `Age` 56 797 a 56 799 s: misma hora.
- Cabeceras de la copia de `/AGENTS.md` a las 17:37 UTC: `Cache-Control: public, s-maxage=604800`, `cf-cache-status: DYNAMIC`, `x-robots-tag: noindex`, `Server: cloudflare`. `pages.dev/AGENTS.md` devuelve `200` `text/html` 24 930 B, el inicio.
- No sé cuándo ni sobre qué zona se ejecutó la purga: la medición solo muestra que estas copias siguen ahí.

**2. Muestreo extra de la raíz** (solo código, tipo, tamaño y `Age`; contenido no guardado ni leído)

`/DESIGN.md`, `/tailwind.config.js`, `/postcss.config.js`, `/pnpm-lock.yaml`, `/.gitignore`, `/_planificacion/00_producto/registro-pendientes.md` y `/.claude/hooks/documentos-permitidos.md`: las siete responden `200` `text/html; charset=utf-8` de 25 170 B, sin `Age`, tanto sin parámetro como con `?cb=`. Es decir, el inicio.

**3. Controles:** `/static/css/input/styles.css` → `200` `text/css` 15 787 B (se publica a propósito, RDA-010); `/no-existe?cb=` → `200` `text/html` 25 170 B (el inicio, como antes).

**4. Criterios de la primera medición que pasaron: sin cambios**
- Las 5 páginas: `200`, `text/html; charset=utf-8`, 25 170, 14 890, 17 441, 22 479 y 11 453 B.
- Los 12 recursos: `200`, mismo tipo y mismo tamaño.
- SHA-256 del CSS: `e681b79f89c286cb42d671d53481dd377e4e36dfb7c4e213fe8ed51f1fbc3cc6`, 31 886 B.
- *Beacon* una vez en las cinco páginas; `email-decode` y correo ofuscado solo en `/` y `/contacto`.
- Las 13 redirecciones (primer salto y destino final con sus saltos): iguales.
- Cabeceras de `/` (`content-type`, `cache-control`, `nosniff`, `referrer-policy`, `Access-Control-Allow-Origin: *`, `Link`) y `cache-control` de los 4 recursos: iguales.
- **Único cambio:** el `ETag` de `tailwind.css`, `index.js` y `favicon.svg` ahora es fuerte (`"2600dd5f…"`) y antes era débil (`W/"2600dd5f…"`). El valor es el mismo y el contenido no cambió (el SHA-256 coincide). `og-imagen.jpg` ya era fuerte.

## Criterios de aceptación

- [x] Las cinco URL limpias `200`, los `.html` en `308` y el SHA-256 del CSS igual (todo repetido, sin cambios).
- [ ] Los seis documentos internos no responden con su contenido real en `nataliamartinez.cl` (criterio ajustado por el desarrollador; `/static/css/input/styles.css` se publica a propósito y no cuenta): **no se cumple**, los seis siguen reales sin parámetro.

## No se pudo verificar

- Por qué la purga no retiró estas copias, o si todavía no surtió efecto sobre ellas.
- Si hay otras rutas con copias antiguas: se midieron las seis de la lista y las siete del muestreo; ninguna de las siete trae `Age`.

## Pendientes y riesgos

- **Seis archivos internos legibles en el dominio de producción**, igual que antes de la migración; los mismos que la 02-01 declaró sin secretos. Vencimiento estimado de las copias, si se respeta `s-maxage` y nada cambia: 01:51 UTC del 2026-12-18 (22:51 del 17 en Chile).
- La 02-03 sigue sin poder empezar: depende de esta iteración.

## Decisiones tomadas

- Del desarrollador, 2026-12-11: `/static/css/input/styles.css` se publica por diseño (RDA-010) y el criterio de producción pasa a cubrir solo los seis documentos; esta medición va en una bitácora nueva y no se edita la primera.
- Se corrigen cuatro redacciones de la 02-03 (las «cinco `.html`» que son cuatro, la «tarea 6» que es la 5, el «no responden `200`» frente a `404-page` y `single-page-application`, y el CSS de entrada publicado).

## Revisión

- **Resultado frente al objetivo:** igual que en la primera medición: el sitio funciona desde `public/` y solo falta que el dominio deje de servir seis copias antiguas.
- **Qué aprendimos:** una purga de zona no garantiza que estas copias salgan; la comprobación útil es comparar el `ETag` y la hora de almacenamiento (`fecha − Age`) con la medición anterior, no solo el código.
- **Qué cambia para lo que sigue:** nada en el orden. La 02-02 sigue `En revisión` y la 02-03 espera.

## Commit sugerido

`Épica 02 - Iteración 02-02: registra la segunda medición en producción tras la purga (seis documentos siguen en caché), ajusta el criterio y corrige cuatro redacciones de la 02-03`
