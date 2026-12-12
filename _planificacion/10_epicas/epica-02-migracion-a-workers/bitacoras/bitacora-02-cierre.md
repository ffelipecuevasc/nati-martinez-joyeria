# Bitácora 02 (cierre) · Cierre de la Épica 02: Migración a Cloudflare Workers y Web Analytics

- **Fecha:** 2026-12-12
- **Agente:** Claude Code, Claude Sonnet 5.5
- **Rama:** `correccion/cierre-epica-02`
- **Estado final:** En revisión

> Es la única fuente de la revisión al cierre: la definición de la épica solo enlaza a este archivo. Las cifras de producción de este documento se midieron o se citan con su origen; lo que declaró el desarrollador y el agente no pudo ver (panel de Cloudflare, versiones del Worker) está marcado como declarado.

## Resumen

El sitio se sirve desde el Worker de recursos estáticos `natalia-martinez` en `https://nataliamartinez.cl` y `www`, con la configuración versionada en el repositorio (`wrangler.jsonc`, `public/_headers`, `public/_redirects`), las URL limpias con sus redirecciones `308`, el *snippet* manual de Web Analytics en las cinco páginas y despliegue automático desde `main` con Workers Builds (RDA-012, RDA-013, RDA-014). El criterio de término se cumple **con excepciones que el desarrollador aceptó y que se registran abajo sin suavizarlas**: un aumento de peso de 0,15 % a 0,38 % en tres páginas de causa no atribuible, Web Analytics cerrado solo con evidencia indirecta y el proyecto de Pages borrado antes del corte, sin reversión posible. Además, Lighthouse quedó no concluyente en todas las métricas, la ofuscación de correos no actúa y la caché de 4 h no se restituyó.

## Iteraciones de la épica

| Iteración | Nombre | Estado | Bitácoras |
| :-------- | :----- | :----- | :-------- |
| 02-01 | Inventario de la configuración actual de Cloudflare Pages | Terminada | [bitacora-02-01](bitacora-02-01.md) |
| 02-02 | Sitio publicable en la carpeta `public/` | Terminada (con riesgo aceptado, ver abajo) | [bitacora-02-02](bitacora-02-02.md) · [correccion](bitacora-02-02-correccion.md) · [produccion](bitacora-02-02-produccion.md) · [produccion-2](bitacora-02-02-produccion-2.md) · [produccion-3](bitacora-02-02-produccion-3.md) |
| 02-03 | Configuración de Workers con recursos estáticos | Terminada | [bitacora-02-03](bitacora-02-03.md) · [produccion](bitacora-02-03-produccion.md) |
| 02-04 | Cloudflare Web Analytics decidido para la migración | Terminada | [bitacora-02-04](bitacora-02-04.md) · [produccion](bitacora-02-04-produccion.md) |
| 02-05 | Despliegue en Workers y cambio de DNS | Terminada (con excepciones) | [bitacora-02-05](bitacora-02-05.md) · [cierre](bitacora-02-05-cierre.md) · [cierre-2](bitacora-02-05-cierre-2.md) · [cierre-3](bitacora-02-05-cierre-3.md) · [cierre-4](bitacora-02-05-cierre-4.md) |
| 02-06 | Rendimiento en Workers contra la línea base | Terminada (con un criterio *incumplido aceptado*) | [bitacora-02-06](bitacora-02-06.md) · [decisiones](bitacora-02-06-decisiones.md) |

Las seis iteraciones están `Terminada` en el registro y fusionadas en `main` (último commit `1aa519a`, declarado por el desarrollador).

## Criterio de término

Verificación de cierre hecha el 2026-12-12 sobre `main` (`1aa519a`), sin `--resolve`, con `curl`; la consola y Lighthouse son de la 02-05 y la 02-06, sin cambios de código posteriores (`public/` no cambió desde `cce9c7b`).

