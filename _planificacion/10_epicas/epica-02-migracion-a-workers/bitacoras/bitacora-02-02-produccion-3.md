# Bitácora 02-02 · Sitio publicable en la carpeta `public/` (verificación en producción, diagnóstico de las copias)

- **Fecha:** 2026-12-11
- **Agente:** Claude Code · Claude Sonnet 5.5
- **Rama:** main (solo observación; `main` en `d6c5ef1`)
- **Estado final:** En revisión (la iteración no se cierra)

## Resumen

Se diagnostica, solo con lectura, por qué `/AGENTS.md` y otros cinco documentos internos siguen respondiendo su contenido real en `https://nataliamartinez.cl` después de la purga. **La hipótesis de la caché de zona queda descartada:** la purga fue exitosa y las copias siguen, con el mismo `ETag` y una antigüedad que sigue corriendo. Lo que se mide apunta a una capa distinta de la caché de zona, cuyo mecanismo no se pudo identificar. No se hizo ni se aplica ningún cambio en Cloudflare; las opciones están al final, para que el desarrollador decida.

**Nota de corrección sobre las bitácoras anteriores** (no se editan):
- [bitacora-02-02-produccion.md](bitacora-02-02-produccion.md) y [bitacora-02-02-produccion-2.md](bitacora-02-02-produccion-2.md) atribuyen las copias a «una copia en caché» y tratan `cf-cache-status: DYNAMIC` como una señal poco útil. Con la purga exitosa, la hipótesis de la caché de zona queda descartada y `DYNAMIC` coincide con que no es la zona quien sirve esas copias.
- Sus estimaciones de la hora de almacenamiento (01:51 UTC) y del vencimiento (01:50 y 01:51 UTC del 2026-12-18) usaron mi reloj local, que va unos 98 s adelantado. Los valores corregidos con el reloj del servidor están en la sección «Vencimiento».

## Datos aportados por el desarrollador (no medidos por el agente)

- Audit Log de Cloudflare: `purge_cache`, `success`, zona `nataliamartinez.cl`, 2026-12-11 14:29:44 en Santiago, es decir 17:29:44 UTC (suponiendo UTC−3).
- Su `curl -sI https://nataliamartinez.cl/AGENTS.md` a las 17:47 GMT: `200`, `text/markdown`, `Content-Length: 32`, `cf-cache-status: DYNAMIC`, `Age: 57481`, `Cache-Control: public, s-maxage=604800`, `ETag: "636033a9…"`, `x-robots-tag: noindex`.

## Verificación

Medido entre las 17:50:42 y las 17:51:45 UTC (reloj del servidor) con `curl` 8.10.1. Todas las peticiones con `-o /dev/null`: ningún cuerpo se guardó ni se pegó.

**1. `/AGENTS.md`** (`ccs` = `cf-cache-status`)

| Petición | Código | Tamaño | `Content-Length` | `Age` | `ETag` | Otros |
| :------- | :----- | :----- | :--------------- | :---- | :----- | :---- |
| dominio, `HEAD` | `200` `text/markdown` | 0 B | **32** | 57 656 | `"636033a9…"` | `ccs` `DYNAMIC`, `x-robots-tag: noindex`, `s-maxage=604800` |
| dominio, `GET` | `200` `text/markdown` | **23 768 B** | 23 768 | 57 657 | igual | igual |
| dominio `?cb=`, `HEAD` y `GET` | `200` `text/html` | 25 170 B | — | — | — | `max-age=0, must-revalidate`; el inicio |
| `pages.dev`, `HEAD` y `GET` (sin y con `?cb=`) | `200` `text/html` | 24 930 B | — | — | — | sin `ccs`; el inicio |
| dominio, `GET` con `Cache-Control: no-cache` | `200` `text/markdown` | 23 768 B | 23 768 | 57 666 | igual | misma copia: la cabecera no la saltó |
| dominio, `GET` con `If-None-Match: "636033a9…"` | **`304`** | 0 B | — | — | — | `ccs` `DYNAMIC` |

**2. `/.mcp.json`:** mismo patrón. `HEAD` con `Content-Length: 32`; `GET` `200` `application/json` de **445 B**; `Age` 57 667 y 57 668 (`ETag` `"00dd1fcc…"`); `no-cache` devuelve la misma copia (`Age` 57 676); `If-None-Match` da `304`; con `?cb=` y en `pages.dev`, el inicio.

