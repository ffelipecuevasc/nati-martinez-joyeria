# Iteración 05-01 · Astro instalado sin cambiar el sitio

- **Épica:** 05 · Migración a Astro
- **Estado:** Pendiente
- **Rama sugerida:** iteracion/05-01-astro-sin-cambios-en-el-sitio
- **Depende de:** Épicas 02, 03 y 04 cerradas
- **Especificación:** —
- **Reglas de negocio:** —
- **RDA relacionadas:** RDA-002 (se reemplaza parcialmente), RDA de hosting en Workers de la Épica 02, RDA-010
- **Hallazgos que cierra:** —

## Objetivo

Que `pnpm run build` compile con Astro y deje en `dist/` exactamente el sitio que hoy está en `public/`, y que el Worker publique `dist/`, sin que cambie un solo byte de lo que recibe quien visita el sitio.

## Punto de partida

- El sitio completo vive en `public/` (RDA-010): cinco `.html` y `static/` (CSS de entrada y compilado, JavaScript e imágenes).
- `pnpm run build` ejecuta la CLI de Tailwind 3.4 sobre `public/static/css/input/styles.css`; el CSS compilado se versiona.
- `wrangler.jsonc` (Épica 02) publica `./public`. Verificar al empezar cómo quedaron `assets.directory`, `html_handling`, `not_found_handling`, el mecanismo de despliegue (manual o Workers Builds) y si hay `public/_headers` o `public/_redirects`.
- En Astro, `public/` es la carpeta de archivos que se copian sin procesar a la salida. Sin `src/pages/`, `astro build` solo copia `public/` a `dist/`: es lo que permite cambiar la herramienta sin tocar el sitio.

## Alcance y entregables

- `astro` como dependencia de desarrollo, en la versión estable vigente (consulta previa).
- `astro.config.mjs` mínimo y comentado.
- `package.json` con los scripts nuevos y la versión de Node exigida.
- `.gitignore` con `dist/` y `.astro/`.
- `wrangler.jsonc` publicando `./dist`.
- RDA nueva «Sitio generado con Astro», en estado `Aceptada` si el desarrollador la aprueba en la iteración.
- Propuestas para `AGENTS.md` y `.claude/settings.json` (comandos nuevos).

## Plan técnico

Configuración propuesta (los valores marcados se confirman en la iteración):

```js
// astro.config.mjs
import { defineConfig } from "astro/config";

export default defineConfig({
  site: "https://nataliamartinez.cl",
  output: "static",            // valor por defecto; explícito para que quede revisable
  build: { format: "file" },   // dist/galeria.html, igual que hoy en public/
  trailingSlash: "ignore",     // solo afecta al servidor de desarrollo; en producción manda Workers
  devToolbar: { enabled: false },
});
```

- **Scripts de `package.json`:** `build:css` (el comando actual de Tailwind, sin cambios), `build` = `pnpm run build:css && astro build`, `dev` = Tailwind en modo watch y `astro dev` (PENDIENTE_DESARROLLADOR: dos terminales o un solo script), `preview` = `astro preview`. El CSS compilado sigue versionado hasta la 05-06.
- **Node:** Astro 6 exige Node 22.12 o superior. Se declara en `package.json` (`engines.node` o `devEngines.runtime`, lo que acepte pnpm 11 sin romper `devEngines`) y se comprueba que el entorno del despliegue lo cumple (Workers Builds, si es el mecanismo elegido).
- **Scripts de instalación de dependencias:** pnpm bloquea por defecto los scripts de instalación (por ejemplo, los de `esbuild` o `sharp`). Si `pnpm install` los informa, el agente los lista y el desarrollador decide con `pnpm approve-builds` (requiere consulta).
- **Servidor local:** `astro preview` sirve `dist/` en `http://localhost:4321` y por defecto escucha solo en el equipo. Reemplaza a `python -m http.server` para verificar. Nunca con `--host`.
- **Telemetría de Astro:** Astro envía telemetría anónima. Desactivarla (`astro telemetry disable` o la variable `ASTRO_TELEMETRY_DISABLED=1`) lo decide el desarrollador.
- **Estándares que aplican:** configuración mínima, sin integraciones ni adaptador, sin TypeScript obligatorio; ninguna dependencia más que `astro`.

## Tareas

