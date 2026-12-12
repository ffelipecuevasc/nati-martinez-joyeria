# Bitácora 02-05 · Cierre 2: datos del panel, Workers Builds y convención de criterios

- **Fecha:** 2026-12-12
- **Agente:** Claude Code (Sonnet 5.5)
- **Rama:** iteracion/02-05-despliegue-workers-y-dns
- **Estado final:** En revisión (el desarrollador hace el merge a `main` con la iteración en este estado; no pasa a `Terminada`)

> Continúa [bitacora-02-05.md](bitacora-02-05.md) y [bitacora-02-05-cierre.md](bitacora-02-05-cierre.md), que no se editan.

## Resumen

El desarrollador entregó los datos del panel (capturas, declaradas) y con eso se cierran la `compatibility_date` y el paso (a). También conectó el repositorio al Worker con Workers Builds, lo que revierte el despliegue manual: se registra la RDA-014 y se propone P-014 para `AGENTS.md`. Los criterios de la iteración pasan a la convención de etiquetas (P-015). **En esta pasada el agente no midió nada nuevo**: todo lo del panel y de Workers Builds es declarado; las mediciones con `curl` y Playwright son las de las dos bitácoras anteriores.

## Archivos creados o modificados

| Archivo | Cambio |
| :------ | :----- |
| `bitacoras/bitacora-02-05-cierre-2.md` | Nueva |
| `iteracion-02-05-despliegue-workers-y-dns.md` | Criterios con etiqueta, convención al inicio, `compatibility_date` y (a) cerrados, criterio nuevo de despliegue tras el merge, tarea 8, mecanismo de despliegue y «fuera de alcance» revertidos, respuestas de la evidencia |
| `iteracion-02-06-rendimiento-contra-linea-base.md` | Tarea 7: consultar «Cache: Disabled» en la documentación oficial antes de elegir la regla de `_headers` |
| `00_producto/decisiones.md` | RDA-014 (`Propuesta`) y actualización de RDA-012 que la enlaza |
| `00_producto/propuestas-documentos-protegidos.md` | P-014 (`AGENTS.md` §5 y §7) y P-015 (etiquetas de criterios) |
| `00_producto/registro-pendientes.md` | Encabezado, decisiones por tomar (sin la fila de Pages; con el token y el *deploy command*) e historial |

No se editó ningún documento protegido ni `wrangler.jsonc`.

## Datos declarados por el desarrollador (2026-12-12, capturas; no los verificó el agente)

- **Settings → Runtime:** Compatibility date `2026-12-07`; flags vacío; **Cache: Disabled** (no sabe qué controla).
- `pnpm view wrangler@4.172.1 dependencies.workerd` → `1.20261207.1`.
- **Deployments:** `e36b7a33` (activa) y `3eedec51`, ambas Ready, Manually deployed, vía Wrangler, «2h ago». No se anota una hora exacta: el panel solo la dio relativa.
- **Domains:** apex y `www` en Production; `workers.dev` desactivado.
- **Overview:** Bindings 0; Logs y Traces desactivados; Metrics no disponible para Workers solo con estáticos, así que Web Analytics es la única fuente de visitas.
- **Workers Builds:** repositorio conectado al Worker; rama de producción `main`; *build command* `pnpm run build`; *deploy command* `npx wrangler@4.172.1 deploy`; *Preview builds* habilitados (`npx wrangler preview`); *Path* `/`; builds habilitados; token de API que ya existía (descripción pendiente; no se anota ningún valor).

## Criterios de aceptación

Etiquetas con la convención nueva; detalle en el archivo de la iteración.

- [x] *(cumplido)* `compatibility_date`: fecha desplegada `2026-12-07` = `wrangler.jsonc`, sin advertencias en (a), `workerd` 1.20261207.1. La fecha máxima admitida sigue inferida.
- [x] *(cumplido por decisión)* Paso (a): `No targets deployed` y versión `3eedec51`; la comprobación en el panel no se hizo en su momento (ahora el panel lista la versión como Ready).
- [x] *(incumplido aceptado)* `max-age=14400` → 02-06; `email-decode` → causa externa; Pages vivo 24 h → desviación.
- [x] *(cumplido por decisión)* Rutas de borde `307`, `307`, `404`, `404`.
- [ ] *(abierto)* Commit `e16c891` en `main` (merge del desarrollador).
- [ ] *(abierto)* Web Analytics registra visitas (panel, desarrollador).
- [ ] *(abierto)* Despliegue tras el merge: SHA-256 de `tailwind.css` y los 9 módulos JS, cabeceras y dominios (tarea 8).

