# Iteración 02-05 · Despliegue en Workers y cambio de DNS

- **Épica:** 02 · Migración a Cloudflare Workers y Web Analytics
- **Estado:** Pendiente
- **Rama sugerida:** iteracion/02-05-despliegue-workers-y-dns
- **Depende de:** 02-03, 02-04
- **Especificación:** —
- **Reglas de negocio:** —
- **RDA relacionadas:** RDA-003 (queda reemplazada), RDA de la 02-03 (se acepta), RDA de la 02-04
- **Hallazgos que cierra:** AUD-01-010

## Objetivo

Que `https://nataliamartinez.cl` se sirva desde el Worker de la 02-03, con las mismas rutas, redirecciones y scripts que hoy, y con `pages.dev` y `*.workers.dev` en el comportamiento decidido. El despliegue y el DNS los ejecuta el desarrollador; el agente prepara y verifica.

## Punto de partida

- `wrangler.jsonc` validado en local y con `--dry-run` (02-03), sin `routes`.
- Versión de `wrangler` elegida en la 02-03: `4.172.1`, que exige Node ≥ 22.12.0 y es compatible con el build de Pages (Node 22.13.0). La `4.173.1` exige Node ≥ 22.19.0. La `compatibility_date` `2026-12-07` de `wrangler.jsonc` es una **inferencia** del número de `workerd` y no una comprobación: se confirma o se corrige con la primera salida de `wrangler` de esta iteración.
- Referencia de la 02-03 (`bitacora-02-03-produccion.md`, sección 7), solo para comparar: `/index` y `/index/` dan `308` a `/` en Pages; `/galeria.html/` y `/Galeria` dan `200` con el inicio. En `wrangler dev`: `307`, `307`, `404` y `404`.
- Web Analytics decidido y, si corresponde, versionado (02-04), con los pasos para el panel escritos en `bitacora-02-04.md`. La 02-04 debe estar `Terminada` antes del paso 2 del plan: el *beacon* lo inyecta el proyecto de Pages y desaparece al quitarle el dominio (bitácora 02-01).
- Línea base §1.1 y `bitacora-02-01.md`: códigos actuales de `www`, `http://`, `pages.dev`, de los `.html`, de `/index.html` y de la barra final.
- Reglas de la zona que hoy actúan sobre el sitio (bitácora 02-01): Always Use HTTPS, «Redirect from WWW to root» (`301`, conserva ruta y query), Browser Cache TTL de 4 h (`max-age=14400` en los recursos), Email Address Obfuscation y HSTS deshabilitado. Se espera que sigan actuando con el Worker mientras el dominio siga proxied, pero no se da por hecho: se comprueba.
- `www.nataliamartinez.cl` también es hoy dominio del proyecto de Pages; su destino en el Worker lo decide el desarrollador (registro, sección 5).

## Alcance y entregables

- `routes` con `custom_domain` en `wrangler.jsonc` para `nataliamartinez.cl` y, si el desarrollador lo decide, `www.nataliamartinez.cl`.
- Despliegue del Worker y cambio de dominio, hechos por el desarrollador.
- Verificación en producción de rutas, dominios, recursos, consola y *beacon*, en `bitacora-02-05.md`.
- RDA de la 02-03 en `Aceptada`; RDA-003 en «Reemplazada por RDA-XXX», con una línea que remite a la nueva.

## Plan técnico

- **Orden para no dejar el sitio caído:**
  1. Desplegar el Worker sin dominio y comprobar el despliegue en el panel.
  2. Con la 02-04 `Terminada`, quitar `nataliamartinez.cl` y `www.nataliamartinez.cl` de los dominios personalizados del proyecto de Pages (un hostname no puede estar en Pages y en un Worker a la vez). Si `www` no pasa al Worker, comprobar antes que su registro DNS proxied sigue existiendo: sin él, la regla de la zona no actúa y `www` deja de responder.
  3. Desplegar con `routes`, para que el Worker tome el dominio.
  4. Aplicar los pasos de Web Analytics de la 02-04 en el momento que indique su bitácora.
  El tiempo entre los pasos 2 y 3 es una caída breve: conviene hacerlo en un horario de pocas visitas y medir de inmediato.
