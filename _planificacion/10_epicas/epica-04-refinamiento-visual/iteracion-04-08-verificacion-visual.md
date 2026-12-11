# Iteración 04-08 · Verificación integral y cierre visual

- **Épica:** 04 · Refinamiento visual
- **Estado:** Pendiente
- **Rama sugerida:** iteracion/04-08-verificacion-visual
- **Depende de:** 04-02, 04-03, 04-04, 04-05, 04-06, 04-07
- **Especificación:** —
- **Reglas de negocio:** —
- **RDA relacionadas:** RDA-009
- **Hallazgos que cierra:** AUD-02-005, AUD-02-006, AUD-02-008

## Objetivo

Comprobar el sitio completo con el refinamiento aplicado, medirlo contra la línea base y dejar consolidadas las propuestas para `DESIGN.md`.

## Alcance y entregables

- Recorrido completo de las cinco páginas con capturas a 390, 768 y 1440 px, en claro y en oscuro, con y sin movimiento reducido.
- Medición de peso, número de peticiones y CLS por página contra `linea-base-produccion.md` (en local, con la misma herramienta de la línea base).
- Lista de las propuestas para `DESIGN.md` de la épica, revisada para que no se contradigan.

## Tareas

1. Busca con `grep` en los cinco HTML de `public/`: `text-[9px]`, `text-[10px]`, `mix-blend-luminosity`, `shadow-sm`, `cursor-pointer` y `<button` (salvo apariencia y menú).
2. Recorre las cinco páginas solo con teclado: orden de tabulación, foco visible y menú móvil.
3. Toma las capturas del recorrido y revisa consistencia entre páginas (barra, pie, títulos, rótulos, enlaces y fotos).
4. Mide contraste de todos los textos nuevos o reubicados en claro y en oscuro.
5. Mide peso, peticiones y CLS de las cinco páginas y compáralos con la línea base.
6. Revisa las propuestas de la épica en `propuestas-documentos-protegidos.md` y corrige las que se contradigan entre sí.
7. Escribe la bitácora, marca los hallazgos AUD-02 resueltos y actualiza el registro; si es la última iteración, cierra la épica.

## Criterios de aceptación

- [ ] Los `grep` de la tarea 1 no encuentran nada.
- [ ] Las cinco páginas se recorren completas solo con teclado, con foco visible en cada control.
- [ ] Todo texto tiene contraste ≥ 4,5:1 (≥ 3:1 si es grande) en ambos modos (tabla en la bitácora).
- [ ] CLS y peso por página iguales o menores que en la línea base, o la diferencia aceptada por el desarrollador.
- [ ] AUD-02-001 a AUD-02-008 figuran como `Resuelto en 04-NN` en `auditoria-tecnica.md`.

## Fuera de alcance

- Aplicar las propuestas a `DESIGN.md`: lo hace el desarrollador.

## Datos requeridos

### Del cliente

- Ninguno.

### Del desarrollador

- Ninguno.
