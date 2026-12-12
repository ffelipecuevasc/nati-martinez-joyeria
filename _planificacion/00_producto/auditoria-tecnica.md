# Auditoría técnica

Índice de las auditorías del proyecto y estado de todos sus hallazgos. Cada auditoría completa vive en `auditorias/auditoria-NN.md` y no se edita después de entregada; **el estado de los hallazgos se actualiza solo aquí**.

- **Numeración:** antes de agregar una auditoría, revisa el último número de la tabla «Auditorías» y suma uno. La primera auditoría reemplaza la fila «—» de cada tabla. Los hallazgos usan `AUD-NN-MMM` (auditoría y correlativo) y nunca se reutilizan.
- **Cierre:** un hallazgo se marca `Resuelto en XX-YY` o `Resuelto en RDA-XXX`, con la evidencia mínima. `Riesgo aceptado` solo si el desarrollador lo aceptó y consta dónde.
- **Severidad:** Alta (bloquea la publicación o afecta al usuario o al negocio), Media (afecta calidad o rendimiento), Baja (mejora).

---

## Auditorías

| N.º | Fecha | Título | Alcance | Archivo |
| :-- | :---- | :----- | :------ | :------ |
| 01 | 2026-12-08 | Revisión inicial del código | Código del commit `7817753` (rama `main`) y documentación anterior | [auditoria-01.md](auditorias/auditoria-01.md) |
| 02 | 2026-12-08 | Revisión de diseño del sitio | Diseño, interacción y jerarquía visual de las cinco páginas (commit `7817753`) | [auditoria-02.md](auditorias/auditoria-02.md) |

## Hallazgos

| ID | Severidad | Área | Hallazgo | Acción recomendada | Estado |
| :- | :-------- | :--- | :------- | :----------------- | :----- |
| AUD-01-001 | Alta | Contenido | WhatsApp de relleno publicado en `contacto.html` | Reemplazar por el número real o retirar el bloque (corrección fuera de iteración, apenas llegue el dato) | Abierto |
| AUD-01-002 | Media | Navegación | 13 enlaces `href="#"` (redes, términos y `@nataliamartinez.cl`) | Poner las URL reales o retirar los enlaces (Épica 03) | Abierto |
| AUD-01-003 | Media | Imágenes y licencias | 18 imágenes remotas de maqueta; 6 sin licencia documentada | Documentar o reemplazar cada imagen (iteración 01-04) | Cerrado 2026-12-10 (01-04): inventario de las 11 fotos, todas marcadores de posición hasta la Épica 03; Unsplash provisional y las 2 de `lh3` con riesgo aceptado por el desarrollador; propuesta P-006; [bitácora](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-04.md) |
| AUD-01-004 | Media | Rendimiento | 18 `<img>` sin `width` ni `height` (riesgo de CLS) | Agregar dimensiones y medir el CLS (iteración 01-04) | Cerrado 2026-12-10 (01-04): 0 de 18 `<img>` sin `width`/`height` (medidos sobre la URL); CLS de Lighthouse 0,000 en 15/15 corridas; [bitácora](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-04.md) |
| AUD-01-005 | Media | SEO | Sin `meta description`, Open Graph ni canonical | Agregarlos con textos aprobados (iteración 01-03) | Cerrado 2026-12-10 (01-03): cada etiqueta aparece 1 vez en las cinco páginas; [bitácora](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-03.md) |
| AUD-01-006 | Media | Accesibilidad | `contacto.html` sin `<h1>` ni encabezados | Agregar un `<h1>` aprobado (iteración 01-03) | Cerrado 2026-12-10 (01-03): `<h1 class="sr-only">Contacto</h1>`, presente en el árbol de accesibilidad; título visible en la 04-07; [bitácora](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-03.md) |
| AUD-01-007 | Baja | Rendimiento | 4 imágenes sin atributo `loading` | Definir `eager` o `lazy` (iteración 01-04) | Cerrado 2026-12-10 (01-04): eran 5, no 4 (también el marco de `index.html`); 0 de 18 `<img>` sin `loading`; [bitácora](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-04.md) |
| AUD-01-008 | Baja | Contenido | Marca inconsistente en `<title>` y pie, y «© 2024» | Confirmar con la clienta (Épica 03) | Abierto |
| AUD-01-009 | Baja | Mantenibilidad | Tokens sin uso y comentario «PROPUESTA» en `tailwind.config.js` | Limpiar sin cambiar el CSS compilado (iteración 01-05) | Cerrado 2026-12-10 (01-05): `font-script`, `font-nav` y «PROPUESTA» retirados; `git grep` sin resultados; SHA-256 del CSS idéntico antes y después (`E681B79F…3CC6`); [bitácora](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-05.md) |
| AUD-01-010 | Baja | Despliegue | Configuración de Cloudflare no versionada | Documentarla y versionarla (Épica 02) | Cerrado 2026-12-12 (02-05): la configuración está versionada (`wrangler.jsonc`, `public/_headers`, `public/_redirects`; 02-03), documentada (inventario de la 02-01, RDA-012 y RDA-014) y rige en producción: Workers Builds despliega `main` (commit `cce9c7b`, versión `48a6eba2-…`), las 9 redirecciones dan `308`, `nosniff` y `referrer-policy` llegan una vez, las URL limpias dan `200` y los documentos internos `404` (`curl`, 2026-12-12 17:48 UTC). Fuera del repositorio quedan, documentadas pero no versionadas, las reglas de la zona (HTTPS, `www`, caché del navegador, ofuscación de correos) y los ajustes de Workers Builds del panel (comandos, token); [bitácora](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-05-cierre-4.md) |
| AUD-02-001 | Media | Navegación | «Explorar catálogo completo» lleva a contacto | Enlazar a `galeria.html` (iteración 04-04) | Abierto |
| AUD-02-002 | Media | Interacción | 8 botones sin acción en inicio y galería | Convertirlos en enlaces (iteraciones 04-05 y 04-06) | Abierto |
| AUD-02-003 | Media | Interacción | Leyendas de obras solo visibles al pasar el mouse | Leyendas visibles y obras como enlaces (iteración 04-04) | Abierto |
| AUD-02-004 | Media | Accesibilidad | Jerarquía de encabezados con saltos | Un `h2` por sección y citas como `blockquote` (iteraciones 04-05 y 04-06) | Abierto |
| AUD-02-005 | Baja | Legibilidad | 44 rótulos de 9 y 10 px | Mínimo 11 px (iteraciones 04-01 a 04-07) | Abierto |
| AUD-02-006 | Baja | Diseño | Rótulos sobre los títulos y numeración en el taller | Retirarlos (iteraciones 04-03 a 04-07) | Abierto |
| AUD-02-007 | Baja | Diseño | Filtros que apagan 15 imágenes y 3 sombras | Tratamiento único sin sombras (iteración 04-01) | Abierto |
| AUD-02-008 | Baja | Diseño | Composición plana del inicio y portada sin acción | Refinamiento del inicio (iteraciones 04-03 a 04-05) | Abierto |