- **Reversión:** mientras no se verifique esta iteración, el proyecto de Pages **no se borra**. Para volver atrás, se quita el dominio del Worker y se vuelve a agregar al proyecto de Pages.
- **`pages.dev`:** se aplica al final, después de verificar, según la decisión del desarrollador: borrar o desconectar el proyecto de Pages (deja de servir el sitio) o mantenerlo con una redirección al canónico.
- **`*.workers.dev`:** desactivado por `workers_dev: false` (02-03); se comprueba con su código HTTP.
- **Mecanismo de despliegue:** manual desde el equipo del desarrollador (`pnpm dlx wrangler@4.172.1 deploy`) o Workers Builds conectado al repositorio. Con Workers Builds, el comando de despliegue no puede ser `npx wrangler deploy` (falla por `devEngines`): se usa `pnpm dlx wrangler@4.172.1 deploy`. Decide el desarrollador. Con Workers Builds, el Node del build debe ser ≥ 22.12.0 (exigencia de `wrangler@4.172.1`); el de Pages, 22.13.0, la cumple.
- **Regla de medición de los seis documentos internos** (`/AGENTS.md`, `/README.md`, `/package.json`, `/_planificacion/README.md`, `/.claude/settings.json` y `/.mcp.json`), por el riesgo aceptado en la 02-02 (criterio (b)): (1) medir solo **después** del cambio de dominio y no consultar esas rutas en el dominio antes: pedir una ruta pública antes de retirarla puede dejar una copia (H2, hipótesis sin probar; [bitácora 02-02-produccion-3](bitacoras/bitacora-02-02-produccion-3.md)); (2) medir cada una con `HEAD` y `GET`, sin parámetro y con `?cb=<aleatorio>`, y registrar código, `content-type`, tamaño, `Age`, `ETag` y `x-robots-tag`; (3) comparar el `Date` del servidor con el reloj local antes de calcular horas con `Age`; (4) pasa si ninguna devuelve su contenido real (código, `content-type` y cuerpo); si alguna sigue real, anotar su `Age`, su hora de almacenamiento (`Date` − `Age`) y compararla con la de las copias de la 02-02 (2026-12-11 01:49:46 UTC); (5) si esta iteración se ejecuta después del 2026-12-18 01:49:46 UTC, la misma medición comprueba también el vencimiento del `s-maxage`.

## Tareas

1. Con consulta previa, agrega `routes` con `custom_domain: true` a `wrangler.jsonc` para `nataliamartinez.cl` y, si el desarrollador lo decidió, `www.nataliamartinez.cl`.
2. Completa «Evidencia del desarrollador» con los pasos de despliegue y DNS en el orden del plan técnico, y espera la respuesta. Pide también que el desarrollador pegue las primeras líneas de la primera salida de `wrangler` de esta iteración, para confirmar o corregir la `compatibility_date` `2026-12-07`.
3. Mide con `curl` las cinco URL limpias (`200`), sus `.html`, `/index.html` y `/galeria/` (redirección a la URL limpia con el código decidido en la 02-03), una ruta inexistente y, **solo después del cambio de dominio**, los seis documentos internos con la regla de medición del plan técnico. Mide también `/index`, `/index/`, `/galeria.html/` y `/Galeria` y compáralos con la referencia de Pages de `bitacora-02-03-produccion.md` (sección 7).
4. Mide con `curl` las reglas de la zona: `https://www.nataliamartinez.cl/`, `http://nataliamartinez.cl/`, `http://www.nataliamartinez.cl/`, `https://www.nataliamartinez.cl/galeria.html` y `https://www.nataliamartinez.cl/clases?x=1` (código, destino y saltos con `-L -w '%{num_redirects}'`); `curl -sI` de `/` y de `tailwind.css`, `index.js`, `favicon.svg` y `og-imagen.jpg` (`cache-control` y `strict-transport-security`); y `https://natalia-martinez.pages.dev/` y el subdominio `*.workers.dev` del Worker.
5. Compara el SHA-256 de `tailwind.css` y de los 9 módulos JS publicados con los del repositorio.
6. Con `curl`, cuenta el *beacon* en el HTML publicado de las cinco páginas (1 por página) y `email-decode.min.js` en `/` y `/contacto` (1 en cada una). Con Playwright (390 × 844, sin `filename`), lee la consola de las cinco páginas y revisa que el correo de contacto se vea completo.
7. Pasa la RDA de la 02-03 a `Aceptada` y RDA-003 a reemplazada; escribe la bitácora y actualiza el registro y la línea base §1.1 con los códigos nuevos.

