# Bitácora 02-03 · Configuración de Workers con recursos estáticos (verificación en producción)

- **Fecha:** 2026-12-11
- **Agente:** Claude Code · Claude Sonnet 5.5
- **Rama:** iteracion/02-03-configuracion-workers (solo observación; `main` y `origin/main` en `7da4848`)
- **Estado final:** Terminada

## Resumen

El desarrollador fusionó la 02-03 a `main` y Pages desplegó. Se midió `https://nataliamartinez.cl` a las 20:04 UTC, sin consultar los seis documentos internos (regla de la 02-02). Pasa todo lo pedido: las cinco páginas, las nueve redirecciones en `308`, `www` y `http://` sin cambios, `nosniff` y `referrer-policy` una sola vez, `/_headers` y `/_redirects` sin servirse, el SHA-256 del CSS, el *beacon* y `email-decode`. Una observación que no estaba en la lista: la cabecera `Link` de *preconnect* **dejó de enviarse** después de la fusión. Lo del panel de Cloudflare no lo midió el agente: el desarrollador declara «despliegue revisado y correcto, 2026-12-11».

## Verificación

Todo con `curl` y solo lectura. El `Date` del servidor (20:02:28 GMT) frente al reloj local (20:04:06) muestra el desfase de unos 98 s ya conocido.

**1. Cinco páginas:** `200`, `text/html; charset=utf-8`, 25 170, 14 890, 17 441, 22 479 y 11 453 B, iguales a las medidas antes de la fusión. *Beacon* (`cloudflareinsights`) una vez en las cinco; `email-decode` una vez en `/` y en `/contacto` y ninguna en las otras tres.

**2. Nueve redirecciones** (primer salto y recorrido con `-L`, máx. 5 saltos): los 4 `.html`, `/index.html` y `/galeria/`, `/taller/`, `/clases/`, `/contacto/` dan `308` al destino limpio (`https://nataliamartinez.cl/galeria`, etc.; `/index.html` a `/`) y terminan en `200` tras 1 salto. No se puede distinguir si el `308` lo da `_redirects` o el propio Pages, que ya redirigía así.

**3. `www` y `http://`:** idénticos a la bitácora 02-01. `https://www…/` `301` al canónico (1 salto); `http://nataliamartinez.cl/` `301` (1 salto); `http://www…/` termina en el canónico con 2 saltos; `https://www…/galeria.html` termina en `/galeria` con 2 saltos; `https://www…/clases?x=1` conserva la consulta (1 salto).

**4. `nosniff` y `referrer-policy`:** **una sola línea cada una**, sin duplicados, con `HEAD` en `/`, `/galeria`, `tailwind.css`, `index.js` y `og-imagen.jpg`, y con `GET` en `/` y `tailwind.css`. Valores: `nosniff` y `strict-origin-when-cross-origin`. Como Pages ya las enviaba, esta medición no permite saber si `public/_headers` está surtiendo efecto: el resultado es el mismo con o sin él. `Access-Control-Allow-Origin: *` sigue presente en `/` (una línea).

**5. `/_headers` y `/_redirects`:** `200`, `text/html; charset=utf-8`, 25 170 B, con el `<title>` del inicio y sin ninguna línea de reglas de esos archivos. Es decir, Pages responde el inicio, igual que a cualquier ruta inexistente; no se sirven como archivos.

**6. CSS publicado:** SHA-256 `e681b79f89c286cb42d671d53481dd377e4e36dfb7c4e213fe8ed51f1fbc3cc6`, 31 886 B.

**7. Referencia para la 02-05, solo en Pages y sin juzgar** (código | destino | tipo | tamaño; recorrido con `-L`), junto con lo que dio `wrangler dev` en la 02-03:

| Ruta | Pages hoy | `wrangler dev` (02-03) |
| :--- | :-------- | :--------------------- |
| `/index` | `308` a `/`; `-L`: `200` en 1 salto | `307` a `/` |
| `/index/` | `308` a `/`; `-L`: `200` en 1 salto | `307` a `/index` (que da `307` a `/`) |
| `/galeria.html/` | `200`, `text/html`, 25 170 B (el inicio), sin redirección | `404` |
| `/Galeria` | `200`, `text/html`, 25 170 B (el inicio), sin redirección | `404` |

**Observación: `Link` desapareció.** Antes de la fusión, `/` enviaba `Link: <https://fonts.googleapis.com>; rel="preconnect"` (bitácoras 02-01 y 02-02). Hoy no lo envía, ni el dominio ni `pages.dev` (cabeceras completas de `HEAD` y `GET`). No sé la causa; coincide con la fusión, que agregó `public/_headers` y `public/_redirects`. No contradice ninguna decisión (la `Link` se había descartado), pero ocurre antes de la 02-05 y afecta a la línea base de rendimiento que usa la 02-06.

## Criterios de aceptación

- [x] Tras fusionar y desplegar, las cinco páginas responden `200`, las nueve redirecciones dan `308` al destino correcto, `www` y `http://` no cambian, `nosniff` y `referrer-policy` llegan una sola vez, `/_headers` y `/_redirects` no se sirven, el CSS publicado tiene el SHA-256 esperado y están el *beacon* y `email-decode` (secciones 1 a 6).

## Diferencias entre lo planificado y lo encontrado

- La verificación de la 02-03 era local; esta es la primera medición en producción de lo que trae la iteración, y se hace sobre Pages, no sobre Workers.
- `Link` desapareció sin que nadie lo pidiera (sección 7).

## No se pudo verificar

- Que el despliegue de Pages corresponda al commit `7da4848`: lo confirmó el desarrollador en el panel; el agente no lo midió.
- Si `public/_headers` y `public/_redirects` surten efecto en Pages o es el propio Pages quien envía lo mismo.
- Qué hace Pages con `wrangler.jsonc` en la raíz: no hay nada observable en las respuestas.
- La causa de que `Link` ya no se envíe.

## Decisiones tomadas

- Del desarrollador, 2026-12-11: AUD-01-010 queda abierto y se cierra en la 02-05, cuando la configuración rija en producción; la RDA-012 sigue en `Propuesta` hasta que la 02-05 la haga regir; `compatibility_date` `2026-12-07` sigue siendo inferencia y se confirma con la primera salida de `wrangler` de la 02-05; el despliegue lo revisó él en el panel.

## Pendientes y riesgos

- Un solo punto de la lista queda fuera de lo medido: `Access-Control-Allow-Origin: *` sigue saliendo en Pages y no saldrá en Workers (decisión de la 02-03); se comprueba en la 02-05.
- La 02-06 compara rendimiento con una línea base medida con `Link` activo; conviene anotar que la cabecera ya no está.

## Revisión

- **Resultado frente al objetivo:** cumplido. El sitio sigue igual para quien lo visita y la configuración de Workers está versionada en `main`, aunque todavía sin efecto en producción.
- **Qué aprendimos:** una fusión de archivos de Workers sí modifica lo que Pages sirve (cambió `Link`); medir las cabeceras línea por línea evita confundir duplicados con valores únicos; y varios casos de ruta (`/index`, `/index/`, `/galeria.html/`, `/Galeria`) se comportan distinto en Pages y en Workers.
- **Qué cambia para lo que sigue:** la 02-05 compara esos cuatro casos, confirma la fecha de compatibilidad y usa `wrangler@4.172.1`; la 02-06 anota la ausencia de `Link`.

## Commit sugerido

`Épica 02 - Iteración 02-03: cierra como Terminada tras verificar producción, deja AUD-01-010 como parcial y ajusta la 02-05 con wrangler 4.172.1, la fecha por confirmar y las variantes de ruta`
