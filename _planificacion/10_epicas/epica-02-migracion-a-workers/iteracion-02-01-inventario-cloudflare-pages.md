# Iteración 02-01 · Inventario de la configuración actual de Cloudflare Pages

- **Épica:** 02 · Migración a Cloudflare Workers y Web Analytics
- **Estado:** Pendiente
- **Rama sugerida:** iteracion/02-01-inventario-cloudflare-pages
- **Depende de:** 01-06 (última iteración de la Épica 01)
- **Especificación:** —
- **Reglas de negocio:** —
- **RDA relacionadas:** RDA-003
- **Hallazgos que cierra:** AUD-01-010 (parcial: lo documenta; se versiona en la 02-03)

## Objetivo

Dejar escrito, con mediciones y con la evidencia del panel, todo lo que Cloudflare Pages hace hoy por el sitio (compilación, rutas, cabeceras, redirecciones, scripts inyectados y dominios), para que la configuración de Workers lo reproduzca o lo cambie a propósito.

## Punto de partida

- Línea base 01-02 (§1.1): `www` y `http://` responden `301` al canónico; `natalia-martinez.pages.dev` responde `200` sin redirigir; `/galeria.html` responde `308` a `/galeria`.
- Línea base 01-02 (§1.2 y §1.3): Cloudflare inyecta `static.cloudflareinsights.com/beacon.min.js` en las cinco páginas y `cdn-cgi/.../email-decode.min.js` (611 B) en `/` y `/contacto`. Ninguno de los dos está en el repositorio.
- Decisión del desarrollador (2026-12-10): el proyecto de Pages ejecuta el comando de compilación `pnpm run build`. El directorio de salida no está documentado.
- `_headers`, `_redirects` y `wrangler.*` no existen en el repositorio: lo que haya de cabeceras o redirecciones vive en el panel (Pages o reglas de la zona).

## Alcance y entregables

- Una sección «Inventario de Cloudflare Pages» en la bitácora `bitacora-02-01.md` con: configuración de compilación, rutas (URL limpias, `.html`, página inexistente), cabeceras de respuesta, redirecciones de dominio, scripts inyectados y archivos del repositorio que hoy quedan publicados sin ser parte del sitio.
- La lista de lo que la configuración de Workers debe reproducir, cambiar o descartar, como entrada para la 02-02 y la 02-03.

## Plan técnico

- Todo lo medible desde fuera se mide con `curl` (Git Bash) sobre el canónico, con `-s -o /dev/null -w '%{http_code} %{redirect_url}'` para códigos y `-sI` para cabeceras. Sin Playwright salvo para confirmar scripts inyectados, y sin `filename`.
- Lo que solo se ve en el panel (directorio de salida, variables de entorno, integración de Web Analytics, reglas de redirección de la zona) lo entrega el desarrollador en «Evidencia del desarrollador»: el agente no tiene acceso al panel ni puede ejecutar `wrangler` (AGENTS.md §7).
- Sin cambios en el código ni en la configuración.

## Tareas

1. Mide con `curl` los códigos de `/`, `/galeria`, `/taller`, `/clases`, `/contacto` y de sus versiones `.html` (esperado según la línea base: `200` y `308` a la URL limpia). Agrega `/index.html` y `/galeria/` (barra final).
2. Mide la respuesta a una página inexistente (`/no-existe` y `/static/no-existe.css`): código y si devuelve el inicio, un `404.html` o una página de error de Cloudflare.
3. Guarda las cabeceras de respuesta (`curl -sI`) de `/`, de `tailwind.css`, de `index.js`, de `favicon.svg` y de `og-imagen.jpg`: `cache-control`, `content-type`, `etag`, cabeceras de seguridad y cualquier `x-` o `cf-` que no sea de diagnóstico.
4. Repite la tabla 1.1 de la línea base (`www`, `http://`, `pages.dev`) y registra la cadena de redirecciones completa (`-L -w '%{num_redirects}'`).
5. Comprueba si el despliegue publica archivos que no son parte del sitio: `curl` a `/AGENTS.md`, `/README.md`, `/package.json`, `/_planificacion/README.md`, `/.claude/settings.json`, `/.mcp.json` y `/static/css/input/styles.css`. Registra el código de cada uno; un `200` en los documentos internos se registra como hallazgo para la 02-02.
6. Confirma con `curl` sobre el HTML publicado de las cinco páginas dónde aparecen el *beacon* (`cloudflareinsights`) y `email-decode`, y compara el HTML publicado con el del repositorio para describir qué inserta Cloudflare (sin pegar el HTML completo).
7. Completa «Evidencia del desarrollador» con los datos del panel que faltan, escribe la bitácora con el inventario y la lista «reproducir / cambiar / descartar», y actualiza el registro.