## Tareas del desarrollador

1. Decidir el mecanismo de despliegue y el comportamiento de `pages.dev`.
2. Ejecutar el despliegue y el cambio de dominio en el orden del plan técnico.
3. Aplicar los pasos de Web Analytics de la 02-04.
4. Al día siguiente, revisar en el panel que Web Analytics registra visitas después del cambio.
5. Después de la verificación del agente, aplicar la decisión sobre `pages.dev`.

## Criterios de aceptación

- [ ] El dominio `nataliamartinez.cl` está asignado al Worker y el despliegue corresponde al commit de `main` (evidencia del desarrollador).
- [ ] Las cinco URL limpias responden `200` y sus `.html` responden `308` a la URL limpia (`curl`, cinco páginas). Si el código difiere, aplica lo decidido en la 02-03.
- [ ] `/index.html` redirige a `/` y `/galeria/` a `/galeria`, con el código decidido en la 02-03 (`curl -w '%{http_code} %{redirect_url}'`). Motivo: hoy los dos responden `308` (bitácora 02-01).
- [ ] Always Use HTTPS sigue vigente: `http://nataliamartinez.cl/` responde `301` a `https://nataliamartinez.cl/` (`curl`).
- [ ] La regla `www` sigue vigente con ruta y query: `https://www.nataliamartinez.cl/` responde `301` a `https://nataliamartinez.cl/`, `https://www.nataliamartinez.cl/clases?x=1` a `https://nataliamartinez.cl/clases?x=1`, y `http://www.nataliamartinez.cl/` termina en el canónico con `200` (`curl -L`, saltos comparados con la bitácora 02-01, tabla 4).
- [ ] `tailwind.css`, `index.js`, `favicon.svg` y `og-imagen.jpg` envían `max-age=14400` (Browser Cache TTL de la zona), y ninguna respuesta envía `strict-transport-security`, igual que hoy (`curl -sI`). Si cambia, se registra y decide el desarrollador.
- [ ] `nosniff` y `referrer-policy` llegan una sola vez en `/`, en `tailwind.css` y en un recurso de `static/`, y no llegan `Access-Control-Allow-Origin` ni `Link` (decisión de la 02-03). Referencia en Pages tras la 02-03: una línea de cada cabecera, `Access-Control-Allow-Origin: *` presente y `Link` ausente (`bitacora-02-03-produccion.md`).
- [ ] `/index`, `/index/`, `/galeria.html/` y `/Galeria` medidos en el Worker (código, destino, `content-type` y tamaño) y comparados con la referencia de Pages (`/index` y `/index/`: `308` a `/`; `/galeria.html/` y `/Galeria`: `200` con el inicio de 25 170 B) y con `wrangler dev` de la 02-03 (`307`, `307`, `404`, `404`). Las diferencias se registran y las decide el desarrollador; no son un fallo por sí solas.
- [ ] La `compatibility_date` `2026-12-07`, inferida en la 02-03, se confirma o se corrige con la primera salida de `wrangler` de esta iteración (si la ajusta o advierte, se anota y se corrige en `wrangler.jsonc` con consulta previa).
- [ ] `email-decode.min.js` aparece en el HTML publicado de `/` y `/contacto` (`curl` + `grep -c`), como hoy por la ofuscación de correos de la zona.
- [ ] `*.workers.dev` del Worker no sirve el sitio: responde un código distinto de `200`, o `301`/`308` al canónico (`curl`).
- [ ] `https://natalia-martinez.pages.dev/` tiene el comportamiento decidido (no sirve el sitio o redirige al canónico), comprobado con su código HTTP después de la tarea del desarrollador 5.
- [ ] Los seis documentos internos no devuelven su contenido real, medidos con la regla de medición del plan técnico (cierra el criterio (b) y el riesgo aceptado de la 02-02, con el vencimiento del 2026-12-18 si corresponde); y `tailwind.css` y los 9 módulos JS publicados tienen el mismo SHA-256 que el repositorio.
- [ ] Consola de las cinco páginas sin errores propios del sitio (solo el *beacon* bloqueado por `--allowed-origins`, como en la línea base §1.3), y el *beacon* aparece exactamente una vez en el HTML de cada página.
- [ ] Web Analytics registra visitas después del cambio de dominio (evidencia del desarrollador, panel).

