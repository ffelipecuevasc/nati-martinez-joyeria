# Épica 02 · Migración a Cloudflare Workers y Web Analytics

- **Estado:** Terminada (2026-12-12, con excepciones aceptadas por el desarrollador: ver la bitácora de cierre)
- **Objetivo:** servir el sitio desde Cloudflare Workers con la configuración de despliegue versionada en el repositorio y conservar Cloudflare Web Analytics (ya activo en producción) con su forma de activación decidida, sin empeorar las cifras de la línea base de producción.

## Alcance

1. Documentar la configuración actual del proyecto en Cloudflare Pages (AUD-01-010), incluidos los scripts que Cloudflare inyecta hoy (el *beacon* de Web Analytics y `email-decode.min.js`), las rutas, las cabeceras y las redirecciones configuradas en el panel o en la zona (`_headers` y `_redirects` no existen en el repositorio).
2. Mover el sitio publicable a `public/`, para que el despliegue no publique documentos internos.
3. Configuración de Workers con recursos estáticos versionada en el repositorio, con URL limpias (`/galeria` responde `200` y `/galeria.html` redirige como hoy).
4. Cloudflare Web Analytics: ya está activo en producción (la línea base 01-02, del 2026-12-10, observó que Cloudflare inyecta `static.cloudflareinsights.com/beacon.min.js` en las cinco páginas), pero no está en el repositorio. Se decide en una RDA si sigue inyectado por Cloudflare o pasa al HTML versionado, antes del cambio de DNS, y se comprueba que sigue funcionando después de la migración.
5. Despliegue en Workers y cambio de dominio (los ejecuta el desarrollador), con `https://natalia-martinez.pages.dev` y el subdominio `*.workers.dev` del Worker en su comportamiento decidido: no sirven el sitio o redirigen al canónico `https://nataliamartinez.cl`.
6. Verificación de rendimiento contra `linea-base-produccion.md` §1.7.

## Fuera de alcance

- Lógica de servidor en el Worker (formularios, APIs): si aparece, se propone y se revisa el nivel de proceso (RDA-001).
- Cambios de contenido o de diseño.

## Iteraciones

Las seis iteraciones están `Terminada`. Escritas en detalle el 2026-12-10. La 02-02 prevista («Configuración de Workers») se partió en dos (estructura `public/` y configuración) por tamaño, y el despliegue se separó de la verificación de rendimiento; Web Analytics pasa antes del despliegue para que no haya un hueco de registro.

| Iteración | Nombre | Depende de |
| :-------- | :----- | :--------- |
| 02-01 | [Inventario de la configuración actual de Cloudflare Pages](iteracion-02-01-inventario-cloudflare-pages.md) | 01-06 |
| 02-02 | [Sitio publicable en la carpeta `public/`](iteracion-02-02-sitio-en-carpeta-public.md) | 02-01 |
| 02-03 | [Configuración de Workers con recursos estáticos](iteracion-02-03-configuracion-workers.md) | 02-02 |
| 02-04 | [Cloudflare Web Analytics decidido para la migración](iteracion-02-04-web-analytics-para-la-migracion.md) | 02-01 |
| 02-05 | [Despliegue en Workers y cambio de DNS](iteracion-02-05-despliegue-workers-y-dns.md) | 02-03, 02-04 |
| 02-06 | [Rendimiento en Workers contra la línea base](iteracion-02-06-rendimiento-contra-linea-base.md) | 02-05 |

## Decisiones de la épica

- El agente prepara y verifica; el despliegue, el DNS y la configuración del panel de Cloudflare los hace solo el desarrollador (`AGENTS.md`, sección 7). La 02-05 la ejecuta el desarrollador y el agente solo verifica.
- `wrangler` lo ejecuta solo el desarrollador (`dev`, `deploy --dry-run` y `deploy`) y deja la salida en «Evidencia del desarrollador»; la regla de `AGENTS.md` no cambia (decisión del 2026-12-10).
- Cloudflare Pages ejecuta hoy el comando de compilación `pnpm run build` (decisión del 2026-12-10; actualización de RDA-003).
- Se publica la carpeta `public/`, no la raíz del repositorio (decisión del 2026-12-10; RDA nueva en la 02-02).
- La migración se registra como una RDA nueva que reemplaza a RDA-003.
- El trabajo de planificación de la épica se hizo en `main` con autorización expresa del desarrollador (2026-12-10).

## Reglas comunes de la épica

- La primera tarea de la 02-02 agrega `.dev.vars` y `.wrangler/` a `.gitignore`, que hoy no están (editarlo requiere consulta).
- Ninguna iteración cambia el aspecto visual del sitio.
- El proyecto de Pages no se borra hasta que la 02-05 esté verificada: es la vía de reversión.

## Criterio de término

- El sitio responde desde Workers en el dominio de producción, con las cinco páginas y sus recursos sin errores (códigos HTTP y consola medidos).
- URL limpias como hoy, medidas con `curl` en las cinco páginas: `/galeria` responde `200` y `/galeria.html` redirige con `308` a la URL limpia.
- Peso total y número de peticiones por página (Lighthouse) iguales o menores que en `linea-base-produccion.md` §1.7, o en la medición vigente más reciente si hay una posterior, que ya incluye el *beacon* de Web Analytics. No se compara contra §1.2, anterior a la 01-06.
- Lighthouse 12.8.2 móvil, mediana de 3 corridas por página con el mismo comando de la 01-06: ninguna métrica empeora frente a §1.7. Si los rangos [mín.–máx.] se tocan o se solapan, el resultado es «no concluyente» y no se afirma mejora ni empeoramiento.
- Web Analytics sigue registrando visitas después de la migración, según el panel de Cloudflare (evidencia del desarrollador).
- `https://natalia-martinez.pages.dev` y el subdominio `*.workers.dev` del Worker quedan con su comportamiento decidido (desactivados o con redirección al canónico), comprobado con su código HTTP.

## Cierre

Al cerrar la épica se escribe `bitacoras/bitacora-02-cierre.md`, con la revisión al cierre. Aquí solo se enlaza.

- **Bitácora de cierre:** [bitacora-02-cierre.md](bitacoras/bitacora-02-cierre.md)