| Criterio | Cómo se comprobó | Resultado |
| :------- | :--------------- | :-------- |
| El sitio responde desde Workers, con las cinco páginas y sus recursos sin errores (códigos y consola) | `curl`: `/`, `/galeria`, `/taller`, `/clases` y `/contacto` → `200`; SHA-256 de los 5 HTML y del CSS (`415e474d…`) igual a `git show HEAD:ruta` (y los 9 módulos JS, medidos en la 02-06); consola de las cinco páginas a 390 × 844 con solo el error `ERR_BLOCKED_BY_CLIENT` del *beacon*, que bloquea el filtro de Playwright, 0 advertencias (02-05 y 02-06) | Cumple |
| URL limpias: `/galeria` `200` y `/galeria.html` redirige con `308` | `curl`: `/galeria.html` → `308` a `https://nataliamartinez.cl/galeria`; las 9 reglas de `public/_redirects` en `308` (02-05) | Cumple. Rutas de borde fuera del criterio, **aceptadas por el desarrollador (2026-12-12)**: `/index` y `/index/` dan `307`; `/galeria.html/` y `/Galeria` dan `404` |
| Peso total y peticiones (Lighthouse) por página iguales o menores que §1.7 | 15 corridas de Lighthouse 12.8.2 (02-06), mediana de 3. Peticiones 29, 25, 24, 24 y 22 frente a 30, 25, 24, 24 y 23. Peso total: inicio −37 B, contacto −126 B; **galería +905 B, taller +988 B y clases +1 045 B** | Peticiones: cumple. **Peso: no cumple en galería, taller y clases** (+0,15 % a +0,38 %), con rangos [mín.–máx.] que no se tocan con los de §1.7. *Incumplido aceptado* por el desarrollador el 2026-12-12, sin destino. **La causa no es atribuible:** la hipótesis de las dos cabeceras de seguridad (996 B por página con 12 respuestas del mismo origen) es compatible en magnitud pero no concluyente y pudo ser casual, porque Pages ya enviaba `nosniff` y `referrer-policy` (bitácora 02-01); no hay línea base por petición; la compresión de cabeceras de HTTP/2 puede reducir esa cifra |
| Lighthouse 12.8.2 móvil, mediana de 3: ninguna métrica empeora | Puntaje, FCP, LCP, CLS, TBT y Speed Index por página contra §1.7 con la regla de rangos (02-06) | Cumple en el sentido de la regla: **las 30 comparaciones quedan no concluyentes** (rangos solapados o que se tocan). No se afirma mejora ni empeoramiento. 0 advertencias de CPU en 15 corridas |
| Web Analytics sigue registrando visitas después de la migración | Evidencia del desarrollador (panel) más medición del agente de que el *beacon* con el token del sitio `nataliamartinez.cl` está una vez por página tras el corte | **Cumplido por decisión del desarrollador, con evidencia indirecta.** No hay prueba de visitas posteriores al corte: el panel declarado muestra 5 Visits y 5 Page views sin `/contacto` ni `/zz-prueba-dominio`, el host `nataliamartinez.cl` y los PDF no tienen resolución horaria. Lo que sí consta: el mismo mecanismo contó una visita de prueba antes del corte ([bitácora 02-04 producción](bitacora-02-04-produccion.md), una sola visita). Revisar Page views queda como seguimiento sugerido, no bloqueante |
| `natalia-martinez.pages.dev` y `*.workers.dev` con su comportamiento decidido | `curl`: `pages.dev` no resuelve (`curl` sale con código 6); `natalia-martinez.felipe-cuevas.workers.dev` → `404`. Documentos internos (`/AGENTS.md`, `/README.md`, `/package.json`, `/_headers`, `/_redirects`) → `404` | Cumple el comportamiento. **Desviación de la regla común de la épica:** el proyecto de Pages se borró el 2026-12-11, **antes del corte**, y no hubo reversión posible; la regla decía que no se borrara hasta verificar la 02-05 |

### Otras excepciones del cierre, registradas sin cambio