## Riesgos

- Caída breve entre quitar el dominio de Pages y asignarlo al Worker: se mide de inmediato y se revierte como dice el plan.
- Las reglas de la zona (Always Use HTTPS, `www`, caché de 4 h, ofuscación de correos) podrían no aplicarse igual a las respuestas del Worker. Si un criterio de zona falla, se registra con su medición y decide el desarrollador; el agente no cambia la zona.
- `www` puede dejar de responder si al quitarlo de Pages se borra su registro DNS y no pasa al Worker: se mitiga con el paso 2 del plan.
- Copias antiguas de los seis documentos internos en el dominio (riesgo aceptado por el desarrollador en la 02-02, criterio (b)): vencen el 2026-12-18 01:49:46 UTC según lo calculado, o con la migración, lo que ocurra primero; que la migración las retire es un supuesto sin verificar. Se mide solo después del cambio de dominio.
- Cabeceras que Pages agregaba por defecto pueden faltar en Workers: se comparan con el inventario 02-01 y con lo resuelto en la 02-03; lo que falte se propone, no se agrega en esta iteración.

## Despliegue

- Lo ejecuta solo el desarrollador (AGENTS.md §7), en el orden del plan técnico.
- Verificación después de publicar: tareas 3 a 6.
- Reversión: quitar el dominio del Worker y volver a asignarlo al proyecto de Pages, que se conserva hasta cerrar esta iteración.

## Fuera de alcance

- Medir rendimiento contra la línea base (02-06).
- Cambios de contenido o diseño.

## Datos requeridos

### Del cliente

- Ninguno.

### Del desarrollador

- Mecanismo de despliegue (PENDIENTE_DESARROLLADOR).
- Comportamiento de `pages.dev` (PENDIENTE_DESARROLLADOR).
- Destino de `www.nataliamartinez.cl`: `custom_domain` del Worker o registro DNS proxied solo para la regla de la zona (PENDIENTE_DESARROLLADOR).
- Subdominio `*.workers.dev` de la cuenta, para medirlo.

## Evidencia del desarrollador

Desplegar, configurar dominios y DNS, y ver el panel de Cloudflare son tareas que solo hace el desarrollador (AGENTS.md §7; decisión del 2026-12-10 para esta iteración). El agente completa fecha, hora y commit al ejecutar la iteración.

- **Fecha y hora de las pruebas:** AAAA-MM-DD HH:MM
- **Commit desplegado:** hash corto

### Qué intentó el agente

| Dato | Qué intentó | Por qué no pudo |
| :--- | :---------- | :-------------- |
| Despliegue y asignación de dominio | — | Prohibido para el agente (AGENTS.md §7); lo ejecuta el desarrollador por decisión de la épica |
| Visitas en Web Analytics | Contar el *beacon* en el HTML publicado | El HTML prueba que el script se carga, no que el panel registre visitas; el agente no tiene acceso al panel |

### Qué necesita del desarrollador

1. **Dato:** despliegue hecho, commit desplegado y dominio asignado al Worker · **Para qué criterio:** dominio asignado al Worker · **Cómo obtenerlo:** sigue el orden del plan técnico; luego, en Workers y Pages → el Worker → Settings → Domains & Routes, confirma que aparece `nataliamartinez.cl`, y anota la hora del cambio.
   - **Respuesta:**
2. **Dato:** visitas registradas en Web Analytics después de la hora del cambio · **Para qué criterio:** Web Analytics registra visitas · **Cómo obtenerlo:** Analytics & Logs → Web Analytics → sitio → filtra desde la hora del cambio y anota el número de visitas de página (sin datos personales).
   - **Respuesta:**
3. **Dato:** decisión sobre `pages.dev` aplicada · **Para qué criterio:** comportamiento de `pages.dev` · **Cómo obtenerlo:** aplica la opción elegida y avisa al agente para que mida su código HTTP.
   - **Respuesta:**
