# Iteración 06-02 · Fotografías propias · inicio y Open Graph

- **Épica:** 06 · Ajustes continuos
- **Estado:** Pendiente
- **Rama sugerida:** iteracion/06-02-fotografias-inicio-y-open-graph
- **Depende de:** fotografías de la clienta para las ranuras del inicio y Open Graph; decisión de formatos y optimización (sección 5 del registro)
- **Especificación:** —
- **Reglas de negocio:** —
- **RDA relacionadas:** RDA-003, RDA-010, RDA-011
- **Hallazgos que cierra:** —

## Objetivo

Que las 7 imágenes de `index.html` y la imagen Open Graph de las cinco páginas sean fotografías propias de la clienta, servidas desde `public/static/img/`, sin cambiar el diseño ni empeorar el peso ni el CLS.

## Punto de partida

Verificar leyendo los archivos antes de escribir:

- Todas las imágenes del sitio son marcadores de posición (decisión del desarrollador del 2026-12-10): 9 fotos de Unsplash y 2 de `lh3.googleusercontent.com` con licencia desconocida y riesgo aceptado.
- `index.html` tiene 7 `<img>`, todas con `width`, `height` y `loading` (iteración 01-04).
- Ranuras del inicio, según el inventario de la [bitácora 01-04](../epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-04.md):

| Ranura | Fotos | Relación | Ancho máximo mostrado a 1440 px |
| :----- | :---- | :------- | :------------------------------ |
| Portada (tríptico) | 3 | Vertical, ~3:4 (cada panel llena 1/3) | ≈ 477 px por panel |
| Obras de autor | 3 | `aspect-[3/4]` (la Épica 04 deja «Génesis» en 4:5) | ≈ 368 px |
| Marco «Raíces & Materia» | 1 | `aspect-[4/5]` | ≈ 437 px |
| Open Graph | 1 | 1200 × 630 (1,91:1) | No se muestra |

- `public/static/img/og-imagen.jpg` (1200 × 630, 206 677 B) es hoy un recorte de una foto de maqueta.

## Alcance y entregables

- Las 7 fotos del inicio y la de Open Graph en `public/static/img/`, con nombres descriptivos en ASCII y en el formato decidido.
- `<img>` de `index.html` apuntando a los archivos locales, con `alt` descriptivo aprobado, `width` y `height` medidos y el mismo `loading` de hoy.
- `og-imagen.jpg` reemplazada, con el mismo nombre y las mismas dimensiones, para no tocar las metaetiquetas de las cinco páginas.
- Inventario de licencias actualizado en la bitácora: autoría y permiso de la clienta.

## Decisiones del desarrollador

- **Formato y optimización** (hoy en «Decisiones por tomar»): PENDIENTE_DESARROLLADOR antes de empezar. Recomendación: WebP con calidad cercana a 80, en un solo tamaño por ranura igual al doble del ancho máximo mostrado (por ejemplo, ~960 px para un panel de la portada), sin `srcset` por ahora. Los tamaños por pantalla quedan para `astro:assets`, ya anotado en «Propuestas fuera de alcance». Open Graph sigue en JPEG, porque algunas redes no muestran WebP en la vista previa.
- **Herramienta de conversión:** sin dependencia nueva en el proyecto. El desarrollador entrega las fotos ya optimizadas, o el agente usa una herramienta del sistema si existe (`cwebp`, `magick`), con consulta previa.

## Tareas

1. Confirma que llegaron las 8 fotos con su permiso de uso y que la decisión de formato está tomada; si falta algo, no empieces.
2. Toma la referencia antes del cambio: capturas del inicio a 390, 768 y 1440 px en claro y en oscuro, peso de imágenes de la página y CLS (mediana de 3).
3. Revisa cada foto contra su ranura (orientación y zona útil del recorte con `object-cover`) y avisa al desarrollador si alguna se recorta mal.
4. Optimiza las fotos según la decisión y guárdalas en `public/static/img/` con nombres como `portada-01.webp` u `obra-genesis.webp`.
5. Reemplaza los `src` de las 7 `<img>` de `index.html`, mide de nuevo `width` y `height` sobre cada archivo y escribe el `alt` aprobado.
6. Reemplaza `og-imagen.jpg` (1200 × 630) y comprueba que las metaetiquetas siguen apuntando a ella.
7. Verifica según la definición de terminado y compara peso y CLS con la referencia y con `linea-base-produccion.md`.
8. Escribe la bitácora con el inventario de licencias actualizado y las capturas antes y después.

## Criterios de aceptación

- [ ] `grep -c -E 'unsplash|googleusercontent' public/index.html` da 0.
- [ ] Las 7 `<img>` del inicio tienen `src` local, `alt` no vacío, `width` y `height` iguales a las dimensiones del archivo y `loading` (`eager` solo en la portada).
- [ ] `og-imagen.jpg` mide 1200 × 630 y responde `200` con `image/jpeg` en el servidor local.
- [ ] CLS del inicio en 0,000 (mediana de 3).
- [ ] Peso de imágenes del inicio igual o menor que la referencia de la tarea 2, o la diferencia aceptada por el desarrollador.
- [ ] Capturas antes y después sin recortes que corten la pieza principal de la foto.

## Fuera de alcance

- Galería, taller, clases y contacto (06-03).
- Cambiar las relaciones de aspecto o el diseño de las ranuras (Épica 04).
- `srcset`, `<picture>` y `astro:assets`.

## Datos requeridos

### Del cliente

- 8 fotografías: 3 verticales para la portada, 3 para obras de autor (verticales), 1 vertical para el marco «Raíces & Materia» y 1 horizontal para Open Graph, con permiso de uso en el sitio.
- Nombre de cada pieza fotografiada y el `alt` aprobado.

### Del desarrollador

- Decisión de formato y optimización.
