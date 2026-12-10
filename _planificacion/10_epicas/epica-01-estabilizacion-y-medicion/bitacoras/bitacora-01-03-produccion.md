# Bitácora 01-03 · Verificación en producción

- **Fecha:** 2026-12-10
- **Agente:** Claude Code · Claude Opus 5.5
- **Rama:** main (la 01-03 ya está fusionada y desplegada por el desarrollador)
- **Estado final:** Terminada

## Resumen

Comprobé en `https://nataliamartinez.cl`, solo observando, lo que entregó la iteración 01-03 (ver [bitacora-01-03.md](bitacora-01-03.md)). Usé `curl` y Playwright MCP sin `filename`. Todo se cumplió.

## Verificación

- `curl` (`-w '%{http_code} %{url_effective} %{num_redirects}'`) sobre `/`, `/galeria`, `/taller`, `/clases` y `/contacto`: todas responden `200` con **0 redirecciones**, y la URL final es la misma que se pidió.
- Conteo con expresión regular sobre el HTML publicado: `description`, `canonical`, `og:url`, `og:type`, `og:locale`, `og:title`, `og:description`, `og:image`, `og:image:width`, `og:image:height` y `og:image:alt` aparecen **1 vez** cada una en las cinco páginas.
- `canonical` y `og:url` coinciden con la URL final de cada página: `https://nataliamartinez.cl/`, `/galeria`, `/taller`, `/clases` y `/contacto`.
- Las 11 metaetiquetas (`name`/`property` y `content`) publicadas son idénticas a las del repositorio en las cinco páginas (comparación de cadenas: `True` en las cinco), así que los textos son los aprobados.
- Cada página tiene un solo `<h1>`.
- `curl -I https://nataliamartinez.cl/static/img/og-imagen.jpg`: `HTTP/1.1 200 OK`, `Content-Type: image/jpeg` y `Content-Length: 206677`.
- Playwright, `/contacto` a 390 × 844: el snapshot muestra `heading "Contacto" [level=1]` dentro de `main`. La captura es igual a la de la bitácora 01-03, sin cambios visibles.
- Consola: hay un solo error, `ERR_BLOCKED_BY_CLIENT` de `static.cloudflareinsights.com/beacon.min.js`, que es el esperado. No hay advertencias.

## No se pudo verificar

- La tarjeta que muestran Facebook, WhatsApp o LinkedIn al compartir: sus depuradores están fuera de los sitios permitidos para Playwright. Esa revisión queda para el desarrollador, como indica la bitácora 01-03.

## Revisión

- **Resultado frente al objetivo:** cumplido en producción.
- **Qué aprendimos:** Cloudflare sirve las URL limpias con `200` y sin redirigir, así que `canonical` y `og:url` apuntan a la URL final.
- **Qué cambia para lo que sigue:** nada.

## Commit sugerido

`Épica 01 - Iteración 01-03: verifica en producción metadatos, og-imagen.jpg y h1 de contacto, y deja la iteración Terminada`