- **Ofuscación de correos (`email-decode`) incumplida por causa externa:** la zona ya no la aplica al servir desde el Worker; el desarrollador decidió no hacer nada (correo `hola@nataliamartinez.cl` sigue `PENDIENTE_CLIENTE`: declara que nunca existió).
- **Caché `max-age=14400` no restituida:** los recursos llegan con `Cache-Control: public, max-age=0, must-revalidate`. El desarrollador eligió mantenerlo hasta la Épica 05 (hash e `immutable` en `/_astro/`); `public/_headers` no tiene regla de `Cache-Control`.
- **Riesgo aceptado de la 02-02 (criterio (b)):** seis documentos internos se sirvieron desde una copia de capa desconocida hasta el corte; tras el cambio de dominio responden `404` (24 pedidos, 02-05). Mecanismo de la copia sin identificar.
- **Cambios de comportamiento visibles aceptados:** una ruta inexistente responde `404` sin cuerpo (antes, el inicio con `200`); `Access-Control-Allow-Origin: *` y `Link` no se reproducen; el `Content-Type` de los `.js` pasa a `text/javascript; charset=utf-8`.
- **«Cache» de Settings → Runtime** se dejó en `Disabled`; su relación con Workers Cache es una suposición sin confirmar en la documentación (bitácora 02-06).

## Hallazgos abiertos

| Hallazgo | Severidad | Decisión |
| :------- | :-------- | :------- |
| AUD-01-010 | Baja | Cerrado el 2026-12-12 en la 02-05 (configuración versionada y verificada en producción) |
| Ningún otro hallazgo pertenece a la Épica 02 | — | AUD-01-001, 002 y 008 siguen abiertos en la Épica 03 y AUD-02-001 a 008 en la Épica 04; ninguno bloquea este cierre |

**Abiertos que no bloquean** (anotados, no resueltos aquí): *Preview builds* sigue habilitado con `npx wrangler preview` (no se ha probado en ramas; decisión pendiente del desarrollador, RDA-014); descripción del token de API de Workers Builds (pendiente del desarrollador); correo `hola@nataliamartinez.cl` (PENDIENTE_CLIENTE); P-014 y P-015 sin aplicar, más P-016 nueva; Épica 01 sin cerrar (auditoría pendiente); fecha del hito de migración a Workers en `producto.md` §7 (decisión del desarrollador).

## Decisiones del desarrollador registradas

- 2026-12-10: Pages compila con `pnpm run build`; se publica `public/`; `wrangler` solo lo ejecuta el desarrollador; la migración es una RDA que reemplaza a RDA-003.
- 2026-12-11: la 02-02 va antes de la Épica 04; el criterio de redirecciones sigue en `308` (`public/_redirects`, 9 reglas); Worker `natalia-martinez`, `workers_dev: false`, `404-page` sin crear `404.html`; `Access-Control-Allow-Origin` y `Link` descartados; `wrangler@4.172.1` y `compatibility_date` `2026-12-07`; riesgo aceptado de las copias antiguas de documentos internos.
- 2026-12-12: `www` como `custom_domain` junto al apex; Web Analytics con *snippet* manual y token del sitio `nataliamartinez.cl` (RDA-013, B2); Pages borrado antes del corte; Workers Builds desde `main` (RDA-014); `max-age=14400` incumplido, ofuscación sin acción y rutas de borde aceptadas; Web Analytics *cumplido por decisión*; peso total aceptado; opción A de caché; comentario de `compatibility_date` aplicado; 02-05 y 02-06 `Terminada` por orden explícita del desarrollador.

## Revisión al cierre

