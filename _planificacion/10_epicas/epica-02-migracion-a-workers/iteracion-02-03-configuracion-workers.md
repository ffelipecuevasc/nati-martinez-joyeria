# Iteración 02-03 · Configuración de Workers con recursos estáticos

- **Épica:** 02 · Migración a Cloudflare Workers y Web Analytics
- **Estado:** Pendiente
- **Rama sugerida:** iteracion/02-03-configuracion-workers
- **Depende de:** 02-02
- **Especificación:** —
- **Reglas de negocio:** —
- **RDA relacionadas:** RDA-003 (se reemplaza), RDA de la 02-02
- **Hallazgos que cierra:** AUD-01-010 (la configuración queda versionada)

## Objetivo

Versionar en `wrangler.jsonc` un Worker que sirve solo los recursos estáticos de `public/`, con URL limpias, sin subdominio `*.workers.dev` ni URL de vista previa, y comprobarlo en local antes de desplegar.

## Punto de partida

- `public/` contiene el sitio completo (02-02).
- Comportamientos que hay que reproducir o cambiar a propósito: los de la lista «reproducir / cambiar / descartar» de `bitacora-02-01.md` (URL limpias con `200`, `.html` con `308`, respuesta a una página inexistente, cabeceras).
- `wrangler` solo lo ejecuta el desarrollador (AGENTS.md §7; decisión del 2026-12-10). El agente puede consultar versiones con `pnpm view` y medir con `curl` un servidor que el desarrollador deje corriendo en `localhost`.

## Alcance y entregables

- `wrangler.jsonc` en la raíz, sin código de Worker (`main` ausente: solo recursos estáticos).
- RDA nueva «Hosting en Cloudflare Workers con recursos estáticos», en estado `Propuesta`, que reemplazará a RDA-003 al aceptarse en la 02-05.
- Verificación local de rutas sobre `wrangler dev` y salida de `wrangler deploy --dry-run`.

## Decisiones del desarrollador

- 2026-12-10: el desarrollador ejecuta `wrangler dev` y `wrangler deploy --dry-run` y deja la salida en «Evidencia del desarrollador». La regla de AGENTS.md no cambia.

## Plan técnico

Configuración propuesta (los valores marcados se confirman en la iteración):

```jsonc
{
  "name": "PENDIENTE_DESARROLLADOR",          // nombre del Worker
  "compatibility_date": "AAAA-MM-DD",          // fecha de la iteración
  "assets": {
    "directory": "./public",
    "html_handling": "auto-trailing-slash",    // /galeria sirve galeria.html; /galeria.html redirige
    "not_found_handling": "none"               // o "404-page", según el inventario 02-01
  },
  "workers_dev": false,                        // sin *.workers.dev
  "preview_urls": false
}
```

- **URL limpias:** `html_handling: "auto-trailing-slash"` es el valor por defecto; se escribe igual para que quede explícito y revisable. El criterio exige que `/galeria` responda `200` y `/galeria.html` redirija como hoy (`308`).
- **Página inexistente:** el valor de `not_found_handling` sigue lo que decida el desarrollador con el inventario 02-01. No se crea `404.html` en esta iteración: sería contenido nuevo.
- **Dominios:** `routes` con `custom_domain` **no** va en esta iteración; se agrega en la 02-05, junto al cambio de DNS, para que un despliegue de prueba no tome el dominio de producción.
- **Cabeceras y redirecciones:** solo si el inventario 02-01 encontró reglas de Pages que deban reproducirse, se crean `public/_headers` o `public/_redirects` (con consulta). Las reglas de la zona (por ejemplo `www` → canónico) siguen en la zona y no se duplican.
- **Versión de `wrangler`:** el agente propone la versión estable con `pnpm view wrangler version` y el desarrollador la fija en sus comandos (`pnpm dlx wrangler@<versión> …`). No se agrega como dependencia: sería una dependencia nueva sin necesidad, y `npx` falla por `devEngines`.
- **Compilación:** el CSS compilado sigue versionado (RDA-003). Si el despliegue ejecuta o no `pnpm run build` antes de `wrangler deploy` lo decide el desarrollador con el mecanismo de despliegue (02-05).
- **Estándares que aplican:** sin código de servidor (fuera de alcance de la épica), configuración mínima y comentada, sin secretos (`.dev.vars` ignorado desde la 02-02).

