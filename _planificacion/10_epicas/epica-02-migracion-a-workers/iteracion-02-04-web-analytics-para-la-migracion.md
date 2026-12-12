# Iteración 02-04 · Cloudflare Web Analytics decidido para la migración

- **Épica:** 02 · Migración a Cloudflare Workers y Web Analytics
- **Estado:** Terminada
- **Rama sugerida:** iteracion/02-04-web-analytics-para-la-migracion
- **Depende de:** 02-01
- **Especificación:** —
- **Reglas de negocio:** —
- **RDA relacionadas:** RDA-003; RDA-012; RDA-013 (nueva, de esta iteración)
- **Hallazgos que cierra:** —

## Objetivo

Versionar en el HTML el *beacon* de Cloudflare Web Analytics con el token del sitio `nataliamartinez.cl`, para que siga registrando visitas cuando el sitio se sirva desde Workers y no haya días sin registro.

**Iteración obligatoria:** debe quedar `Terminada` antes del paso 2 de la 02-05 (quitar el dominio del proyecto de Pages). Motivo: la 02-01 confirmó que el proyecto de Pages inyecta su propio *beacon*, así que ese desaparece en cuanto el dominio deja Pages; el del repositorio, no.

## Punto de partida

- Línea base 01-02: Cloudflare inyecta `static.cloudflareinsights.com/beacon.min.js` en las cinco páginas; el repositorio no lo incluía.
- La 02-01 confirmó con el panel (2026-12-10) que Web Analytics está activado desde el proyecto de Pages («Web analytics is enabled») y que el *beacon* publicado lleva el comentario «Cloudflare Pages Analytics» (bitácora 02-01, tablas 1 y 6).
- **Hallazgo del panel (2026-12-11, declarado por el desarrollador) que corrige la 02-01:** existen **dos** sitios de Web Analytics.
  1. El sitio creado por Pages: cubre `natalia-martinez.pages.dev` y `nataliamartinez.cl`, se administra desde Pages y su token es `14df16cd…ffda`. Es el que lleva hoy el *beacon* de producción (relación inferida del comentario y del token publicado).
  2. Un sitio `nataliamartinez.cl` con token propio (`c03f3b12…4667`), que estaba en «Automatic setup» («Enable, excluding visitor data in the EU») y con 0 vistas. Esto contradice la frase «la zona no lo activa por separado» de la 02-01 (bitácora 02-01, línea 33, que no se edita). Por qué ese modo no inyectaba nada mientras Pages inyectaba el suyo no se ha determinado.
  El desarrollador dejó el segundo sitio en «Enable with JS Snippet installation», con lo que la inyección automática queda apagada, y Cloudflare entregó el *snippet*.
- AGENTS.md §9.13: agregar un script de terceros requiere consulta; el *beacon* ya se carga hoy y la consulta la resolvió el desarrollador al decidir la RDA-013.

## Decisión (RDA-013)

Opción **B2**: *snippet* manual versionado con el token del sitio `nataliamartinez.cl`, no el del sitio de Pages. Opciones evaluadas:

| Opción | Qué es | Resultado |
| :----- | :----- | :-------- |
| A1 | Inyección automática en la zona (el sitio `nataliamartinez.cl` en «Automatic setup») | Descartada: nada queda en el repositorio, que es lo que la épica busca evitar; era el estado del sitio con 0 vistas |
| A2 | Reutilizar el sitio de Pages sin tocar el HTML | Descartada: ese sitio se administra desde el proyecto de Pages, que la 02-05 deja de usar |
| B1 | *Snippet* versionado con el token del sitio de Pages | Descartada: conserva el historial, pero ata el registro al ciclo de vida del proyecto de Pages |
| **B2** | *Snippet* versionado con el token del sitio `nataliamartinez.cl` | **Elegida:** no depende del proyecto de Pages, evita la inyección automática duplicada y queda en el repositorio |

Consecuencias que se anotan a propósito:

