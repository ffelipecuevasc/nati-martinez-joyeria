# Bitácora 01-04 · Verificación en producción

- **Fecha:** 2026-12-10
- **Agente:** Claude Code · Claude Opus 5.5
- **Rama:** `iteracion/01-04-imagenes-dimensiones-y-licencias`, en el mismo commit que `main` (`c1315c7`, 01-04 fusionada y desplegada por el desarrollador)
- **Estado final:** Terminada

## Resumen

Comprobé en `https://nataliamartinez.cl`, solo observando, lo que entregó la iteración 01-04 (ver [bitacora-01-04.md](bitacora-01-04.md)). Usé `curl` y Playwright MCP sin `filename`. Todo se cumplió.

## Verificación

- `curl` sobre `/`, `/galeria`, `/taller`, `/clases` y `/contacto`: todas responden `200` con 0 redirecciones.
- Extraje de cada `<img>` publicada su `src`, `width`, `height` y `loading`, con una expresión regular sobre el HTML:
  - En total hay **18 `<img>`**: 7, 4, 3, 3 y 1 por página.
  - **0** les falta algún atributo.
  - La lista de las cinco páginas es **idéntica** a la del repositorio en `c1315c7` (comparación de cadenas: `True` en las cinco).
- Playwright en claro, con movimiento reducido: capturas del viewport de las cinco páginas a 390 × 844 y 1440 × 900 (10 en total). Las imágenes sobre el pliegue cargan y el diseño se ve igual que en las capturas de la bitácora 01-04.
- Consola: hay **10 errores en 10 cargas**, todos `ERR_BLOCKED_BY_CLIENT` de `static.cloudflareinsights.com/beacon.min.js`, que es el esperado. No hay advertencias.

## No se pudo verificar

- Que las imágenes `lazy` carguen al desplazarse en producción: para eso hay que interactuar con la página (desplazarse). Lighthouse sí las cargó en local (bitácora 01-04).

## Revisión

- **Resultado frente al objetivo:** cumplido en producción.
- **Qué aprendimos:** nada nuevo. Cloudflare publica el HTML sin alterar los atributos de las imágenes.
- **Qué cambia para lo que sigue:** nada.

## Commit sugerido

`Épica 01 - Iteración 01-04: verifica en producción width, height y loading de las 18 imágenes y deja la iteración Terminada`
