# Bitácora 02-05 · Cierre 3: verificación tras el merge (Workers Builds)

- **Fecha:** 2026-12-12
- **Agente:** Claude Code (Sonnet 5.5)
- **Rama:** iteracion/02-05-despliegue-workers-y-dns (en `cce9c7b`, igual a `main` y `origin/main`)
- **Estado final:** En revisión (solo Web Analytics sigue abierto)

> Continúa [bitacora-02-05.md](bitacora-02-05.md), [bitacora-02-05-cierre.md](bitacora-02-05-cierre.md) y [bitacora-02-05-cierre-2.md](bitacora-02-05-cierre-2.md), que no se editan.

## Resumen

Tras el merge, el primer *build* de Workers Builds falló y el segundo desplegó. El agente verificó producción con `curl` sin `--resolve`, comparó SHA-256 con tres referencias y leyó la consola de las cinco páginas: todo coincide con lo esperado. Los «16 assets nuevos o modificados» del log los explica el fin de línea (CRLF en la copia local, LF en git y en la nube). RDA-014 pasa a `Aceptada`. Quedan abiertos Web Analytics (panel del desarrollador) y la decisión sobre *Preview builds*.

## Archivos creados o modificados

| Archivo | Cambio |
| :------ | :----- |
| `bitacoras/bitacora-02-05-cierre-3.md` | Nueva |
| `iteracion-02-05-despliegue-workers-y-dns.md` | Comando corregido, dos criterios a *(cumplido)*, tarea 8 hecha, respuestas de la evidencia, decisiones del cierre 3 |
| `iteracion-02-06-rendimiento-contra-linea-base.md` | Tarea 8 (comentario de `compatibility_date`) y riesgo del fin de línea |
| `00_producto/decisiones.md` | RDA-014 `Aceptada` y corregida |
| `00_producto/propuestas-documentos-protegidos.md` | P-014 corregida (`pnpm dlx`) |
| `00_producto/registro-pendientes.md` | Encabezado, fila de *Preview builds*, nota del backlog e historial |

`linea-base-produccion.md` no cambia: no cita los tamaños de HTML y las demás cifras son las ya registradas. No se tocó `wrangler.jsonc`, `.gitattributes` ni ningún fin de línea.

## Datos declarados por el desarrollador (logs y capturas del panel)

- Primer *build* en `main` (14:04, hora local): el *deploy command* configurado era `npx wrangler deploy`, sin versión (no el `npx wrangler@4.172.1 deploy` declarado antes). Falló con `EBADDEVENGINES`, no desplegó nada y producción siguió en `e36b7a33`.
- Segundo intento, solo con el comando cambiado a `pnpm dlx wrangler@4.172.1 deploy`: *build* `d7217cb1` sobre `main`, commit `cce9c7b`, inicio 17:40:29 UTC, deploy terminado 17:41:25 UTC (58 s). Corepack bajó `pnpm` 11.5.0, `pnpm run build` bien, `wrangler` 4.172.1, dos *custom domains* listados, versión `48a6eba2-6aa2-43dd-82ed-78b05b6481b5`, sin errores. El token existente bastó.
- El log dice «Found 16 new or modified static assets» (2 ya subidos). No figuran `tailwind.css` ni `og-imagen.jpg`.

## Verificación (agente, 2026-12-12 17:48 UTC)

**Git**
- `git branch --show-current` → `iteracion/02-05-despliegue-workers-y-dns`; `git status --short` sin cambios al empezar.
- `git branch -a --contains cce9c7b` y `--contains e16c891` → la rama, `main`, `origin/iteracion/02-05-…` y `origin/main`. `main` y `origin/main` → `cce9c7b`.

**`curl`, sin `--resolve`**
- `/`, `/galeria`, `/taller`, `/clases`, `/contacto` → `200`.
- `/index.html` → `308` a `https://nataliamartinez.cl/`; `galeria.html`, `taller.html`, `clases.html`, `contacto.html` → `308` a su URL limpia; `/galeria/` → `308` a `/galeria`.
- `http://nataliamartinez.cl/` → `301` a `https://nataliamartinez.cl/`; `https://www.nataliamartinez.cl/` → `301` a `https://nataliamartinez.cl/`; `https://www.…/clases?x=1` → `301` a `https://nataliamartinez.cl/clases?x=1` (con `-L`: `200`, 1 salto); `http://www.…/` → `301` a `https://www.…/` (con `-L`: `200`, 2 saltos); `https://www.…/galeria.html` → `301` a `https://nataliamartinez.cl/galeria.html`.
- Cabeceras de `/`, `tailwind.css`, `index.js`, `favicon.svg` y `og-imagen.jpg`: `x-content-type-options: nosniff` una vez, `referrer-policy: strict-origin-when-cross-origin` una vez, sin `access-control-allow-origin`, sin `link` y sin `strict-transport-security`; `cache-control: public, max-age=0, must-revalidate` en las cinco.
- `/AGENTS.md`, `/README.md`, `/package.json`, `/_planificacion/README.md`, `/.claude/settings.json` y `/.mcp.json` → `404`. `https://natalia-martinez.felipe-cuevas.workers.dev/` → `404`.
- *Beacon* en las cinco páginas: `beacon.min.js` = 1, `c03f3b12` = 1, `14df16cd` = 0.

