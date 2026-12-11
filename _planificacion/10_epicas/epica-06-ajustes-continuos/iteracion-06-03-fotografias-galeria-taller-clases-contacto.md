# Iteración 06-03 · Fotografías propias · galería, taller, clases y contacto

- **Épica:** 06 · Ajustes continuos
- **Estado:** Pendiente
- **Rama sugerida:** iteracion/06-03-fotografias-galeria-taller-clases-contacto
- **Depende de:** 06-02 (formato y convenciones ya aplicados); fotografías de la clienta para estas ranuras
- **Especificación:** —
- **Reglas de negocio:** —
- **RDA relacionadas:** RDA-003, RDA-010, RDA-011
- **Hallazgos que cierra:** —

## Objetivo

Que las 11 imágenes de galería, taller, clases y contacto sean fotografías propias de la clienta, servidas desde `public/static/img/`, y que el sitio quede sin imágenes remotas de maqueta.

## Punto de partida

Verificar leyendo los archivos antes de escribir:

- `galeria.html` tiene 4 `<img>`, `taller.html` 3, `clases.html` 3 y `contacto.html` 1, todas con `width`, `height` y `loading` (iteración 01-04).
- Ranuras, según el inventario de la [bitácora 01-04](../epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-04.md):

| Ranura | Página | Fotos | Relación | Ancho máximo mostrado a 1440 px |
| :----- | :----- | :---- | :------- | :------------------------------ |
| Obras de la galería | galeria | 4 | `aspect-[4/5]` en móvil, `md:aspect-[3/4]` | ≈ 705 px |
| Filas del taller | taller | 3 | `aspect-[4/5]` | 552 × 690 px |
| Niveles de clases | clases | 3 | `aspect-square`; `xl:aspect-[3/4]` | ≈ 420 px |
| Fondo de contacto | contacto | 1 | `fixed inset-0` (relación de la ventana) | Ancho de la ventana |

- Hoy hay fotos repetidas entre clases y taller (Épica 03, alcance 5): con las fotos propias cada ranura lleva la suya.
- El texto «Brazalete / Bronce Texturizado» de la galería sigue pendiente de confirmación de la clienta (Épica 03): esta iteración no lo cambia.

## Alcance y entregables

- Las 11 fotos en `public/static/img/`, con las mismas convenciones de nombre y formato de la 06-02.
- `<img>` de las cuatro páginas apuntando a los archivos locales, con `alt` aprobado, `width` y `height` medidos y el mismo `loading` de hoy.
- Inventario de licencias completo del sitio en la bitácora: ninguna imagen de terceros.

## Tareas

1. Confirma que llegaron las 11 fotos con su permiso de uso; si falta alguna, no empieces (o, con acuerdo del desarrollador, haz solo las páginas completas y deja el resto para una iteración nueva de la épica).
2. Toma la referencia antes del cambio en las cuatro páginas: capturas a 390, 768 y 1440 px en claro y en oscuro, peso de imágenes y CLS (mediana de 3).
3. Revisa cada foto contra su ranura. El fondo de contacto necesita una zona tranquila detrás del texto: comprueba el contraste del texto sobre la foto nueva en claro y en oscuro.
4. Optimiza las fotos y guárdalas en `public/static/img/`.
5. Reemplaza los `src` de las 11 `<img>`, mide de nuevo `width` y `height` y escribe el `alt` aprobado.
6. Verifica según la definición de terminado y compara peso y CLS con la referencia y con `linea-base-produccion.md`.
7. Actualiza en el registro el backlog «Fotografías propias de la clienta» a `Terminada` y anota en la bitácora que el criterio «0 imágenes remotas de maqueta» trasladado desde la Épica 03 queda cumplido.
8. Escribe la bitácora con el inventario de licencias completo y las capturas antes y después.

## Criterios de aceptación

- [ ] `grep -l -E 'unsplash|googleusercontent' public/*.html` no devuelve ningún archivo.
- [ ] Las 11 `<img>` tienen `src` local, `alt` no vacío, `width` y `height` iguales a las dimensiones del archivo y `loading`.
- [ ] Contraste del texto de contacto sobre la foto nueva de 4,5:1 o más, medido en claro y en oscuro.
- [ ] CLS de las cuatro páginas en 0,000 (mediana de 3).
- [ ] Peso de imágenes por página igual o menor que la referencia, o la diferencia aceptada por el desarrollador.
- [ ] Ninguna foto repetida entre ranuras (conteo de `src` únicos igual al número de `<img>` del sitio, salvo las que el desarrollador apruebe repetir).

## Fuera de alcance

- Textos de la galería por confirmar (Épica 03).
- Cambiar relaciones de aspecto o el diseño de las ranuras (Épica 04).
- `srcset`, `<picture>` y `astro:assets`.

## Datos requeridos

### Del cliente

- 11 fotografías: 4 de obras para la galería, 3 del taller, 3 de clases (una por nivel) y 1 para el fondo de contacto, con permiso de uso.
- `alt` aprobado de cada una.

### Del desarrollador

- Ninguno (la decisión de formato se toma en la 06-02).