## Propuesta sin aplicar: comentario de `compatibility_date` en `wrangler.jsonc`

Espera el OK del desarrollador (archivo de configuración). Solo cambia un comentario; no cambia la fecha.

```diff
-  // Inferida del número de workerd 1.20261207.1, el que trae wrangler 4.172.1; no se comprobó ejecutando wrangler.
+  // Confirmada en el panel (Settings → Runtime, declarado el 2026-12-12) y sin advertencias en el deploy; workerd 1.20261207.1 es el de wrangler 4.172.1. La fecha máxima admitida sigue inferida.
   "compatibility_date": "2026-12-07",
```

Opcional, mismo archivo: la línea 1 dice «(RDA-012, estado Propuesta)» y la RDA-012 ya está `Aceptada`. Cualquier cambio de este archivo después del merge dispara un despliegue nuevo por Workers Builds.

## Decisiones tomadas

- Fusión a `main` con la iteración en `En revisión` (desarrollador).
- Workers Builds reemplaza al despliegue manual: [RDA-014](../../../00_producto/decisiones.md), estado `Propuesta` hasta verificar el primer despliegue (como la RDA-012). Propuesta P-014.
- Convención de etiquetas en los criterios: P-015.
- Se retira de «Decisiones por tomar» la fila sobre el proyecto de Pages (se borró antes del corte); su historial se conserva.

## Pendientes y riesgos

- **El merge despliega una versión nueva** que reemplaza a `e36b7a33`. El ID y la hora los pasa el desarrollador; el agente no los inventa.
- **`npx` en el *deploy command*:** `AGENTS.md` §6 dice que `npx` no sirve en este proyecto por `devEngines` (`EBADDEVENGINES`). No se probó en la imagen de compilación; si el *build* falla ahí, la alternativa es `pnpm dlx wrangler@4.172.1 deploy`, el comando del corte manual. Es un riesgo que el agente detectó al leer la configuración declarada; no está medido.
- **CSS regenerado en la nube**, que puede diferir del versionado (`415e474d…d6e0`, 31 910 B).
- **`pnpm` 11.5.0** podría no descargarse en la imagen (`devEngines`, `onFail: "download"`).
- ***Preview builds* con `preview_urls: false`:** comportamiento no documentado.
- **Versión de Node de la imagen de compilación:** sin verificar (`wrangler@4.172.1` exige ≥ 22.12.0).
- **Token de API:** su descripción queda pendiente, registrada como tema del desarrollador.
- **«Cache: Disabled»:** se consulta en la documentación oficial en la 02-06, antes de elegir la regla de `_headers`.
- Web Analytics: pendiente de la revisión del desarrollador en el panel.

## Revisión

- **Resultado frente al objetivo:** el dominio se sirve desde el Worker y los criterios de la iteración quedan con estado explícito. Quedan abiertos el merge, Web Analytics y la verificación del despliegue de Workers Builds.
- **Qué aprendimos:** un criterio con dos estados (`[x]` y vacío) no distingue «incumplido pero aceptado»; las etiquetas lo hacen visible (P-015). Conectar Workers Builds convierte un push a `main` en una publicación: `AGENTS.md` debe decirlo (P-014).
- **Qué cambia para lo que sigue:** tras el merge, el agente verifica SHA-256, cabeceras y dominios (tarea 8); la 02-06 mide con `max-age=0` y decide la regla de `/static/*` con la consulta sobre «Cache: Disabled».

## Commit sugerido

`Épica 02 - Iteración 02-05: cierra compatibility_date y paso (a) con datos del panel, registra Workers Builds (RDA-014), propone P-014 y P-015 y aplica etiquetas a los criterios` (179 caracteres)