- El historial del sitio de Pages queda en su propio panel; el sitio `nataliamartinez.cl` parte de cero.
- El *snippet* manual también mide a visitantes de la UE, que el modo anterior («excluding visitor data in the EU») excluía.
- **Traslape hasta la 02-05:** mientras Pages siga sirviendo el dominio, inyecta su propio *beacon*, así que cada página tiene dos (el manual y el del sitio de Pages). No es un defecto. Medido en producción el 2026-12-12 (`bitacora-02-04-produccion.md`): el manual va antes de `index.js` y el de Pages, con `defer`, después.
- **Datos del sitio `nataliamartinez.cl` (criterio de esta iteración, cumplido):** En una prueba del desarrollador (declarada por él, 2026-12-12), una visita desde su navegador, sin bloqueador, a `https://nataliamartinez.cl/zz-prueba-dos` con Pages sirviendo y las dos etiquetas presentes: unos 10 minutos después la ruta apareció solo en el sitio `nataliamartinez.cl` (`c03f3b12…`) y no en el sitio de Pages (`14df16cd…`). Es una sola prueba y no se generaliza: lo observado es que, en esa visita, el *snippet* manual contó y el de Pages no. El desarrollador declara que el sitio de Pages dejó de contar desde el despliegue; su historial queda en su propio panel.

## Alcance y entregables

- RDA-013 «Web Analytics con *snippet* manual versionado» en `decisiones.md`, con su fila en la tabla índice.
- El *snippet* oficial, idéntico en las cinco páginas de `public/`, al final del `<body>` y antes del módulo propio (`index.js`), copiado exactamente con sus comentarios:

```html
<!-- Cloudflare Web Analytics --><script type='module' src='https://static.cloudflareinsights.com/beacon.min.js' data-cf-beacon='{"token": "c03f3b12e641411e8f10ea345a404667"}'></script><!-- End Cloudflare Web Analytics -->
```

- Propuesta P-012 a `AGENTS.md` §9.8 y §9.13.
- Pasos para la 02-05 en `bitacora-02-04.md` y ajustes de la propia 02-05.

## Plan técnico

- **Sin cambios al *snippet*:** no se pasa a `defer` ni se mueve al `<head>`. Es `type='module'` (los módulos se ejecutan diferidos por defecto) y va al final del `<body>`. No es JavaScript en línea (AGENTS.md §9.6): es un script externo con un atributo `data-`.
- **Duplicado:** una página del repositorio lleva exactamente un *beacon*. En producción, mientras Pages inyecte el suyo, habrá dos hasta el cambio de DNS; después del cambio, uno (02-05).
- **Token:** el token de Web Analytics es público (va en el HTML de cualquier sitio que lo use); no es un secreto. En la documentación se abrevia (`c03f3b12…4667`); el HTML lleva el completo.
- **Rendimiento:** el *beacon* ya está en la línea base §1.7 (Lighthouse lo cuenta en peso y peticiones). Mantenerlo permite comparar la 02-06 sin ajustes.
- **CSS:** `pnpm run build` agrega `.static{position:static}` (24 B) porque Tailwind lee la palabra `static` de `static.cloudflareinsights.com` como una clase. No tiene efecto visual (es el valor por defecto) y no hay elementos con esa clase. El desarrollador la aceptó el 2026-12-12 (sin `blocklist`, sin tocar `tailwind.config.js`): observación cerrada. El SHA-256 de referencia del CSS pasa a `415e474d…d6e0` (31 910 B; la anterior, `e681b79f…3cc6`).

## Tareas

1. Lee las respuestas del desarrollador sobre la activación actual y los hallazgos del panel (2026-12-11).
2. Reescribe esta iteración con la decisión B2 y registra la RDA-013.
3. Agrega el *snippet* en las cinco páginas (`public/*.html`), idéntico, antes del módulo propio.
4. Verifica en local: una etiqueta `static.cloudflareinsights.com/beacon.min.js` por página (`curl` y conteo) y consola de Playwright solo con el *beacon* bloqueado por `--allowed-origins`.
5. Documenta el traslape y escribe en la bitácora los pasos que el desarrollador seguirá en la 02-05.
6. Registra la propuesta a `AGENTS.md` (P-012) y ajusta la 02-05.
7. Tras la publicación, mide con `curl` el *beacon* en producción y registra el conteo real en `bitacora-02-04-produccion.md` (hecho el 2026-12-12).
8. Incorpora la prueba del desarrollador en el panel y cierra la iteración (hecho el 2026-12-12).

