# Iteración 01-05 · Limpieza de tokens sin uso

- **Épica:** 01 · Estabilización y medición
- **Estado:** En revisión
- **Rama sugerida:** iteracion/01-05-limpieza-de-tokens
- **Depende de:** —
- **Especificación:** —
- **Reglas de negocio:** —
- **RDA relacionadas:** RDA-004, RDA-006
- **Hallazgos que cierra:** AUD-01-009

## Objetivo

Retirar de `tailwind.config.js` los tokens que el sitio no usa y el comentario «PROPUESTA» de `brand.deep`, con un CSS compilado idéntico al actual.

## Punto de partida

- `fontFamily.script` y `fontFamily.nav` existen en `tailwind.config.js` y, según RDA-006, no se usan.
- `brand.deep` lleva el comentario «PROPUESTA», aunque ya está aceptado (RDA-005).
- `brand.light` **se conserva**: `DESIGN.md` lo documenta como color del medallón del favicon.

## Alcance y entregables

- `tailwind.config.js` sin `script`, `nav` ni el comentario «PROPUESTA».
- Propuesta de ajuste de `DESIGN.md` (secciones 3 y 9) para que no nombre tokens que ya no existen.

## Tareas

1. Confirma con `grep` sobre `*.html` y `static/` que no hay usos de `font-script` ni `font-nav`.
2. Guarda la lista de selectores del CSS compilado actual (`pnpm run build` y extracción de selectores).
3. Con aprobación (editar `tailwind.config.js` requiere consulta), quita `script` y `nav` de `fontFamily` y el comentario «PROPUESTA».
4. Ejecuta `pnpm run build` y compara el CSS nuevo con el anterior.
5. Registra en `propuestas-documentos-protegidos.md` los cambios para `DESIGN.md`, secciones 3 y 9.
6. Agrega una línea de actualización en RDA-004 y RDA-006, escribe la bitácora y actualiza `auditoria-tecnica.md` y el registro.

## Criterios de aceptación

- [x] `grep` no encuentra `font-script` ni `font-nav` en `*.html`, `static/` ni `tailwind.config.js`.
- [x] `git diff --stat static/css/output/tailwind.css` no muestra cambios después de `pnpm run build`.
- [x] `pnpm run build` termina sin errores ni la advertencia `No utility classes were detected`.
- [x] La propuesta para `DESIGN.md` está registrada.

## Fuera de alcance

- Cambiar valores de color, fuentes en uso o roles semánticos.

## Datos requeridos

### Del cliente

- Ninguno.

### Del desarrollador

- Ninguno.
