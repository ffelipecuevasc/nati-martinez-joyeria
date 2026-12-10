# Bitácora 01-04 · Dimensiones, carga y licencias de las imágenes

- **Fecha:** 2026-12-10
- **Agente:** Claude Code · Claude Opus 5.5
- **Rama:** iteracion/01-04-imagenes-dimensiones-y-licencias
- **Estado final:** En revisión

## Resumen

Las 18 `<img>` de las cinco páginas tienen ahora `width` y `height` medidos sobre lo que entrega cada URL, y todas tienen `loading`. Las 11 fotos distintas quedaron inventariadas con su licencia. Todas son **marcadores de posición** que se reemplazan en la Épica 03: las 9 de Unsplash quedan como «Unsplash License, autor sin registrar, provisional» y las 2 de `lh3.googleusercontent.com` como «licencia desconocida, riesgo aceptado por el desarrollador». No se cambió el aspecto: las alturas de página y las cajas de las imágenes son idénticas antes y después, y el CLS sigue en 0,000. Además, armé el inventario de ranuras de imagen para pedirle las fotos a la clienta.

## Archivos creados o modificados

| Archivo | Cambio |
| :------ | :----- |
| `index.html` | `width`/`height` en 7 `<img>`; `loading="lazy"` en la de `lh3` del marco del taller |
| `galeria.html`, `clases.html` | `width`/`height` en 4 y 3 `<img>` |
| `taller.html` | `width`/`height` en 3 `<img>`; `loading="eager"` en la primera y `lazy` en las otras dos |
| `contacto.html` | `width`/`height` y `loading="lazy"` en el fondo del hover-reveal |
| `iteracion-01-04-imagenes-dimensiones-y-licencias.md` | Estado y casillas |
| `registro-pendientes.md`, `auditoria-tecnica.md`, `propuestas-documentos-protegidos.md` | Estado, backlog, decisión de `lh3`, historial; AUD-01-003, 004 y 007 cerrados; propuesta P-006 |

No hubo clases de Tailwind nuevas, así que no hizo falta `pnpm run build`.

## Cómo se midieron las dimensiones

Por cada `<img>`, un script de PowerShell extrajo el `src` del HTML, lo descargó con `curl.exe` **sin cabecera `Accept`** (así Unsplash entrega JPEG) y leyó el ancho y el alto reales con `System.Drawing.Image`. Los parámetros `w`, `h` y `fit` de cada URL se respetaron tal cual. Los bytes descargados coinciden uno a uno con la tabla 1.5 de `linea-base-produccion.md`, así que son los mismos archivos. AVIF y JPEG comparten dimensiones, porque las fija la URL.

## Inventario de imágenes y licencias

Todas son **marcadores de posición ficticios; se reemplazan en la Épica 03** (dato del desarrollador del 2026-12-10). Ninguna es de la clienta.