## Tareas del desarrollador

1. Responder en «Evidencia del desarrollador» los datos del panel de Pages y de la zona (ver abajo).

## Criterios de aceptación

- [ ] Códigos HTTP de las cinco páginas, sus `.html`, `/index.html`, la barra final y dos rutas inexistentes, medidos con `curl` y escritos en la bitácora.
- [ ] Cabeceras de respuesta de los cinco recursos de la tarea 3, resumidas en una tabla.
- [ ] Redirecciones de `www`, `http://` y `pages.dev` con su código y destino, comparadas con la línea base §1.1 (igual o distinto, y qué cambió).
- [ ] Código HTTP de los siete archivos internos de la tarea 5.
- [ ] Ubicación del *beacon* y de `email-decode.min.js` en el HTML publicado de las cinco páginas.
- [ ] Datos del panel recibidos en «Evidencia del desarrollador»: comando de compilación, directorio de salida, versión de Node o variables de entorno (sin valores secretos), forma de activación de Web Analytics, ofuscación de correos y reglas de redirección o de cabeceras de la zona.
- [ ] Lista «reproducir / cambiar / descartar» en la bitácora, con una línea por comportamiento.

## Riesgos

- Que Pages publique hoy documentos internos (`_planificacion/`, `AGENTS.md`). No son secretos, pero exponen el trabajo interno; la 02-02 lo resuelve al publicar solo `public/`. Si aparece algo con aspecto de secreto, el agente no lo abre y avisa de inmediato.

## Fuera de alcance

- Cambiar cualquier configuración de Cloudflare o del repositorio.
- Medir rendimiento: la cifra vigente es la línea base §1.7.

## Datos requeridos

### Del cliente

- Ninguno.

### Del desarrollador

- Los datos del panel listados en «Evidencia del desarrollador».

## Evidencia del desarrollador

El agente no tiene acceso al panel de Cloudflare ni puede ejecutar `wrangler` (AGENTS.md §7, RDA-003). Estos datos no se ven desde fuera con `curl`. El agente completa fecha, hora y commit al ejecutar la iteración.

- **Fecha y hora de las pruebas:** AAAA-MM-DD HH:MM
- **Commit desplegado:** —

### Qué intentó el agente

| Dato | Qué intentó | Por qué no pudo |
| :--- | :---------- | :-------------- |
| Configuración de compilación y salida | Comparar el CSS publicado con el repositorio (línea base §1.4) | Un CSS idéntico no distingue el directorio de salida |
| Activación de Web Analytics y ofuscación de correos | Ver los scripts en el HTML publicado | El HTML muestra el resultado, no si viene de Pages o de la zona |
| Reglas de redirección y cabeceras | Medir códigos y cabeceras con `curl` | `curl` muestra el efecto, no dónde está configurada la regla |

### Qué necesita del desarrollador

1. **Dato:** comando de compilación, directorio de salida, directorio raíz y versión de Node (o variables `NODE_VERSION` / `PNPM_VERSION`, sin valores secretos) · **Para qué criterio:** datos del panel · **Cómo obtenerlo:** panel de Cloudflare → Workers y Pages → proyecto → Settings → Build (copia los valores tal cual).
   - **Respuesta:**
2. **Dato:** cómo está activado Web Analytics: integrado en el proyecto de Pages o como sitio de la zona con «automatic setup» · **Para qué criterio:** datos del panel · **Cómo obtenerlo:** Pages → proyecto → Metrics → Web Analytics; y Analytics & Logs → Web Analytics → lista de sitios.
   - **Respuesta:**
3. **Dato:** si la ofuscación de correos (Scrape Shield → Email Address Obfuscation) está activa en la zona · **Para qué criterio:** datos del panel · **Cómo obtenerlo:** zona `nataliamartinez.cl` → Scrape Shield.
   - **Respuesta:**
4. **Dato:** reglas que existan en la zona: Redirect Rules, Bulk Redirects, Page Rules, Transform Rules (cabeceras) y dominios personalizados del proyecto de Pages · **Para qué criterio:** datos del panel · **Cómo obtenerlo:** zona → Rules → Overview; Pages → proyecto → Custom domains.
   - **Respuesta:**