## Tareas del desarrollador

1. Dejar el sitio `nataliamartinez.cl` en «Enable with JS Snippet installation». **Hecho el 2026-12-11.**
2. Mantener ese modo (no volver a «Automatic setup»: volvería la inyección automática y el *beacon* se duplicaría).
3. No eliminar el sitio de Web Analytics del proyecto de Pages ni el proyecto: conservan el historial y la reversión de la 02-05.
4. Revisar la iteración y publicarla. **Hecho:** el trabajo se commiteó directamente en `main` (`031ceb3`), sin rama de iteración, y Pages lo desplegó; después se creó la rama `iteracion/02-04-web-analytics-para-la-migracion` para este cierre.
5. Probar en el panel qué sitio cuenta una visita durante el traslape. **Hecho el 2026-12-12** (resultado arriba).

## Criterios de aceptación

- [x] RDA-013 en `decisiones.md` con la opción B2, la decisión del desarrollador y su fila en la tabla índice (cita la RDA-012).
- [x] `grep -c 'static.cloudflareinsights.com/beacon.min.js' public/*.html` da 1 en cada una de las cinco páginas, y la línea completa del *snippet* es idéntica en las cinco (`grep -c -F` con el texto exacto). Medido el 2026-12-12: 1 en cada una.
- [x] En local, la consola de las cinco páginas solo muestra el error esperado del *beacon* bloqueado por `--allowed-origins` (línea base §1.3) y la red registra una sola petición a `beacon.min.js`. Medido el 2026-12-12: un error por página, `ERR_BLOCKED_BY_CLIENT`, a 390 px en las cinco, a 768 px en el inicio y a 1440 px en la galería.
- [x] El traslape está documentado (decisión de arriba y bitácora) y la confirmación de datos en el sitio `nataliamartinez.cl` pasa a la 02-05.
- [x] Pasos para la 02-05 escritos en la bitácora, con el momento de cada uno respecto del cambio de dominio y la verificación que los comprueba, y la 02-05 ajustada.
- [x] Propuesta P-012 registrada en `propuestas-documentos-protegidos.md`.
- [x] Conteo real del *beacon* en el HTML publicado (`curl`, 2026-12-12 03:58 UTC, tras comprobar que corre `031ceb3` con el SHA-256 del CSS): 2 por página en las cinco, el manual (`c03f3b12…4667`) antes de `index.js` y el de Pages (`14df16cd…ffda`) después. Detalle en `bitacora-02-04-produccion.md`.
- [x] Confirmación de datos en el sitio `nataliamartinez.cl`: la ruta `/zz-prueba-dos` apareció en ese sitio y no en el de Pages (prueba única, declarada por el desarrollador el 2026-12-12). Ya no es tarea de la 02-05.
- [x] La iteración queda `Terminada` antes de que el desarrollador quite el dominio del proyecto de Pages: cerrada el 2026-12-12; el paso 2 de la 02-05 no se ha ejecutado (el dominio sigue sirviéndolo Pages, con `200`).

## Riesgos

- Doble conteo si conviven el *snippet* manual y la inyección automática de la zona: se evita manteniendo el modo «JS Snippet» y se detecta contando el *beacon* en el HTML publicado.
- Durante el traslape (hasta la 02-05) hay dos *beacons* por página. En la única prueba hecha contó solo el manual; no se sabe si siempre es así. El historial del sitio de Pages queda en su panel.
- Hueco de registro si se cambia el DNS antes de fusionar esta iteración: por eso va antes de la 02-05.
- Un cambio de dominio de prueba (02-05) puede quedar fuera del *hostname* configurado del sitio `nataliamartinez.cl` y no registrarse: se revisa en el panel antes de usarlo.

## Fuera de alcance

- Agregar otra analítica o eventos personalizados.
- Cambiar el DNS o el panel (02-05).
- Evitar la clase `.static` con un `blocklist` de Tailwind: observación cerrada, el desarrollador la acepta.

## Datos requeridos

### Del cliente

- Ninguno.

### Del desarrollador

- Decisión B2 y token: **entregados el 2026-12-12** (en el *snippet* de arriba).
- Aviso para medir en producción y prueba en el panel: **entregados el 2026-12-12**.