| # | Página y uso | Imagen (URL base) | Pedida | Medida (px) | HTTP (línea base) | `loading` | Licencia |
| :- | :----------- | :---------------- | :----- | :---------- | :---------------- | :-------- | :------- |
| 1 | index · portada, panel 1 | Unsplash `photo-1617038220319` | `w=800` | 800 × 1200 | 200 | eager | Unsplash License, autor sin registrar, provisional |
| 2 | index · portada, panel 2 | Unsplash `photo-1600003263720` | `w=800` | 800 × 534 | 200 | lazy | Unsplash License, autor sin registrar, provisional |
| 3 | index · portada, panel 3 | `lh3.googleusercontent.com/aida-public/AB6AXuAnnGI_…` | — | 512 × 279 | 200 | lazy | Desconocida, URL no permanente; riesgo aceptado hasta la Épica 03 |
| 4 | index · obra 1 | Unsplash `photo-1611591437281` | `w=800` | 800 × 533 | 200 | lazy | Unsplash License, autor sin registrar, provisional |
| 5 | index · obra 2 | Unsplash `photo-1746458258667` | `w=800` | 800 × 1000 | 200 | lazy | Unsplash License, Lena Laurentez (`DESIGN.md` §7) |
| 6 | index · obra 3 | Unsplash `photo-1535632066927` | `w=800` | 800 × 1200 | 200 | lazy | Unsplash License, autor sin registrar, provisional |
| 7 | index · marco «Raíces & Materia» | `lh3.googleusercontent.com/aida-public/AB6AXuBCdfOM…` | — | 512 × 279 | 200 | lazy (nuevo) | Desconocida, URL no permanente; riesgo aceptado hasta la Épica 03 |
| 8 | galeria · Génesis | Unsplash `photo-1611591437281` | `w=1000` | 1000 × 667 | 200 | eager | Unsplash License, autor sin registrar, provisional |
| 9 | galeria · Tierra Nómada | Unsplash `photo-1746458258667` | `w=1000` | 1000 × 1250 | 200 | lazy | Unsplash License, Lena Laurentez |
| 10 | galeria · Luz de Viento | Unsplash `photo-1535632066927` | `w=1000` | 1000 × 1500 | 200 | lazy | Unsplash License, autor sin registrar, provisional |
| 11 | galeria · Erosión | Unsplash `photo-1708221235482` | `w=1000` | 1000 × 1500 | 200 | lazy | Unsplash License, Oscar Ramirez (`DESIGN.md` §7) |
| 12 | taller · fila 1 | Unsplash `photo-1659032882718` | `w=800` | 800 × 1000 | 200 | eager (nuevo) | Unsplash License, Ruan Richard Rodrigues |
| 13 | taller · fila 2 | Unsplash `photo-1772442125267` | `w=800` | 800 × 1067 | 200 | lazy (nuevo) | Unsplash License, GN Group |
| 14 | taller · fila 3 | Unsplash `photo-1617038220319` | `w=800` | 800 × 1200 | 200 | lazy (nuevo) | Unsplash License, autor sin registrar, provisional |
| 15 | clases · nivel 01 | Unsplash `photo-1617038220319` | `w=800` | 800 × 1200 | 200 | lazy | Unsplash License, autor sin registrar, provisional |
| 16 | clases · nivel 02 | Unsplash `photo-1772442125267` | `w=800` | 800 × 1067 | 200 | lazy | Unsplash License, GN Group |
| 17 | clases · nivel 03 | Unsplash `photo-1659032882718` | `w=800` | 800 × 1000 | 200 | lazy | Unsplash License, Ruan Richard Rodrigues |
| 18 | contacto · fondo hover-reveal | Unsplash `photo-1617038220319` | `w=1920` | 1920 × 2880 | 200 | lazy (nuevo) | Unsplash License, autor sin registrar, provisional |
| — | `static/img/og-imagen.jpg` (Open Graph) | Recorte local de `photo-1746458258667` | 1200 × 630 | 1200 × 630 (01-03) | 200 (01-03 prod.) | — | Unsplash License, Lena Laurentez |

Los autores que figuran ya estaban en `DESIGN.md` §7. Por instrucción del desarrollador, no se consultó unsplash.com para los demás.

## Inventario de ranuras de imagen (para pedir fotos a la clienta)

Una fila por **ranura**, es decir, por el lugar de la página donde va una foto. Las clases CSS fijan la relación «actual», y las fotos se recortan con `object-cover`.

- **Medido:** anchos tomados de los snapshots con cajas o de las capturas de Playwright a 1440 px.
- **Inferido:** calculado a partir de las clases.
- **Épica 04:** lo que dicen las iteraciones 04-03 a 04-07. Si no dicen nada, queda como «no la fija».

