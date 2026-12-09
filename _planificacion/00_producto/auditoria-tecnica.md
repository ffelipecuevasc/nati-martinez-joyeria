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

## Hallazgos

| ID | Severidad | Área | Hallazgo | Acción recomendada | Estado |
| :- | :-------- | :--- | :------- | :----------------- | :----- |
| AUD-01-001 | Alta | Contenido | WhatsApp de relleno publicado en `contacto.html` | Reemplazar por el número real o retirar el bloque (corrección fuera de iteración, apenas llegue el dato) | Abierto |
| AUD-01-002 | Media | Navegación | 13 enlaces `href="#"` (redes, términos y `@nataliamartinez.cl`) | Poner las URL reales o retirar los enlaces (Épica 03) | Abierto |
| AUD-01-003 | Media | Imágenes y licencias | 18 imágenes remotas de maqueta; 6 sin licencia documentada | Documentar o reemplazar cada imagen (iteración 01-04) | Abierto |
| AUD-01-004 | Media | Rendimiento | 18 `<img>` sin `width` ni `height` (riesgo de CLS) | Agregar dimensiones y medir el CLS (iteración 01-04) | Abierto |
| AUD-01-005 | Media | SEO | Sin `meta description`, Open Graph ni canonical | Agregarlos con textos aprobados (iteración 01-03) | Abierto |
| AUD-01-006 | Media | Accesibilidad | `contacto.html` sin `<h1>` ni encabezados | Agregar un `<h1>` aprobado (iteración 01-03) | Abierto |
| AUD-01-007 | Baja | Rendimiento | 4 imágenes sin atributo `loading` | Definir `eager` o `lazy` (iteración 01-04) | Abierto |
| AUD-01-008 | Baja | Contenido | Marca inconsistente en `<title>` y pie, y «© 2024» | Confirmar con la clienta (Épica 03) | Abierto |
| AUD-01-009 | Baja | Mantenibilidad | Tokens sin uso y comentario «PROPUESTA» en `tailwind.config.js` | Limpiar sin cambiar el CSS compilado (iteración 01-05) | Abierto |
| AUD-01-010 | Baja | Despliegue | Configuración de Cloudflare no versionada | Documentarla y versionarla (Épica 02) | Abierto |