## Tareas

1. Lee la lista «reproducir / cambiar / descartar» de `bitacora-02-01.md` y anota qué valor de `assets` cubre cada comportamiento.
2. Consulta la versión estable de `wrangler` con `pnpm view wrangler version` y propónla al desarrollador.
3. Con consulta previa, crea `wrangler.jsonc` con el plan técnico y los valores confirmados (nombre, `compatibility_date`, `not_found_handling`).
4. Si el inventario lo pide, crea con consulta `public/_headers` o `public/_redirects`; si no, anota en la bitácora que no hacen falta.
5. Pide al desarrollador ejecutar `wrangler dev` (puerto 8787) y `wrangler deploy --dry-run`. Con `wrangler dev` corriendo, mide con `curl` sobre `http://localhost:8787` las cinco URL limpias, sus `.html`, `/index.html`, una ruta inexistente y los recursos de `static/`.
6. Comprueba con `curl` que `http://localhost:8787/AGENTS.md`, `/package.json` y `/_planificacion/README.md` **no** responden `200`.
7. Escribe la RDA nueva en estado `Propuesta`, la bitácora y actualiza el registro.

## Tareas del desarrollador

1. Ejecutar `pnpm dlx wrangler@<versión> dev` en la raíz y dejarlo corriendo mientras el agente mide (tarea 5); luego detenerlo.
2. Ejecutar `pnpm dlx wrangler@<versión> deploy --dry-run` y pegar la salida (sin identificadores de cuenta) en «Evidencia del desarrollador».

## Criterios de aceptación

- [ ] `wrangler.jsonc` existe con `assets.directory` `./public`, `html_handling` explícito, `workers_dev: false` y `preview_urls: false`, y sin `main` (lectura del archivo).
- [ ] `wrangler deploy --dry-run` termina sin errores y lista solo archivos de `public/` (evidencia del desarrollador).
- [ ] En `wrangler dev`: las cinco URL limpias responden `200`; las cinco `.html` redirigen a la URL limpia con `308` (`curl -w '%{http_code} %{redirect_url}'`). Si el código es otro, se registra y el desarrollador decide antes de seguir.
- [ ] En `wrangler dev`: la ruta inexistente responde lo decidido para `not_found_handling`, y los tres documentos internos de la tarea 6 no responden `200`.
- [ ] RDA nueva en `decisiones.md`, estado `Propuesta`, con su fila en la tabla índice.

## Riesgos

- **Código de la redirección de `.html`:** Pages responde `308`; si Workers responde otro código (por ejemplo `307`), la tarea 5 lo detecta. Opciones a decidir entonces: aceptar el código nuevo o forzar `308` con `public/_redirects`.
- **Página inexistente:** Pages y Workers pueden responder distinto a una ruta que no existe; por eso se mide en la 02-01 y aquí.
- Si el desarrollador no puede ejecutar `wrangler dev`, la verificación de rutas pasa entera a la 02-05, en producción.

## Fuera de alcance

- Desplegar, configurar dominios o DNS (02-05).
- Web Analytics (02-04).
- Código de servidor en el Worker.

## Datos requeridos

### Del cliente

- Ninguno.

### Del desarrollador

- Nombre del Worker (PENDIENTE_DESARROLLADOR; se sugiere `natalia-martinez`).
- `not_found_handling`: `none` (404 de Cloudflare) o `404-page` (requiere un `404.html` en otra iteración).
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

1. **Dato:** servidor `wrangler dev` corriendo en `http://localhost:8787` · **Para qué criterio:** rutas en `wrangler dev` · **Cómo obtenerlo:** en la raíz, `pnpm dlx wrangler@<versión> dev`; avisa al agente y espera a que termine de medir.
   - **Respuesta:**
2. **Dato:** salida de `pnpm dlx wrangler@<versión> deploy --dry-run` · **Para qué criterio:** dry-run sin errores · **Cómo obtenerlo:** ejecútalo en la raíz y pega la salida aquí, quitando identificadores de cuenta.
   - **Respuesta:**