| Ranura | Página | Fotos | Relación actual (clases) | Ancho máximo mostrado a 1440 px | Relación prevista en la Épica 04 |
| :----- | :----- | :---- | :----------------------- | :------------------------------ | :------------------------------- |
| Portada (tríptico) | index | 3 | Sin `aspect-*`: cada panel llena 1/3 de la portada (`grid-cols-3`, `h-full`); en móvil, una columna. Fotos verticales según `DESIGN.md` §7 (~1200 × 1600, 3:4) | ≈ 477 px por panel (inferido: 1430 / 3) | 04-03 no la fija; refina el velo y anima las fotos |
| Obras de autor | index | 3 | `aspect-[3/4]` | ≈ 368 px (inferido: 1184 − 2 × 40, entre 3) | 04-04: «Génesis» en 4:5 a 6 columnas; las otras dos en 3:4 a 3 columnas |
| Marco «Raíces & Materia» | index | 1 | `aspect-[4/5]` | ≈ 437 px (inferido, `md:col-span-5` con `xl:gap-24`; coincide con la captura) | 04-05: 4:5 |
| Obras de la galería | galeria | 4 | `aspect-[4/5]` en móvil, `md:aspect-[3/4]` | ≈ 705 px (medido en la captura) | 04-06 no la fija (leyendas como las obras del inicio) |
| Filas del taller | taller | 3 | `aspect-[4/5]` | 552 × 690 px (medido, snapshot con cajas) | 04-06 no la fija |
| Niveles de clases | clases | 3 | `aspect-square`; `xl:aspect-[3/4]` | ≈ 420 px (medido en la captura) | 04-07 no la fija |
| Fondo de contacto | contacto | 1 | `fixed inset-0`: la relación de la ventana | Ancho de la ventana (1430 px en la prueba) | 04-07 no la fija |
| Imagen Open Graph | `<head>` de las 5 páginas | 1 | 1200 × 630 (1,91:1) | No se muestra en la página | No aplica |

En total son **19 fotos** en 8 ranuras. Hoy se cubren con 11 fotos distintas que se repiten. Para pedírselas a la clienta, conviene orientarlas así: verticales para la portada, el marco, el taller y la galería; verticales u horizontales recortables para las clases; y una horizontal para Open Graph.

## Verificación

- **Conteo con PowerShell** sobre las `<img>` de las cinco páginas: index 7, galeria 4, taller 3, clases 3 y contacto 1, en total **18**. Hay **0** sin `width` o `height` y **0** sin `loading`. Hay un solo `eager` por página en index, galeria y taller; clases y contacto no tienen ninguno.
- **Capturas de página completa** con Playwright (sin `filename`), en claro con movimiento reducido: antes (producción, que equivale a `main`) y después (local), a 1440 × 900 y 390 × 844. Son 10 pares, comparados píxel a píxel con Pillow (umbral 40/255).
  - **0 píxeles distintos** en galería, clases y contacto, a 390 y 1440.
  - **Index a 1440:** 0,03 % de diferencia, en la zona (619, 469)–(819, 553). Es la línea «Jewelry Studio» del hero en plena animación de entrada; no tiene que ver con las imágenes.
  - **Index a 390 y taller a 390 y 1440:** la diferencia está solo en las cajas de las imágenes que ahora son `lazy`. La captura de página completa no desplaza la página, así que no se cargan. Las cajas mantienen su tamaño y posición, y **las alturas de página son idénticas en los 10 pares**: index 4179/6333, galeria 5272/3535, taller 3775/4541, clases 3099/4701 y contacto 1049/1165 px (1440/390).
- **Modo oscuro:** revisé index y taller a 768 px, página completa, en local. Las imágenes y el diseño se ven bien. La consola local no tiene errores ni advertencias; los únicos errores son de producción (`ERR_BLOCKED_BY_CLIENT` del beacon de Cloudflare).
- **Lighthouse 12.8.2** con el comando de la línea base, 3 corridas por página contra `http://localhost:8000`: el CLS es **0,000 en las 15 corridas**, igual a la mediana base (0,000 en las cinco páginas).
- **Peso:**
  - **Imágenes:** son las mismas URL y los mismos archivos que en la línea base, sin ninguna imagen nueva.
  - **HTML:** sumando +357, +191, +274, +153 y +42 B sin comprimir, normalizado a LF (index, galeria, taller, clases y contacto, comparado con `git cat-file -s main:<archivo>`).
  - **`lazy` nuevo:** en las 5 imágenes que lo recibieron, el navegador posterga su descarga hasta que se acercan al viewport.
  - **Peso total de Lighthouse en local** (1 372 107 a 1 804 086 B): no es comparable con producción, porque `http.server` no comprime el HTML, el CSS ni el JS. Por eso no se compara.