- **Resultado frente al criterio de término:** cumplido con las excepciones de la tabla y de «Otras excepciones». Ninguna se corrige ni se programa. Lo medido favorable: URL, redirecciones, cabeceras, recursos, SHA-256 y comportamiento de `pages.dev` y `workers.dev`. Lo no concluyente o incumplido: peso de tres páginas, Lighthouse (todas las métricas), prueba de visitas de Web Analytics tras el corte.
- **Qué aprendimos:**
  - Varias conductas que parecían de Pages eran de la zona o del proyecto, y hubo que medirlas antes de migrar (02-01); el orden del plan cambió en marcha (Pages borrado antes del corte, despliegue manual reemplazado por Workers Builds) y cada cambio quedó en una RDA o en una bitácora.
  - Una hipótesis puede coincidir en magnitud con lo observado y contradecirse con un registro anterior (las cabeceras y Pages): conviene releer el inventario antes de atribuir una causa.
  - §1.7 no guardó el desglose por petición, y por eso el aumento de peso no se pudo atribuir. Las mediciones futuras guardan el desglose (nota en la sección 6 del registro).
  - Los incidentes de proceso dejaron reglas propuestas: trabajar en `main` sin rama (P-013), el push a `main` que ahora despliega (P-014), y los criterios con cuatro estados (P-015). El registro quedó una vez sobrescrito por un commit de otra épica y se restauró.
  - El Chrome de Lighthouse y el de Playwright reciben `woff2` de distinto tamaño; la comparación con §1.7 solo vale con las URL de Playwright.
- **Qué cambia en el backlog o en las épicas siguientes:**
  - **Documentos protegidos:** `AGENTS.md` §1 («Dominio» sigue diciendo Pages y que `pages.dev` se resuelve en la Épica 02) y `README.md` (sitio `PENDIENTE_DESARROLLADOR`, «Cloudflare: el hosting» y «Cómo se publica» sin Workers ni despliegue desde `main`) quedaron desactualizados: [P-016](../../../00_producto/propuestas-documentos-protegidos.md). La sección 5 y la 7 de `AGENTS.md` ya están en P-014; sin cambios aquí.
  - **Medición vigente:** desde la 02-06 es la §1.8 de `linea-base-produccion.md` (producción en Workers); las épicas siguientes la comparan con ella, no con §1.7.
  - **Cada merge a `main` publica** (RDA-014): las iteraciones de las épicas siguientes llegan a producción al fusionarse, aunque estén a medias. *Preview builds* no está probado en ramas.
  - **Caché:** con `max-age=0, must-revalidate`, un cambio de CSS o JS se ve de inmediato al desplegar; la regla de caché larga espera a la Épica 05.
  - **Épica 05:** `assets.directory` pasa a `./dist` y el *build command* y la versión de Node de Workers Builds se revisan en la 05-01; la fila de caché de `/_astro/` sigue en «Decisiones por tomar».
  - Registro: las filas de la Épica 02 pasan a `registro-archivo.md` (se crea en este cierre, con las mismas tablas) y la épica queda en «Épicas cerradas».

## Propuesta de la épica siguiente

Recomendación del agente, **pendiente de aprobación del desarrollador**: planificar primero la **Épica 04 · Refinamiento visual**, que ya tiene sus ocho iteraciones escritas, empezando por la **06-01** (tipografía de rótulos), de la que depende la 04-01. Alternativas y revisión técnica del experto: en la entrega del chat de esta sesión. Hasta la aprobación no se cambia ningún archivo de iteración ni de la Épica 04, 05 o 06.

## Pendientes y riesgos

- Aprobación del desarrollador de la épica siguiente y de los ajustes propuestos a la Épica 04.
- Aplicar o descartar P-014, P-015 y P-016; la tabla de estado de `propuestas-documentos-protegidos.md` muestra `Pendiente` en P-004 a P-013 aunque su contenido parece aplicado (se comprobó P-008 en `.claude/settings.json`, P-009 en `DESIGN.md` y P-011 a P-013 en `AGENTS.md`); el desarrollador actualiza la tabla.
- El merge de esta rama dispara un build en Workers Builds; los cambios son solo de documentos, así que no cambia el contenido publicado.

## Commit sugerido

`Épica 2 - Cierre: cierra la Épica 02 con sus excepciones aceptadas, archiva sus filas, propone P-016 (dominio y hosting) y recomienda la Épica 04 como siguiente`