1. Lee `wrangler.jsonc`, `package.json`, `.gitignore` y la bitácora de cierre de la Épica 02, y anota el comando de despliegue vigente y los archivos de `public/` que no son del sitio (`_headers`, `_redirects`).
2. Comprueba `node --version` y consulta la versión estable con `pnpm view astro version`; propón ambas al desarrollador.
3. Con consulta previa, instala `astro` con `pnpm add -D astro@<versión>` y resuelve con el desarrollador los scripts de instalación bloqueados, si los hay.
4. Con consulta previa, crea `astro.config.mjs` y ajusta `package.json` (scripts y Node) y `.gitignore` (`dist/`, `.astro/`).
5. Antes de compilar, guarda en un directorio temporal fuera del repositorio la suma SHA-256 de cada archivo de `public/`. Ejecuta `pnpm run build` y compara las sumas de `dist/` con las de `public/`: deben ser idénticas y ninguna debe faltar ni sobrar.
6. Sirve con `pnpm run preview` y mide con `curl` las cinco páginas y los recursos de `static/`, y con Playwright la consola de las cinco páginas.
7. Con consulta previa, cambia `assets.directory` de `wrangler.jsonc` a `./dist` y, si el despliegue es con Workers Builds, propón al desarrollador el comando de compilación `pnpm run build`.
8. Escribe la RDA, las propuestas (`AGENTS.md` §5, §6 y §7; `.claude/settings.json`: `pnpm run preview` y `pnpm add -D astro*` donde corresponda), la bitácora y actualiza el registro.

## Tareas del desarrollador

1. Aprobar la versión de Astro y de Node, y los scripts de instalación bloqueados, si los hay.
2. Ejecutar `wrangler dev` sobre la configuración nueva y `wrangler deploy --dry-run`, y pegar la salida en «Evidencia del desarrollador».
3. Ajustar el comando de compilación del despliegue (Workers Builds o su proceso manual) y desplegar.

## Criterios de aceptación

- [ ] `pnpm run build` termina sin errores y sin la advertencia `No utility classes were detected` (salida del comando).
- [ ] `dist/` contiene los mismos archivos que `public/`, con la misma suma SHA-256 cada uno (comparación de las dos listas, sin diferencias).
- [ ] En `pnpm run preview`, las cinco páginas y sus recursos de `static/` responden `200` (`curl -w '%{http_code}'`), y la consola de las cinco páginas no tiene errores (Playwright).
- [ ] `astro.config.mjs` tiene `build.format: "file"` y no declara adaptador ni integraciones (lectura del archivo).
- [ ] `git status` no muestra `dist/` ni `.astro/` como archivos sin seguimiento.
- [ ] `wrangler deploy --dry-run` lista los archivos de `dist/` y ninguno de fuera (evidencia del desarrollador).
- [ ] En producción, después del despliegue, la suma SHA-256 de las cinco páginas y de `tailwind.css` es la misma que en `public/` (`curl` + `sha256sum`).
- [ ] RDA nueva en `decisiones.md` con su fila en la tabla índice, y propuestas registradas.

## Riesgos

- **Astro sin páginas:** si `astro build` falla o advierte al no encontrar `src/pages/`, se registra el mensaje y se propone al desarrollador una salida (por ejemplo, adelantar a esta iteración el `git mv` de una página sin editarla). No se crea contenido nuevo para esquivarlo.
- **Node del despliegue:** si el entorno de compilación del despliegue no tiene Node 22.12 o superior, el despliegue falla; se comprueba antes con el desarrollador.
- **Archivos de Workers en `public/`:** `_headers`, `_redirects` y `.assetsignore` se copian a `dist/` tal cual; se comprueba que siguen llegando a la salida.

## Despliegue

- Lo hace el desarrollador con el mecanismo decidido en la Épica 02, ahora con `pnpm run build` antes de publicar.
- Verificación después de publicar: criterio de las sumas SHA-256 en producción.
- Reversión: volver a `assets.directory: "./public"` y desplegar el commit anterior; `public/` sigue completo en esta iteración.

## Fuera de alcance

- Crear páginas `.astro`, layouts o componentes (05-02).
- Procesar el CSS o el JavaScript con Astro (05-06).

## Datos requeridos

### Del cliente

- Ninguno.

### Del desarrollador

- Versión de Astro y de Node (PENDIENTE_DESARROLLADOR).
- Script `dev`: dos terminales o un solo script que ejecute ambos procesos.
- Telemetría de Astro: activada o desactivada.
- Scripts de instalación bloqueados que se aprueban, si `pnpm install` los informa.