**SHA-256 (8 primeros caracteres): copia de trabajo, `git show HEAD:ruta`, publicado**
- `tailwind.css`: `415e474d` en las tres (31 910 B) y `og-imagen.jpg`: `381e3b81` en las tres.
- Los 9 módulos JS, los 5 HTML, `styles.css` y `favicon.svg` (16 archivos): **git = publicado** en todos; la copia de trabajo difiere en todos.
- Ejemplos: `index.js` trabajo `049ffd34`, git y publicado `345cf97e`; `index.html` trabajo `da896ee5`, git y publicado `5707a179`.

**Fin de línea**
- `git ls-files --eol public`: los 16 archivos anteriores (más `_headers` y `_redirects`, que no se publican como asset) figuran `i/lf w/crlf`, sin atributo; `tailwind.css` es `i/none w/none` (minificado, sin saltos de línea) y `og-imagen.jpg` es binario.
- No existe `.gitattributes` (búsqueda con Glob). Los avisos «LF will be replaced by CRLF» de Git en esta sesión van en la misma línea.
- **No se pudo leer `core.autocrlf`:** `git config core.autocrlf` fue denegado por los permisos de la sesión y no se buscó otra vía. El valor lo confirma el desarrollador con `! git config core.autocrlf`.
- **Conclusión:** la referencia que coincide con lo publicado es `git show HEAD:ruta`. El fin de línea explica los 16 assets: son justo los 16 archivos de texto publicados que cambian entre CRLF y LF; `tailwind.css` y `og-imagen.jpg` no cambian y son los 2 «ya subidos». Que el despliegue manual anterior subía la copia local (CRLF) es consistente con las cifras (abajo), no se probó contra su salida.
- Efecto medido: los HTML publicados bajaron de tamaño al pasar de la copia CRLF a LF (inicio 25 341 → 24 940 B; `galeria` 15 152 → 14 900; `taller` 17 741 → 17 451; `clases` 22 841 → 22 489; `contacto` 11 444 → 11 234). Es contenido idéntico salvo saltos de línea.

**Consola (Playwright, 390 × 844, sin `filename`, solo `https://nataliamartinez.cl`)**
- Las cinco páginas (`/`, `galeria`, `taller`, `clases`, `contacto`): un solo mensaje cada una, `net::ERR_BLOCKED_BY_CLIENT` de `https://static.cloudflareinsights.com/beacon.min.js`. Sin errores propios.

## Criterios de aceptación

- [x] *(cumplido)* Commit en `main` y despliegue correspondiente: `e16c891` y `cce9c7b` en `main` y `origin/main`; versión `48a6eba2-…` del *build* `d7217cb1` (declarado).
- [x] *(cumplido)* Despliegue tras el merge: SHA-256, cabeceras y dominios medidos arriba.
- [ ] *(abierto)* Web Analytics registra visitas: lo confirma el desarrollador en Page views.

## Decisiones tomadas

- El comando de despliegue es `pnpm dlx wrangler@4.172.1 deploy`; `npx` falla (`AGENTS.md` §6). RDA-014 y P-014 corregidas.
- RDA-014 pasa a `Aceptada`: todas las comprobaciones pasaron.
- El diff del comentario de `compatibility_date` no se aplica: queda en la tarea 8 de la 02-06 para no provocar otro despliegue ahora.

## Pendientes y riesgos

- **Web Analytics:** abierto hasta que el desarrollador confirme Page views; entonces se propone `Terminada`.
- **Preview builds:** sigue habilitado con `npx wrangler preview`, que probablemente falle igual en ramas por `EBADDEVENGINES` (no probado). Decisión del desarrollador (fila nueva en «Decisiones por tomar»).
- **Descripción del token de API:** pendiente, tema del desarrollador.
- **`core.autocrlf`:** valor sin leer. Si el desarrollador quiere que la copia local coincida con lo desplegado, una opción es `.gitattributes` con `* text=auto eol=lf` y renormalizar; **no se hizo y no es necesario para producción**, que ahora la despliega la nube con LF. Se propondría con consulta previa.
- **Nota para futuras verificaciones:** compara contra `git show HEAD:ruta`, no contra la copia de trabajo, o el fin de línea parece una discrepancia.
- **02-06:** mide sobre contenido LF (HTML ~1,5 a 1,8 % más pequeño que el del despliegue manual).

## Revisión

- **Resultado frente al objetivo:** el sitio se sirve desde el Worker, desplegado por Workers Builds desde `main`, y lo publicado es exactamente el contenido de git. Solo falta confirmar las visitas en Web Analytics.
- **Qué aprendimos:** un dato declarado de memoria (el *deploy command*) no era el configurado: se corrigió con el log. Comparar con la copia de trabajo da falsos desajustes cuando el fin de línea difiere; la referencia es git. `npx` falla en la imagen de compilación igual que en local.
- **Qué cambia para lo que sigue:** la 02-06 mide sobre LF y aplica el comentario de `compatibility_date`; la decisión de *Preview builds* queda abierta.

## Commit sugerido

`Épica 02 - Iteración 02-05: verifica producción tras el merge (SHA-256 igual a git, consola limpia), corrige el comando a pnpm dlx y acepta RDA-014; solo queda abierto Web Analytics` (184 caracteres)