**3. La diferencia entre 32 B y 23 768 B**
- El `HEAD` anuncia `Content-Length: 32` y el `GET` entrega 23 768 B con `Content-Length: 23 768`. En `/.mcp.json` el `HEAD` también anuncia 32 y el `GET` entrega 445 B. Los seis documentos dan 32 en el `HEAD`, tengan 23 768, 5 184, 650, 22 761, 10 089 o 445 B.
- Control con las respuestas normales del dominio (`/static/css/output/tailwind.css`, `index.js`, `favicon.svg`, `/static/css/input/styles.css`): el `Content-Length` del `HEAD` coincide con el del `GET` (31 886, 1 101, 1 418 y 15 787 B).
- Los 6 `ETag` miden 32 caracteres. La coincidencia con el 32 es total (6 de 6), pero no es una prueba: es una **hipótesis** de que el `HEAD` informa el largo de un valor interno de 32 caracteres y no el del archivo.
- `x-robots-tag: noindex` aparece **solo** en las seis respuestas con `Age`. No está en `/`, `/galeria`, el CSS, el JS, el SVG ni `styles.css`, ni en las respuestas con `?cb=`.

**4. Cuerpos de 64 B o menos:** ninguna respuesta con cuerpo pesó 64 B o menos (la menor fue de 445 B); los `HEAD` y los `304` no traen cuerpo. No hay cuerpo que mostrar.

**5. Reloj:** hora local 17:52:45 frente al `Date` del servidor 17:51:07 (con latencia de menos de 2 s): mi reloj local va unos 98 s adelantado. Todos los cálculos usan el `Date` del servidor.

**6. Rutas de la raíz sin copia** (medición de la segunda bitácora): `/DESIGN.md`, `/tailwind.config.js`, `/postcss.config.js`, `/pnpm-lock.yaml`, `/.gitignore`, `/_planificacion/00_producto/registro-pendientes.md` y `/.claude/hooks/documentos-permitidos.md` responden el inicio y no traen `Age`. Entre las rutas de la raíz medidas, solo tienen copia las seis que se pidieron en la 02-01 (las siete rutas de este muestreo no figuran entre las de la bitácora 02-01).

## Vencimiento del `s-maxage`

- **Medido:** `Date` del servidor 17:50:43 GMT y `Age` 57 657 en `/AGENTS.md`; `Cache-Control: public, s-maxage=604800`. En `/.mcp.json`, `Date` 17:50:57 y `Age` 57 668. La purga fue a las 17:29:44 UTC, cuando la copia tenía unos 56 398 s.
- **Calculado:** hora de almacenamiento = `Date` − `Age` = **01:49:46 UTC del 2026-12-11** (`/AGENTS.md`) y 01:49:49 (`/.mcp.json`): las seis copias se guardaron en un lapso de pocos segundos. Eso es las 22:49:46 del 2026-12-10 en Chile (suponiendo UTC−3). El dato del desarrollador (`Age` 57 481 a las 17:47 GMT, con la hora redondeada al minuto) es compatible con esa hora: da entre 01:48:59 y 01:49:58 UTC.
- **Vencimiento = almacenamiento + 604 800 s = 01:49:46 UTC del 2026-12-18** (22:49:46 del 17 en Chile). Faltan unos 547 143 s, es decir 6 días, 7 horas y 59 minutos contados desde las 17:50:43 UTC.
- **Supuesto, no medido:** que `Age` cuenta desde el almacenamiento original y no se reinicia (las lecturas lo muestran creciendo 1 s por segundo); que la capa que la guarda respeta `s-maxage`; y que nada la renueva ni la reemplaza antes. Si alguno falla, la fecha no vale.

## Conclusión

