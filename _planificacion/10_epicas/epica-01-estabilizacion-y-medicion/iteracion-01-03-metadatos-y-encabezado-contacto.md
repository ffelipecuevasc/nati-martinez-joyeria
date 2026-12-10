# Iteración 01-03 · Metadatos y encabezado de contacto

- **Épica:** 01 · Estabilización y medición
- **Estado:** En revisión
- **Rama sugerida:** iteracion/01-03-metadatos-y-encabezado-contacto
- **Depende de:** 01-01
- **Especificación:** —
- **Reglas de negocio:** —
- **RDA relacionadas:** —
- **Hallazgos que cierra:** AUD-01-005, AUD-01-006

## Objetivo

Que las cinco páginas tengan descripción, Open Graph y URL canónica, y que `contacto.html` tenga su `<h1>`, sin cambiar el aspecto del sitio salvo lo que se apruebe para el encabezado.

## Punto de partida

- Ninguna página tiene `meta description`, `og:*` ni `<link rel="canonical">` (AUD-01-005).
- `contacto.html` no tiene ningún encabezado; el correo grande (`#main-email-link`) es el elemento principal (AUD-01-006).

## Alcance y entregables

- En el `<head>` de las cinco páginas: `meta description`, `og:title`, `og:description`, `og:type`, `og:url`, `og:image`, `og:locale` (`es_CL`) y `<link rel="canonical">`.
- Un `<h1>` en `contacto.html`.

## Contenido aprobado (copiar tal cual)

> Aprobado por el desarrollador el 2026-12-10. `og:title` repite el `<title>` actual de cada página y `og:description` repite su `meta description`.

| Página | `meta description` | Caracteres |
| :----- | :----------------- | :--------- |
| `index.html` | Joyas de autor forjadas a mano con metales reciclados en Chile. Conoce la galería, el taller sustentable y las clases de orfebrería de Natalia Martínez. | 152 |
| `galeria.html` | Recorre las piezas únicas de Natalia Martínez, forjadas a mano con metales reciclados, texturas orgánicas y la inspiración del indómito paisaje chileno. | 152 |
| `taller.html` | Conoce el taller de Natalia Martínez: fuego, martillo y respeto por el oficio tradicional para crear joyas sustentables con metales reciclados en Chile. | 152 |
| `clases.html` | Aprende orfebrería con Natalia Martínez: cursos por niveles, desde la iniciación al metal hasta el taller libre, en un ambiente de creación consciente. | 151 |
| `contacto.html` | Escríbele a Natalia Martínez para encargar una joya personalizada, alianzas de matrimonio, reparaciones o asesorías sobre orfebrería sustentable en Chile. | 154 |

- `<h1>` de contacto: `<h1 class="sr-only">Contacto</h1>` (solo para lectores de pantalla). La 04-07 le da un título visible y retira `sr-only`.
- `og:image`: `https://nataliamartinez.cl/static/img/og-imagen.jpg`, 1200 × 630, recorte del colgante «Tierra Nómada» (Unsplash, Lena Laurentez, Unsplash License); `og:image:alt`: «Colgante de piedra translúcida sobre una bandeja de piedra y un tejido» (el `alt` que ya usa `index.html`).

## Tareas

1. Propón, en «Contenido aprobado», una descripción por página, el texto del `<h1>` de contacto y si va visible o solo para lectores de pantalla, a partir de los textos que ya existen en cada página. Espera la aprobación.
2. Agrega las etiquetas de metadatos al `<head>` de las cinco páginas, con las URL absolutas del dominio de producción (excepción a las rutas relativas, `AGENTS.md`, regla técnica 4).
3. Agrega el `<h1>` aprobado en `contacto.html`, sin `<style>` ni clases nuevas si no hacen falta.
4. Ejecuta `pnpm run build` y comprueba el CSS generado si agregaste clases.
5. Sirve el sitio y toma capturas de `contacto.html` antes y después, a 390 y 1440 px, en claro y en oscuro.
6. Escribe la bitácora, marca AUD-01-005 y AUD-01-006 en `auditoria-tecnica.md` y actualiza el registro.

## Criterios de aceptación

- [x] Cada una de las cinco páginas tiene exactamente un `meta description`, un `og:title`, un `og:description`, un `og:url`, un `og:image` y un `<link rel="canonical">`, con URL absolutas del dominio de producción (conteo con `grep`).
- [x] Los textos publicados son idénticos a los de «Contenido aprobado».
- [x] `contacto.html` tiene un único `<h1>` y ningún salto de encabezados nuevo (criterio ajustado con aprobación del desarrollador el 2026-12-10; el salto `h2`→`h4` de `index.html` es AUD-02-004, de las iteraciones 04-05 y 04-06).
- [x] Las capturas de `contacto.html` antes y después solo difieren en lo aprobado para el `<h1>`.
- [x] `pnpm run build` termina sin errores ni la advertencia `No utility classes were detected`.

## Fuera de alcance

- Cambiar los `<title>` o el nombre de la marca (Épica 03, AUD-01-008).
- `sitemap.xml` y `robots.txt`.

## Datos requeridos

### Del cliente

- Aprobación de las descripciones y del `<h1>` de contacto (PENDIENTE_CLIENTE).

### Del desarrollador

- Dominio de producción: resuelto el 2026-12-10. El canónico es `https://nataliamartinez.cl`.
- URL de `canonical` y `og:url`: la URL limpia que sirve Cloudflare Pages, no la de `.html` (decisión del desarrollador del 2026-12-10, a partir de la línea base 01-02, donde `galeria.html` responde `308` a `/galeria`). Las cinco son `https://nataliamartinez.cl/`, `https://nataliamartinez.cl/galeria`, `https://nataliamartinez.cl/taller`, `https://nataliamartinez.cl/clases` y `https://nataliamartinez.cl/contacto`. Los enlaces internos siguen con `.html` (AGENTS.md §9.7).
- Imagen para `og:image`: una foto propia de la clienta o una de las imágenes de maqueta con licencia documentada (PENDIENTE_DESARROLLADOR).
