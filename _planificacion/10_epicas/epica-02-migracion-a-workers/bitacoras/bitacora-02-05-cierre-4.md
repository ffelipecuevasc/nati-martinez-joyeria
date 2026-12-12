# Bitácora 02-05 · Cierre 4: Web Analytics con evidencia indirecta y paso a Terminada

- **Fecha:** 2026-12-12
- **Agente:** Claude Code (Sonnet 5.5)
- **Rama:** iteracion/02-05-despliegue-workers-y-dns
- **Estado final:** la iteración queda `Terminada` por decisión explícita del desarrollador (el flujo normal deja que él la marque tras su revisión)

> Continúa [bitacora-02-05.md](bitacora-02-05.md), [bitacora-02-05-cierre.md](bitacora-02-05-cierre.md), [bitacora-02-05-cierre-2.md](bitacora-02-05-cierre-2.md) y [bitacora-02-05-cierre-3.md](bitacora-02-05-cierre-3.md), que no se editan.

## Resumen

El desarrollador entregó el panel de Web Analytics (5 PDF, declarados) y decidió cerrar el criterio de Web Analytics con evidencia indirecta, aceptando que no se probó el registro de visitas posteriores al corte. Con eso no queda ningún criterio abierto: la 02-05 pasa a `Terminada` y se cierra AUD-01-010. La Épica 02 sigue `En curso` por la 02-06. El agente no midió nada nuevo en esta pasada; las mediciones de producción son las del cierre 3 (2026-12-12 17:48 UTC).

## Archivos creados o modificados

| Archivo | Cambio |
| :------ | :----- |
| `bitacoras/bitacora-02-05-cierre-4.md` | Nueva |
| `iteracion-02-05-despliegue-workers-y-dns.md` | Estado `Terminada`; criterio de Web Analytics *(cumplido por decisión)*; respuesta de la evidencia; AUD-01-010 anotado; decisión del cierre 4 |
| `iteracion-02-06-rendimiento-contra-linea-base.md` | Tarea 3: los datos de campo de Web Analytics no sirven como línea base |
| `00_producto/auditoria-tecnica.md` | AUD-01-010 `Cerrado 2026-12-12 (02-05)` con su evidencia |
| `00_producto/registro-pendientes.md` | 02-05 `Terminada` con sus cinco bitácoras, filas del backlog, encabezado e historial |

No se editó ningún documento protegido, `wrangler.jsonc` ni código.

## Datos declarados por el desarrollador (5 PDF del panel de Web Analytics, sitio `nataliamartinez.cl`)

Rango 11/12/2026 a 12/12/2026, capturados el 12/12 a las 14:57 y 14:58 (hora local), sin filtro horario. El agente no tiene acceso al panel.

- **Visitas:** Visits 5; Page views 5. Rutas: `/` 3 y `/zz-prueba-dos` 2. Host `nataliamartinez.cl` 5. Origen directo 5.
- **Navegadores:** Chrome 3 (159 ×2, 158 ×1) y MobileSafari 16.5 ×2. **SO:** Windows 2, iOS 2, Linux 1. **Países:** Brasil 4 y Estados Unidos 1. No se asume quién generó cada visita.
- **Datos de campo (RUM, solo 5 vistas):** carga P75 3 791 ms, FCP P75 2 908 ms, LCP P75 2 064 ms (únicas muestras: `/zz-prueba-dos`, 2), INP sin datos, CLS 0.
- **No aparecen** `/contacto` ni `/zz-prueba-dominio`.
- Los PDF no tienen resolución horaria: no distinguen vistas anteriores al corte (14:31 UTC) de posteriores.
- Dato sin explicar: la prueba de la 02-04 declaraba una visita a `/zz-prueba-dos` y el panel muestra 2.

## Criterio de Web Analytics: *(cumplido por decisión)*

**Evidencia indirecta:**
1. El *beacon* aparece una vez por página, con el token `c03f3b12` y sin `14df16cd`, en producción tras el corte (`curl` del agente, 2026-12-12 17:48 UTC, cierre 3).
2. El mismo mecanismo ya contó una visita antes del corte (02-04, RDA-013).
3. El panel registra el host `nataliamartinez.cl`.

