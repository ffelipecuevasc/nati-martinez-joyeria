# Iteración 01-02 · Línea base de producción

- **Épica:** 01 · Estabilización y medición
- **Estado:** En revisión
- **Rama sugerida:** iteracion/01-02-linea-base-produccion
- **Depende de:** 01-01
- **Especificación:** —
- **Reglas de negocio:** —
- **RDA relacionadas:** RDA-003, RDA-008
- **Hallazgos que cierra:** —

## Objetivo

Medir el sitio publicado en Cloudflare Pages y dejar sus cifras en `00_producto/linea-base-produccion.md`, para comparar contra ellas cada mejora de esta épica y la migración a Workers.

## Alcance y entregables

- `00_producto/linea-base-produccion.md`, creado con su plantilla, con cifras de las cinco páginas, su fecha y su fuente.
- El estado HTTP de cada imagen remota, como insumo de la iteración 01-04.

## Tareas

1. Crea `00_producto/linea-base-produccion.md` con `_planificacion/plantillas/linea-base-produccion.md`.
2. Con Playwright MCP, abre cada una de las cinco páginas de producción a 390 px, en una sesión limpia, y registra el número de peticiones y lo que las herramientas permitidas informen del peso transferido, separado por tipo (HTML, CSS, JavaScript, fuentes, imágenes).
3. Registra los errores de consola de cada página (cantidad y tipo, sin datos personales).
4. Comprueba el estado HTTP de las 18 imágenes remotas (16 usos de 8 fotos de Unsplash y 2 de `lh3.googleusercontent.com`) y anota cuáles responden y cuáles no.
5. Compara el peso de `static/css/output/tailwind.css` del repositorio con el que entrega producción, para saber si Cloudflare publica el archivo versionado.
6. Para LCP, CLS, INP y el puntaje de Lighthouse móvil, propón la herramienta (por ejemplo `pnpm dlx lighthouse`, que requiere consulta); si no se aprueba, pídelos en «Evidencia del desarrollador» con los pasos de PageSpeed Insights.
7. Lo que no se pueda medir va en «Lo que no se pudo medir», con su marcador `PENDIENTE_DESARROLLADOR` y su fila en el registro. No se estima nada.
8. Escribe la bitácora y actualiza el registro.

## Criterios de aceptación

- [x] `linea-base-produccion.md` tiene, para cada una de las cinco páginas, número de peticiones y peso transferido (o el motivo por el que no se midió), con fecha y fuente. Evidencia: tabla 1.2 (Playwright + `curl`, 2026-12-10).
- [x] La tabla de imágenes remotas tiene las 18 imágenes con su código HTTP. Evidencia: tabla 1.5, 18 filas obtenidas con `grep` sobre `*.html`, todas `200`.
- [x] Hay una cifra de LCP, CLS y Lighthouse móvil por página, o su pedido en «Evidencia del desarrollador». Evidencia: tabla 1.6 (Lighthouse 12.8.2, aprobado por el desarrollador; mediana y rango de 3 corridas por página). INP, que no es criterio, queda pedido abajo.
- [x] El documento no contiene datos personales: solo conteos, tamaños, tiempos, fechas y estados. Evidencia: revisado; no cita correos, teléfonos ni contenido de las páginas.

## Evidencia del desarrollador

- **Fecha y hora de las pruebas:** 2026-12-10 17:40–18:03 UTC
- **Commit desplegado:** no se puede verificar desde fuera; el CSS publicado coincide byte a byte con el de `0a9cd49`.

### Qué intentó el agente

| Dato | Qué intentó | Por qué no pudo |
| :--- | :---------- | :-------------- |
| INP por página | Lighthouse 12.8.2 (navegación) | INP requiere interacciones reales; Lighthouse en modo navegación no lo reporta, y simular clics con Playwright no da un dato de campo |

### Qué necesita del desarrollador

1. **Dato:** INP (y, si aparecen, LCP y CLS de campo) de `nataliamartinez.cl` · **Para qué criterio:** completa la línea base (no bloquea los criterios) · **Cómo obtenerlo:** producción ya inyecta el *beacon* de Cloudflare Web Analytics. En el panel de Cloudflare → Analytics & Logs → Web Analytics → sitio `nataliamartinez.cl` → pestaña «Core Web Vitals», últimos 7 días: anota INP, LCP y CLS (p75) y el número de visitas. Si no hay datos, prueba https://pagespeed.web.dev con `https://nataliamartinez.cl/` en «Móvil» y anota si muestra «Datos de usuarios reales» o dice que no hay suficientes.
   - **Respuesta (2026-12-10):** el desarrollador no tiene la cifra. INP queda como «sin datos» en la línea base; no se estima.

## Fuera de alcance

- Corregir lo que la medición encuentre: va al backlog o a las iteraciones 01-03 a 01-05.

## Datos requeridos

### Del cliente

- Ninguno.

### Del desarrollador

- Dominio de producción: resuelto el 2026-12-10, canónico `https://nataliamartinez.cl`.
