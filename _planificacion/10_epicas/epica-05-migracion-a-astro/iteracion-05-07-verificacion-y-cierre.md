# Iteración 05-07 · Verificación integral y documentos protegidos

- **Épica:** 05 · Migración a Astro
- **Estado:** Pendiente
- **Rama sugerida:** iteracion/05-07-verificacion-y-cierre
- **Depende de:** 05-06
- **Especificación:** —
- **Reglas de negocio:** —
- **RDA relacionadas:** RDA de Astro (05-01), RDA de hosting en Workers (Épica 02)
- **Hallazgos que cierra:** —

## Objetivo

Comprobar en producción que el sitio generado con Astro sirve las mismas URL y rinde igual o mejor que la medición vigente de la línea base, y dejar consolidadas las propuestas a los documentos protegidos para que el desarrollador cierre la épica.

## Punto de partida

- El sitio completo se genera con Astro y está desplegado (05-06).
- Las propuestas a `AGENTS.md`, `README.md`, `DESIGN.md` y `.claude/` se registraron iteración por iteración (05-01, 05-02 y 05-06), y algunas pueden estar ya aplicadas.
- La skill con que se generó `.claude/` trae un fragmento para Astro con pnpm (`astro-pnpm`). El desarrollador puede usarlo para regenerar los permisos sin perder los propios, primero en modo simulación.

## Alcance y entregables

- Medición nueva en `linea-base-produccion.md`, con fecha y fuente, sin borrar las anteriores.
- Propuesta consolidada de cambios a los documentos protegidos que siga pendiente, sin duplicar las ya registradas.
- Bitácora de la iteración y, al ser la última de la épica, bitácora de cierre con la revisión al cierre (sección 4.4 de `_planificacion/README.md`).

## Tareas

1. Mide con `curl` en producción las cinco URL limpias, sus `.html`, `/index.html`, la barra final y una ruta inexistente, y compara con el resultado del cierre de la Épica 02.
2. Comprueba con `curl` que `/AGENTS.md`, `/package.json`, `/astro.config.mjs`, `/src/pages/index.astro` y `/static/css/input/styles.css` no responden `200` con su contenido (código y `content-type`).
3. Mide con Playwright el peso transferido y el número de peticiones de cada página a 390 px, y la consola en claro y en oscuro.
4. Mide Lighthouse móvil, mediana de 3 corridas por página, con el mismo comando y versión de la medición vigente, y agrega la sección nueva a `linea-base-produccion.md`.
5. Revisa `propuestas-documentos-protegidos.md`: lista las propuestas de la épica, su estado y lo que falte. Incluye la regeneración de `.claude/` con el fragmento `astro-pnpm` (por ejemplo, `preparar_claude.py --stack astro-pnpm --nivel pequeno --actualizar --simular`), que ejecuta el desarrollador.
6. Busca en `AGENTS.md`, `README.md` y `DESIGN.md` las menciones que quedaron obsoletas (`git grep` de `http.server`, `static/css/output`, `public/*.html`, `pnpm run build` como compilación de Tailwind) y regístralas en la propuesta consolidada.
7. Escribe la bitácora, actualiza el registro y, si las iteraciones anteriores están `Terminada`, sigue con el cierre de la épica.

## Criterios de aceptación

- [ ] Las cinco URL limpias responden `200` y sus `.html`, `/index.html` y la barra final redirigen igual que al cierre de la Épica 02 (`curl -w '%{http_code} %{redirect_url}'`).
- [ ] Ningún archivo interno de la tarea 2 responde `200` con su contenido.
- [ ] Peso total y peticiones por página iguales o menores que la medición vigente de `linea-base-produccion.md`, por página.
- [ ] Lighthouse móvil sin métricas que empeoren frente a la medición vigente; si los rangos se solapan, se anota «no concluyente».
- [ ] Consola sin errores en las cinco páginas, en claro y en oscuro.
- [ ] `git grep` de la tarea 6 sin menciones obsoletas fuera de las propuestas registradas.
- [ ] Sección nueva en `linea-base-produccion.md`, con fecha y fuente.

## Fuera de alcance

- Aplicar las propuestas a los documentos protegidos (lo hace el desarrollador).
- Corregir hallazgos de rendimiento que no vengan de la migración: se anotan como propuesta.

## Datos requeridos

### Del cliente

- Ninguno.

### Del desarrollador

- Aplicar o descartar las propuestas de la épica antes del cierre.