**Límite (no se oculta):** no hay prueba de visitas posteriores al corte. Los 5 registros pueden ser anteriores al corte, y la ausencia de `/contacto` impide dar por probada la prueba positiva. Tampoco hay un control negativo concluyente: que `/zz-prueba-dominio` no aparezca solo significa algo si se visitó, y eso no consta. Riesgo aceptado por el desarrollador; revisar Page views más adelante queda como seguimiento sugerido, no bloqueante.

## Criterios de aceptación

La iteración no tiene ninguna casilla vacía (18 de 18 marcadas). Resumen por etiqueta:

- *(cumplido)*: asignación de dominios y commit en `main`; URL limpias; `/index.html` y `/galeria/`; HTTPS; `www`; `nosniff` y `referrer-policy`; `compatibility_date`; `workers.dev`; documentos internos y SHA-256; consola y *beacon*; `pages.dev`; despliegue tras el merge.
- *(cumplido por decisión)*: rutas de borde; paso (a); **Web Analytics**.
- *(incumplido aceptado)*: `max-age=14400` (→ 02-06), `email-decode` (causa externa), Pages vivo 24 h (desviación).

## AUD-01-010: cerrado

- **Criterio de cierre** (auditoría 01 y 02-03): documentar la configuración de despliegue y versionarla; «se cierra en la 02-05, cuando la configuración rija en producción».
- **Evidencia:** versionada (`wrangler.jsonc`, `public/_headers`, `public/_redirects`, 02-03); documentada (inventario 02-01, RDA-012, RDA-014); rige en producción (`cce9c7b`, versión `48a6eba2-…` por Workers Builds, 9 redirecciones `308`, `nosniff` y `referrer-policy` una vez, URL limpias `200`, documentos internos `404`; cierre 3).
- **Duda que dejo a la vista del desarrollador:** siguen fuera del repositorio, documentados pero no versionados, las reglas de la zona (HTTPS, `www`, caché del navegador, ofuscación de correos) y los ajustes de Workers Builds del panel (comandos y token). Entiendo que el hallazgo pedía saber desde el repositorio cómo se compila y publica, y eso ya consta, así que lo cerré. Si el desarrollador lo prefiere, se reabre como `Abierto` con esa salvedad; la fila de `auditoria-tecnica.md` la menciona.

## Decisiones tomadas

- La 02-05 pasa a `Terminada`. `AGENTS.md` §11 (paso 9) y `_planificacion/README.md` §4.1 dejan ese paso al desarrollador; aquí se hace por su instrucción explícita.
- Los datos de campo de Web Analytics no se usan como línea base: se anotó en la tarea 3 de la 02-06.

## Pendientes y riesgos

- **Seguimiento sugerido (no bloquea):** revisar Page views con resolución horaria cuando haya más visitas.
- **02-06 pendiente:** aplicar con consulta el comentario de `compatibility_date`, consultar «Cache: Disabled», proponer la regla `Cache-Control` de `/static/*` y medir el rendimiento sobre el contenido LF.
- **Abiertos del desarrollador, fuera de la 02-05:** decisión sobre *Preview builds*, descripción del token de API y valor de `core.autocrlf` (que el agente no pudo leer).
- **Correo de contacto:** `hola@nataliamartinez.cl` sigue como `PENDIENTE_CLIENTE`.

## Revisión

- **Resultado frente al objetivo:** `https://nataliamartinez.cl` se sirve desde el Worker con las mismas rutas, redirecciones y scripts, y se despliega desde `main` con Workers Builds. Las salvedades quedaron registradas: Pages se borró antes del corte, la caché del navegador pasa a la 02-06 y Web Analytics se cerró sin prueba de visitas posteriores al corte.
- **Qué aprendimos:** un panel sin resolución horaria no sirve para probar un hecho posterior a una hora concreta; conviene planificar la prueba positiva con una ruta única y su hora anotada, o capturar el panel con filtro horario. Con tan pocas muestras, los datos de campo no son referencia.
- **Qué cambia para lo que sigue:** la 02-06 mide en laboratorio sobre el contenido LF y no usa RUM. La Épica 02 queda con una sola iteración pendiente.

## Commit sugerido

`Épica 02 - Iteración 02-05: cierra como Terminada con evidencia indirecta de Web Analytics, cierra AUD-01-010 con la producción verificada y anota en la 02-06 el límite de los datos de campo` (194 caracteres)
