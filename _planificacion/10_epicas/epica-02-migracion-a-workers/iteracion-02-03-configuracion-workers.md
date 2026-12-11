# Iteración 02-03 · Configuración de Workers con recursos estáticos

- **Épica:** 02 · Migración a Cloudflare Workers y Web Analytics
- **Estado:** En curso
- **Rama sugerida:** iteracion/02-03-configuracion-workers
- **Depende de:** 02-02
- **Especificación:** —
- **Reglas de negocio:** —
- **RDA relacionadas:** RDA-003 (se reemplaza), RDA-010, RDA-012 (nueva, `Propuesta`)
- **Hallazgos que cierra:** AUD-01-010 (la configuración queda versionada)

## Objetivo

Versionar en `wrangler.jsonc` un Worker que sirve solo los recursos estáticos de `public/`, con URL limpias, sin subdominio `*.workers.dev` ni URL de vista previa, y comprobarlo en local antes de desplegar.

## Punto de partida

- `public/` contiene el sitio completo (02-02).
- Comportamientos que hay que reproducir o cambiar a propósito: los de la lista «reproducir / cambiar / descartar» de `bitacora-02-01.md` (URL limpias con `200`; `.html`, `/index.html` y barra final con `308`; ruta inexistente con `200` y el inicio; cabeceras `nosniff`, `referrer-policy`, `Access-Control-Allow-Origin` y `Link`).
- Documentación de Cloudflare consultada el 2026-12-11: con `auto-trailing-slash`, Workers redirige `/file.html` y `/file/` con **`307`** ([HTML handling](https://developers.cloudflare.com/workers/static-assets/routing/advanced/html-handling/)); sus cabeceras por defecto no incluyen `X-Content-Type-Options`, `Referrer-Policy` ni `Access-Control-Allow-Origin` ([Headers](https://developers.cloudflare.com/workers/static-assets/headers/)). Ambas cosas se confirman midiendo en `wrangler dev`.
- `wrangler` solo lo ejecuta el desarrollador (AGENTS.md §7; decisión del 2026-12-10). El agente puede consultar versiones con `pnpm view` y medir con `curl` un servidor que el desarrollador deje corriendo en `localhost`.

## Alcance y entregables

- `wrangler.jsonc` en la raíz, sin código de Worker (`main` ausente: solo recursos estáticos).
- RDA nueva «Hosting en Cloudflare Workers con recursos estáticos», en estado `Propuesta`, que reemplazará a RDA-003 al aceptarse en la 02-05.
- Verificación local de rutas sobre `wrangler dev` y salida de `wrangler deploy --dry-run`.

## Decisiones del desarrollador

- 2026-12-10: el desarrollador ejecuta `wrangler dev` y `wrangler deploy --dry-run` y deja la salida en «Evidencia del desarrollador». La regla de AGENTS.md no cambia.
- 2026-12-11: nombre del Worker `natalia-martinez`, con `workers_dev: false`.
- 2026-12-11: `not_found_handling: "404-page"`. **No se crea `404.html` en esta iteración:** es contenido y diseño nuevos, fuera del alcance de la Épica 02, y rompería el supuesto de «cinco páginas» de las Épicas 04 y 05. Se mide en `wrangler dev` qué responde Workers a una ruta inexistente mientras ese archivo no exista; si no es un `404` real (código, `content-type` y cuerpo), el agente se detiene y consulta antes de seguir. La «Página 404 propia (`public/404.html`)» queda como propuesta fuera de alcance en el registro, sin planificar.
- 2026-12-11: `Access-Control-Allow-Origin: *` y la cabecera `Link` de *preconnect* se descartan: no se reproducen.
- 2026-12-11: el agente no ejecuta `wrangler`: propone la versión y los comandos exactos y el desarrollador pega la salida sin identificadores de cuenta. Si el código de redirección medido en Workers no es `308`, el agente no decide: entrega las opciones con su efecto. `public/_headers` y `public/_redirects` solo con consulta. La creación de `wrangler.jsonc` es consulta aprobada solo con el alcance del plan técnico y los valores confirmados, y antes de crearla el agente informa la versión de `wrangler` y la `compatibility_date` que propone.

## Plan técnico

Configuración (nombre, `not_found_handling` y `workers_dev` decididos el 2026-12-11; la `compatibility_date` y la versión de `wrangler` esperan la confirmación del desarrollador):

```jsonc
{
  "name": "natalia-martinez",                  // nombre del Worker (decidido el 2026-12-11)
  "compatibility_date": "2026-12-08",          // propuesta, por confirmar: fecha de workerd 1.20261208.1, el que trae wrangler 4.173.1
  "assets": {
    "directory": "./public",
    "html_handling": "auto-trailing-slash",    // /galeria sirve galeria.html; /galeria.html redirige
    "not_found_handling": "404-page"           // decidido el 2026-12-11; sin 404.html se mide qué responde Workers
  },
  "workers_dev": false,                        // sin *.workers.dev
  "preview_urls": false
}
```

- **URL limpias:** `html_handling: "auto-trailing-slash"` es el valor por defecto; se escribe igual para que quede explícito y revisable. El criterio exige que `/galeria` responda `200` y que `/galeria.html`, `/index.html` y `/galeria/` redirijan a la URL limpia con el código que decida el desarrollador (hoy `308`; la documentación de Workers indica `307`; registro, sección 5).
- **Página inexistente:** `404-page` (decidido el 2026-12-11). No se crea `404.html` en esta iteración. Según la documentación consultada, Workers responde con el `404.html` más cercano y `404`; mientras ese archivo no exista, qué responde Workers no está medido: se mide en `wrangler dev` y, si no es un `404` real, la iteración se detiene y el desarrollador decide.
- **Dominios:** `routes` con `custom_domain` **no** va en esta iteración; se agrega en la 02-05, junto al cambio de DNS, para que un despliegue de prueba no tome el dominio de producción.
- **Cabeceras y redirecciones:** el inventario 02-01 pide reproducir `x-content-type-options: nosniff` y `referrer-policy: strict-origin-when-cross-origin`. Se mide en `wrangler dev` si Workers las envía; si no, se crea `public/_headers` con consulta previa, solo con esas dos (`Access-Control-Allow-Origin` y `Link` se descartaron el 2026-12-11). `public/_redirects` solo si el desarrollador decide forzar `308`. Las reglas de la zona (`www` → canónico, Always Use HTTPS, caché de 4 h) siguen en la zona y no se duplican.
- **Versión de `wrangler`:** propuesta del agente (`pnpm view`, 2026-12-11): `4.173.1`, la estable (`latest`), publicada el 2026-12-10 18:44 UTC, con `workerd` 1.20261208.1 y `engines.node` `>=22.19.0` (el equipo del desarrollador tiene Node 24.16.0). Alternativa: `4.172.1` (2026-12-08, `workerd` 1.20261207.1, `engines.node` `>=22.12.0`). Diferencia que importa para la 02-05: el proyecto de Pages compila con Node 22.13.0 (bitácora 02-01), que no cumple `>=22.19.0`; con Workers Builds habría que subir `NODE_VERSION` o usar la alternativa. El desarrollador la fija en sus comandos (`pnpm dlx wrangler@<versión> …`). No se agrega como dependencia: sería una dependencia nueva sin necesidad, y `npx` falla por `devEngines`.
- **Compilación:** el CSS compilado sigue versionado (RDA-003). Si el despliegue ejecuta o no `pnpm run build` antes de `wrangler deploy` lo decide el desarrollador con el mecanismo de despliegue (02-05).
- **Estándares que aplican:** sin código de servidor (fuera de alcance de la épica), configuración mínima y comentada, sin secretos (`.dev.vars` ignorado desde la 02-02).

## Tareas

1. Lee la lista «reproducir / cambiar / descartar» de `bitacora-02-01.md` y anota qué valor de `assets` cubre cada comportamiento.
2. Consulta la versión estable de `wrangler` con `pnpm view wrangler version` y propónla al desarrollador.
3. Con consulta previa, crea `wrangler.jsonc` con el plan técnico y los valores confirmados (nombre, `compatibility_date`, `not_found_handling`).
4. Pide al desarrollador ejecutar `wrangler dev` (puerto 8787) y `wrangler deploy --dry-run`. Con `wrangler dev` corriendo, mide con `curl` sobre `http://localhost:8787` las cinco URL limpias, sus `.html`, `/index.html`, `/galeria/`, una ruta inexistente y los recursos de `static/` (`-w '%{http_code} %{redirect_url}'`), y con `curl -sI` las cabeceras de `/` y de `tailwind.css` (`x-content-type-options`, `referrer-policy`, `cache-control`). Si la ruta inexistente no responde un `404` real (código, `content-type` y cuerpo), detente y consulta al desarrollador antes de seguir.
5. Comprueba con `curl` que `http://localhost:8787/AGENTS.md`, `/package.json` y `/_planificacion/README.md` **no devuelven su contenido real** (código, `content-type` y cuerpo): `404` (decidido `404-page`; si no es un `404` real, se aplica la condición de la tarea 4). Comprueba también que `/static/css/input/styles.css` responde `200` con su CSS real: está dentro de `public/` y se publica a propósito (RDA-010).
6. Si en la tarea 4 faltan `nosniff` o `referrer-policy`, o el desarrollador decide forzar `308`, crea con consulta previa `public/_headers` o `public/_redirects` y pide repetir `wrangler dev` para medir de nuevo; si no hacen falta, anótalo en la bitácora.
7. Escribe la RDA nueva en estado `Propuesta`, la bitácora y actualiza el registro.

## Tareas del desarrollador

1. Confirmar la versión de `wrangler` y la `compatibility_date`. Con `wrangler.jsonc` creado, ejecutar en la raíz `pnpm dlx wrangler@4.173.1 dev --ip 127.0.0.1 --port 8787` (versión por confirmar) y dejarlo corriendo mientras el agente mide (tareas 4 a 6); luego detenerlo.
2. Ejecutar `pnpm dlx wrangler@4.173.1 deploy --dry-run` y pegar la salida (sin identificadores de cuenta) en «Evidencia del desarrollador».

## Criterios de aceptación

- [ ] `wrangler.jsonc` existe con `name` `natalia-martinez`, `assets.directory` `./public`, `html_handling` explícito, `not_found_handling` `404-page`, `workers_dev: false` y `preview_urls: false`, y sin `main` (lectura del archivo).
- [ ] `wrangler deploy --dry-run` termina sin errores y lista solo archivos de `public/` (evidencia del desarrollador).
- [ ] En `wrangler dev`: las cinco URL limpias responden `200`; las cuatro `.html` (`galeria`, `taller`, `clases` y `contacto`) redirigen a la URL limpia con `308` (`curl -w '%{http_code} %{redirect_url}'`). Si el código es otro, se registra y el desarrollador decide antes de seguir.
- [ ] En `wrangler dev`: `/index.html` redirige a `/` y `/galeria/` redirige a `/galeria`, con el mismo código decidido para los `.html` (`curl -w '%{http_code} %{redirect_url}'`). Motivo: hoy los dos responden `308` (bitácora 02-01, tabla 2).
- [ ] En `wrangler dev`: `/` y `tailwind.css` envían `x-content-type-options: nosniff` y `referrer-policy: strict-origin-when-cross-origin`, propias de Workers o desde `public/_headers` (`curl -sI`). Motivo: Pages las envía hoy y la documentación de Workers no las lista entre sus cabeceras por defecto.
- [ ] En `wrangler dev`: la ruta inexistente responde un `404` real con `404-page` y sin `404.html` (código, `content-type` y cuerpo comprobados; si no lo es, se detiene la iteración y se consulta), y los tres documentos internos de la tarea 5 también responden `404`. `/static/css/input/styles.css` responde `200` con su CSS real: se publica a propósito (RDA-010).
- [ ] RDA nueva en `decisiones.md`, estado `Propuesta`, con su fila en la tabla índice.

## Riesgos

- **Código de la redirección de `.html`:** Pages responde `308` y la documentación de Workers indica `307`; la tarea 4 lo confirma. Opciones a decidir entonces (registro, sección 5): aceptar el código nuevo o forzar `308` con `public/_redirects`.
- **Página inexistente:** hoy Pages responde `200` con el inicio (bitácora 02-01). Con `404-page` y sin `404.html`, lo que responde Workers no está medido: si no es un `404` real, la iteración se detiene y el desarrollador decide (2026-12-11).
- Si el desarrollador no puede ejecutar `wrangler dev`, la verificación de rutas pasa entera a la 02-05, en producción.

## Fuera de alcance

- Desplegar, configurar dominios o DNS (02-05).
- Web Analytics (02-04).
- Código de servidor en el Worker.
- Crear `public/404.html` (propuesta fuera de alcance en el registro, sección 6).

## Datos requeridos

### Del cliente

- Ninguno.

### Del desarrollador

- Nombre del Worker: `natalia-martinez`, decidido el 2026-12-11.
- `not_found_handling`: `404-page`, decidido el 2026-12-11 (sin crear `404.html`). `Access-Control-Allow-Origin: *` y `Link`: descartados el mismo día.
- Código de las redirecciones: se mide en `wrangler dev`; solo se decide si no es `308`.
- Confirmar la versión de `wrangler` (propuesta `4.173.1`) y la `compatibility_date` (propuesta `2026-12-08`) antes de que el agente cree `wrangler.jsonc`.
- Salidas de `wrangler dev` y `wrangler deploy --dry-run`.

## Evidencia del desarrollador

`wrangler` está prohibido para el agente (AGENTS.md §7 y `deny` de `.claude/settings.json`), y el desarrollador decidió el 2026-12-10 ejecutarlo él. El agente completa fecha, hora y commit al ejecutar la iteración.

- **Fecha y hora de las pruebas:** AAAA-MM-DD HH:MM
- **Commit desplegado:** — (no se despliega en esta iteración)

### Qué intentó el agente

| Dato | Qué intentó | Por qué no pudo |
| :--- | :---------- | :-------------- |
| Salida de `wrangler deploy --dry-run` | Validar la configuración leyendo el archivo | Solo `wrangler` confirma que la configuración es válida y qué archivos sube; el agente no puede ejecutarlo |
| Servidor `wrangler dev` | Servir `public/` con `python -m http.server` | Ese servidor no aplica `html_handling` ni `not_found_handling`; no reproduce Workers |

### Qué necesita del desarrollador

1. **Dato:** servidor `wrangler dev` corriendo en `http://localhost:8787` · **Para qué criterio:** rutas en `wrangler dev` · **Cómo obtenerlo:** en la raíz, `pnpm dlx wrangler@4.173.1 dev --ip 127.0.0.1 --port 8787` (versión por confirmar; las opciones `--ip` y `--port` no las verifiqué porque no ejecuto `wrangler`: si fallan, `wrangler dev --help`); avisa al agente y espera a que termine de medir.
   - **Respuesta:**
2. **Dato:** salida de `pnpm dlx wrangler@4.173.1 deploy --dry-run` (versión por confirmar) · **Para qué criterio:** dry-run sin errores · **Cómo obtenerlo:** ejecútalo en la raíz y pega la salida aquí, quitando identificadores de cuenta. No verifiqué si pide sesión de Cloudflare.
   - **Respuesta:**