**Medido**
- La purga se ejecutó con éxito a las 17:29:44 UTC y las seis copias siguieron: mismo `ETag`, `Age` continuo, hora de almacenamiento constante.
- Las seis copias tienen `cf-cache-status: DYNAMIC`, `x-robots-tag: noindex` y `s-maxage=604800`, tres rasgos que no tiene ninguna respuesta normal del dominio.
- Su `HEAD` no concuerda con su `GET` (32 B frente a 23 768 B, 445 B, etc.); en las respuestas normales sí concuerda.
- Ignoran `Cache-Control: no-cache` de la petición y responden `304` a `If-None-Match`.
- Existen solo para los seis archivos que se pidieron en la 02-01; las siete rutas de la raíz que no figuran entre las pedidas entonces devuelven el inicio.
- El despliegue vigente sirve bien: `pages.dev` y el dominio con `?cb=` devuelven el inicio.
- La 02-01 midió el código, el tipo y el tamaño de esos archivos (22:49 a 22:53 del 2026-12-10, hora de Chile), pero no registró sus cabeceras.

**Hipótesis (sin probar)**
- H1. Las copias las guarda una capa distinta de la caché de zona, que no atendió `purge_cache`, sin importar qué despliegue esté activo. Es la que mejor explica la purga exitosa, `DYNAMIC`, el `HEAD` anómalo y el `noindex`. No sé cuál es esa capa.
- H2. Las copias se crearon con las peticiones de la 02-01 (la hora de almacenamiento coincide con esa ventana y solo existen para los seis archivos pedidos). La coincidencia de hora es medida; la causa es una hipótesis: sin las cabeceras de esa fecha no puedo mostrar qué se guardó ni con qué.
- H3. El `HEAD` informa el largo de un valor interno de 32 caracteres. Solo se apoya en 6 de 6 coincidencias.

## Opciones para decidir (ninguna aplicada)

| Opción | Efecto | Riesgo o límite |
| :----- | :----- | :-------------- |
| Esperar el vencimiento | Si se cumplen los supuestos, las copias vencen el 2026-12-18 a las 01:49:46 UTC | Los seis archivos siguen legibles unos 6 días y 8 horas más; la fecha depende de los supuestos de arriba y no está verificada |
| Redespliegue de Pages | Nuevo despliegue de `main` | Ya hubo un despliegue exitoso después de crearse las copias y no las retiró (H1 dice que no dependen del despliegue); es probable que no cambie nada |
| Regla de seguridad temporal de la zona sobre esas seis rutas exactas (por ejemplo bloquearlas o redirigirlas) | Efecto inmediato en el dominio, si la zona evalúa la regla antes de llegar a esa capa; no lo probé | Hay que retirarla después; una expresión mal escrita puede alcanzar rutas legítimas; no borra las copias |
| Caso con el soporte de Cloudflare, con los `CF-RAY`, los `ETag` y la hora de almacenamiento de esta bitácora | Un diagnóstico del mecanismo, que yo no puedo obtener | Tiempo de respuesta; no corrige nada por sí solo |
| Purga por URL de las seis rutas | Es el mismo tipo de operación que ya se ejecutó con éxito sin retirarlas | Es poco probable que difiera del resultado de «Purge Everything» |

## No se pudo verificar

- Qué capa guarda las copias y por qué ignora la purga.
- Si el `HEAD` con 32 B tiene relación con el largo del `ETag`.
- Si cualquiera de las opciones cambia el resultado: ninguna se probó.
- Las cabeceras de esos archivos al momento de la 02-01.

## Criterios de aceptación

- [ ] Los seis documentos internos no responden con su contenido real en `nataliamartinez.cl`: **no se cumple**, sin cambios.

## Revisión

- **Resultado frente al objetivo:** el diagnóstico descarta la caché de zona y deja un mecanismo sin identificar; el sitio sigue sin problemas de funcionamiento.
- **Qué aprendimos:** (1) comparar el reloj local con el `Date` del servidor antes de calcular horas con `Age` (el mío iba 98 s adelantado); (2) el control con las respuestas normales fue lo que aisló las señales (`HEAD` incoherente y `noindex`); (3) descartar una hipótesis requiere un dato que la contradiga, como el éxito de la purga, y no solo la rareza de `DYNAMIC`.
- **Qué cambia para lo que sigue:** la 02-02 se queda `En revisión`; la 02-03 espera. Si la 02-05 verifica documentos internos, además de medir con y sin parámetro debe comparar `HEAD` y `GET`.

## Commit sugerido

`Épica 02 - Iteración 02-02: registra el diagnóstico de las seis copias en producción (purga exitosa, caché de zona descartada, vencimiento estimado) y corrige el registro; sigue En revisión`
