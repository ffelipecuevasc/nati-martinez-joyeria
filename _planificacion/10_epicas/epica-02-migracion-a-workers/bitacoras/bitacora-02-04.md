# Bitácora 02-04 · Cloudflare Web Analytics decidido para la migración

- **Fecha:** 2026-12-12
- **Agente:** Claude Code · Claude Sonnet 5.5
- **Rama:** ninguna creada: trabajado sobre `main` sin commit (`main` en `dec4c2b`); rama sugerida `iteracion/02-04-web-analytics-para-la-migracion`
- **Estado final:** En revisión

## Resumen

El desarrollador decidió la opción B2 (RDA-013): el *snippet* oficial de Cloudflare Web Analytics, con el token del sitio `nataliamartinez.cl` (`c03f3b12…4667`), queda versionado e idéntico en las cinco páginas de `public/`, al final del `<body>` y antes de `index.js`. Se reescribió la iteración 02-04 (opciones, decisión, tareas y criterios), se registró la RDA-013 y la propuesta P-012 a `AGENTS.md`, y se ajustó la 02-05 con los siete puntos del desarrollador. En local hay un *beacon* por página y la consola solo muestra el bloqueo esperado. Falta medir producción tras la fusión.

## Archivos creados o modificados

| Archivo | Cambio |
| :------ | :----- |
| `public/index.html`, `taller.html`, `clases.html`, `contacto.html` | *Snippet* agregado después del pie (`</footer>`) y antes del comentario del módulo propio |
| `public/galeria.html` | Igual, después de `</main>`: la página no tiene `<footer>` |
| `public/static/css/output/tailwind.css` | Regenerado por `pnpm run build`: suma `.static{position:static}` (+24 B, 31 886 → 31 910 B) |
| `_planificacion/10_epicas/epica-02-migracion-a-workers/iteracion-02-04-web-analytics-para-la-migracion.md` | Reescrita: hallazgos del panel, opciones A1, A2, B1 y B2, decisión, tareas y criterios; corrige la línea 21 original |
| `_planificacion/10_epicas/epica-02-migracion-a-workers/iteracion-02-05-despliegue-workers-y-dns.md` | Ajustada: Web Analytics, verificación previa del Worker, corte con interrupción, `www`, proyecto de Pages y medición de documentos internos |
| `_planificacion/00_producto/decisiones.md` | RDA-013 `Aceptada` y su fila en el índice |
| `_planificacion/00_producto/propuestas-documentos-protegidos.md` | P-012 (`AGENTS.md` §9.8 y §9.13) y su fila en la tabla |
| `_planificacion/00_producto/registro-pendientes.md` | Estado, backlog, decisión por tomar cerrada y historial |

## Verificación

- `curl -s http://localhost:8000/<página>.html | grep -c 'static.cloudflareinsights.com/beacon.min.js'` (servidor con `--bind 127.0.0.1` desde `public/`): `1` en las cinco páginas, todas con `200`; `grep -o 'beacon.min.js' | wc -l` también da 1.
- `grep -c -F '<línea exacta del snippet>'` sobre `public/*.html`: 1 en cada una, es decir, idéntico en las cinco (incluidos los comentarios).
- `git diff --check -- public`: sin errores de espacios. Terminadores CRLF conservados.
- `pnpm run build`: «Done in 691ms», sin la advertencia `No utility classes were detected`; el CSS contiene `.bg-background` y `.flex`. Cambió respecto de `HEAD` (SHA-256 `e681b79f…3cc6` → `415e474d…d6e0`) solo en `.static{position:static}`, comparando las reglas una a una.
- Playwright (sin `filename`): consola de las cinco páginas a 390 × 844, del inicio a 768 × 1024 y de la galería a 1440 × 900: un solo mensaje, `Failed to load resource: net::ERR_BLOCKED_BY_CLIENT` de `beacon.min.js` (el bloqueo esperado de `--allowed-origins`, línea base §1.3). La red del inicio registra una única petición a `beacon.min.js`. Sin errores propios del sitio ni de `index.js`.
- Servidor local detenido al terminar (`Get-NetTCPConnection` en el puerto 8000: 0).

## Criterios de aceptación

- [x] RDA-013 en `decisiones.md` con B2, aceptada por decisión del desarrollador, y su fila (cita la RDA-012).
- [x] Una etiqueta por página e *snippet* idéntico (mediciones arriba).
- [x] Consola de las cinco páginas solo con el *beacon* bloqueado (mediciones arriba).
- [x] Traslape documentado en la iteración y en la RDA; confirmación de datos movida a la 02-05.
- [x] Pasos para la 02-05 (sección «Despliegue») y la 02-05 ajustada.
- [x] P-012 registrada.
- [ ] Conteo real en producción tras la fusión: pendiente, va en `bitacora-02-04-produccion.md`.
- [ ] Iteración `Terminada` antes del paso 2 de la 02-05: la cierra el desarrollador.

## Diferencias entre lo planificado y lo encontrado

