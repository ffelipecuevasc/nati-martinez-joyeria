# Épica 01 · Estabilización y medición

- **Estado:** Pendiente
- **Objetivo:** dejar al agente verificando el sitio en un navegador real con permisos restringidos, medir la línea base de producción y cerrar los hallazgos técnicos de la Auditoría 01 que no dependen de datos de la clienta.

## Alcance

1. Playwright MCP configurado con uso restringido (RDA-008).
2. Línea base de producción medida en `00_producto/linea-base-produccion.md`.
3. Metadatos para buscadores y redes (`meta description`, Open Graph y canonical) y `<h1>` en contacto (AUD-01-005, AUD-01-006).
4. Imágenes con dimensiones explícitas, carga diferida correcta e inventario de licencias (AUD-01-003, AUD-01-004, AUD-01-007).
5. Limpieza de tokens sin uso en `tailwind.config.js` (AUD-01-009).
6. Reducción de la fuente de íconos Material Symbols a los íconos en uso, con `icon_names` (hallazgo de la línea base 01-02, decisión del desarrollador del 2026-12-10).

## Fuera de alcance

- La migración a Cloudflare Workers y Web Analytics (Épica 02).
- Los datos de contacto, redes, marca, año y fotografías reales de la clienta (Épica 03 y la corrección de AUD-01-001).
- Cambios de diseño: paleta, tipografía o componentes.

## Iteraciones

| Iteración | Nombre |
| :-------- | :----- |
| 01-01 | Playwright MCP con uso restringido |
| 01-02 | Línea base de producción |
| 01-03 | Metadatos y encabezado de contacto |
| 01-04 | Dimensiones, carga y licencias de las imágenes |
| 01-05 | Limpieza de tokens sin uso |
| 01-06 | Reducción de la fuente de íconos (depende de 01-02; la 04-01 depende de ella) |

## Decisiones de la épica

- Ninguna iteración cambia el aspecto visual del sitio: toda diferencia visible en las capturas antes y después es un error, salvo la que el criterio de la iteración declara.
- RDA-008: Playwright MCP con uso restringido (se acepta al aprobar la iteración 01-01).

## Reglas comunes de la épica

- Toda mejora que promete un efecto medible (peso, CLS, LCP) se compara contra `linea-base-produccion.md`.
- Los textos visibles nuevos (descripciones, `<h1>`, `alt`) se proponen en la iteración y se publican solo con la aprobación del desarrollador.

## Criterio de término

- Las seis iteraciones están `Terminada`.
- `linea-base-produccion.md` tiene cifras con fecha y fuente para las cinco páginas.
- AUD-01-003 a AUD-01-007 y AUD-01-009 figuran como `Resuelto en 01-NN` en `auditoria-tecnica.md`, o como `Riesgo aceptado` con su constancia.

## Cierre

Al cerrar la épica se escribe `bitacoras/bitacora-01-cierre.md`, con la revisión al cierre. Aquí solo se enlaza.

- **Bitácora de cierre:** —