- **Servidor:** `python -m http.server 8000 --bind 127.0.0.1`; quedó detenido al terminar, igual que el navegador.

## Criterios de aceptación

- [x] 0 `<img>` sin `width` y `height`, y 0 sin `loading` (conteo de arriba).
- [x] Cada imagen tiene su licencia en el inventario. Las 2 de `lh3` siguen con licencia desconocida, con la decisión del desarrollador de aceptar el riesgo.
- [x] Las capturas antes y después no muestran diferencias de diseño. Las únicas diferencias de píxeles son imágenes `lazy` que la captura no carga y la animación del hero, con las cajas y las alturas idénticas.
- [x] CLS ≤ línea base: 0,000 en 15/15 corridas.
- [x] Propuesta para `DESIGN.md` §7 registrada (P-006).

## Diferencias entre lo planificado y lo encontrado

- AUD-01-007 hablaba de 4 imágenes sin `loading`, pero eran **5**. Faltaba también la de `lh3` del marco del taller en `index.html`, cuyo `src` va después del `alt` en otra línea. Recibió `lazy`.
- El punto de partida hablaba de «4 de las 8 fotos de Unsplash». La línea base ya había corregido el total a 9, y quedan 5 con el autor sin registrar.
- La primera foto de taller queda sobre el pliegue en escritorio (y = 519 px con una ventana de 900) y en móvil (arriba del texto). Por eso lleva `eager`, igual que la portada del inicio y la primera obra de la galería.

## Decisiones tomadas

- `lh3` (×2): opción A del desarrollador. Se dejan como marcador de posición provisional, y él acepta el riesgo de licencia desconocida y URL no permanente hasta la Épica 03.
- Autores de Unsplash: no se investigan. Queda «Unsplash License, autor sin registrar, provisional».
- Los paneles 2 y 3 del tríptico siguen en `lazy`, aunque en escritorio quedan sobre el pliegue (decisión del desarrollador, para no romper la regla de un solo `eager`). Conviene revisarlo cuando lleguen las fotos reales, porque `lazy` sobre el pliegue puede retrasar su aparición.

## Pendientes y riesgos

- Las 2 imágenes de `lh3` pueden dejar de responder en cualquier momento. Si se rompen, la portada pierde el panel 3 y el inicio pierde el marco del taller. Riesgo aceptado hasta la Épica 03.
- A 768 px, en oscuro y en claro, el logotipo se monta sobre el enlace «Inicio» del nav. **Ya existía** (no lo causó este cambio) y le corresponde a la 04-02 (navegación).

## Revisión

- **Resultado frente al objetivo:** cumplido. Todas las imágenes tienen dimensiones, `loading` y licencia, sin cambios visuales y sin subir el CLS.
- **Qué aprendimos:** cuando una imagen está en una caja con `aspect-*` y `h-full`, `width` y `height` no cambian el tamaño que se muestra; solo informan la proporción. Las capturas de página completa no sirven para verificar imágenes `lazy`: para eso hace falta desplazarse o comparar las cajas.
- **Qué cambia para lo que sigue:** el inventario de ranuras sirve de base para pedirle las fotos a la clienta (Épica 03). Al reemplazarlas, hay que volver a medir `width` y `height`.

## Commit sugerido

`Épica 01 - Iteración 01-04: agrega width, height y loading medidos a las 18 imágenes, inventario de licencias y de ranuras de foto, y propuesta P-006 para DESIGN.md`