- **Hallazgo del panel (2026-12-11, declarado por el desarrollador) que contradice la 02-01:** además del sitio de Pages (token `14df16cd…ffda`, comentario «Cloudflare Pages Analytics»), existía un sitio `nataliamartinez.cl` (`c03f3b12…4667`) en «Automatic setup» («Enable, excluding visitor data in the EU») con 0 vistas. La bitácora 02-01 (línea 33) decía que la zona no lo activaba por separado; no se edita, queda corregida aquí y en la iteración. No se determinó por qué ese modo no inyectaba nada.
- **La etiqueta `defer` del plan original** (`<script defer …>`) no se usó: el *snippet* oficial es `type='module'` (los módulos se ejecutan diferidos) y el desarrollador pidió copiarlo sin cambios.
- **`.static` en el CSS:** Tailwind lee `static` de `static.cloudflareinsights.com` como clase y genera `.static{position:static}`. La causa es probable (la única regla nueva coincide con el único cambio de contenido; no se aisló con una prueba). El SHA-256 que la 02-05 debe comparar pasa a `415e474d…`; el publicado hoy sigue siendo `e681b79f…`. Alternativa no aplicada: `blocklist` en `tailwind.config.js` (consulta previa).
- **Galería sin pie:** `galeria.html` no tiene `<footer>`; el *snippet* va tras `</main>`, también al final del `<body>`.

## No se pudo verificar

- Que el *beacon* funcione y registre visitas: en local está bloqueado por `--allowed-origins` y el panel no es accesible para el agente.
- Qué *beacon* prevalece durante el traslape y si ambos sitios registran la misma visita: depende de la fusión y del panel.
- La relación entre el token `14df16cd…ffda` del HTML publicado y el sitio de Pages es una inferencia (comentario del *beacon* y datos del panel que entregó el desarrollador).
- No se tomaron capturas en modo oscuro ni se recorrió el sitio con teclado: el cambio no toca estilos ni estructura visible, y se revisó solo la consola a tres anchos.

## Revisión manual del desarrollador

- Abrir en el panel el sitio `nataliamartinez.cl` y revisar su *hostname* configurado (afecta a un subdominio de prueba en la 02-05) y que sigue en «JS Snippet».
- Confirmar que el texto de la RDA-013 refleja lo que quiso decir sobre las opciones descartadas: A1, A2 y B1 las describí yo a partir de sus motivos.

## Decisiones tomadas

- B2, snippet manual con el token del sitio `nataliamartinez.cl`: [RDA-013](../../../00_producto/decisiones.md). Se marcó `Aceptada` porque es una decisión del desarrollador; si prefiere dejarla en `Propuesta` hasta que rija (como la RDA-012), se cambia la fila.
- El *snippet* manual mide también a visitantes de la UE, que el modo anterior excluía (indicado por el desarrollador).
- La verificación de datos en el sitio `nataliamartinez.cl` pasa a la 02-05, salvo que el panel ya los muestre.

## Pendientes y riesgos

- Traslape de dos *beacons* por página desde la fusión hasta el DNS (02-05). No es un defecto; se mide con `curl` tras la fusión.
- Un hueco de registro aparece si el DNS cambia antes de fusionar esta iteración.
- Si el sitio `nataliamartinez.cl` vuelve a «Automatic setup», el *beacon* se duplicaría tras el DNS.
- La clase `.static` seguirá apareciendo en cada compilación mientras la URL del *beacon* esté en el HTML.

## Despliegue

Nada publicado: la fusión la hace el desarrollador. Pasos para la 02-05 con Web Analytics (RDA-013):

| Momento | Paso | Quién | Verificación |
| :------ | :--- | :---- | :----------- |
| Tras fusionar la 02-04 | Medir el HTML publicado (se esperan dos *beacons* por página: Pages y manual) | Agente | `curl` + `grep -o 'beacon.min.js' \| wc -l` en las cinco páginas, en `bitacora-02-04-produccion.md` |
| Antes del paso 2 de la 02-05 | Una visita a `https://nataliamartinez.cl/zz-prueba-dominio` (Pages responde el inicio) y revisar en Page views de **ambos** sitios dónde aparece | Desarrollador | Captura de las rutas del panel, sin datos personales |
| Pasos 2 y 3 | Quitar el dominio de Pages y desplegar con `routes`; sin paso de Web Analytics en el panel | Desarrollador | Hora de inicio y término de la interrupción |
| Justo después del paso 3 | Contar el *beacon* en el HTML publicado: 1 por página, con el token `c03f3b12…4667` y sin `14df16cd…ffda` | Agente | `curl` + `grep -o` |
| Día siguiente | Page views del sitio `nataliamartinez.cl` con visita a una página real; `/zz-prueba-dominio` no debería aparecer (el Worker responde `404` sin cuerpo según `wrangler dev`) | Desarrollador | Evidencia del desarrollador de la 02-05 |

Reversión de esta iteración: quitar el *snippet* de las cinco páginas (no hay nada que tocar en el panel salvo volver el sitio a «Automatic setup», lo que reintroduciría la inyección automática).

## Revisión

- **Resultado frente al objetivo:** el *beacon* está versionado en las cinco páginas con el token decidido y verificado en local; el efecto real en producción queda por medir tras la fusión.
- **Qué aprendimos:** la 02-01 dio por cierto que había un solo sitio de Web Analytics sin comprobar la lista de sitios del panel; la lista completa cambió la decisión. Un token público en una URL puede alterar el CSS compilado por una palabra suelta (`static`).
- **Qué cambia para lo que sigue:** la 02-05 incorpora la verificación previa del Worker, la interrupción del corte, la decisión de `www` y las pruebas de Web Analytics; la 02-06 compara contra una línea base que ya incluye el *beacon*; el SHA-256 esperado del CSS cambia a `415e474d…`.

## Commit sugerido

`Épica 02 - Iteración 02-04: versiona el beacon de Web Analytics con el token de nataliamartinez.cl en las cinco páginas (RDA-013), propone P-012 y ajusta la 02-05 con el corte y la prueba de visitas`
