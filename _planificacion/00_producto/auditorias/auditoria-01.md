# Auditoría 01 · Revisión inicial del código

| Metadato | Valor |
| :------- | :---- |
| Fecha | 2026-12-08 |
| Auditor | Claude (Claude Code, modelo Opus 5.5) |
| Commit auditado | `7817753`, rama `main` («Fase 9 - Hero y correo fluidos en móvil…», 2026-09-28) |
| Alcance | Insumos iniciales: las cinco páginas HTML, `static/`, la configuración de Tailwind y PostCSS, `package.json` y la documentación anterior (`AGENTS.md`, `DESIGN.md`, `README.md`) |
| Método | Lectura del código y búsquedas con `grep` sobre los HTML, el CSS y el JavaScript (conteos de enlaces, imágenes, atributos y encabezados). No se ejecutó el sitio ni `pnpm run build` |
| Limitaciones | Todo lo de esta auditoría está **observado en el código, no verificado ejecutándolo**. No se midió el sitio publicado (rendimiento, peso real, errores de consola, estado de las imágenes remotas): eso es la línea base de producción (iteración 01-02). No se revisó la configuración del proyecto en Cloudflare |

## 1. Veredicto

El sitio está bien construido para su tamaño: HTML semántico, JavaScript modular y sin dependencias, un sistema de tokens de color con contrastes medidos y una documentación de diseño detallada. Lo más importante que falta no es técnico sino de contenido publicado: un WhatsApp de relleno en la página de contacto y trece enlaces vacíos. Le siguen la falta de metadatos para buscadores y redes, una página sin `<h1>`, imágenes sin dimensiones y la dependencia de fotografías remotas de maqueta, algunas sin licencia documentada.

## 2. Qué se implementó bien

- Las cinco páginas tienen `<html lang="es">`, `meta viewport`, favicon, `<noscript>` de respaldo y el módulo `./static/js/index.js` al final; ninguna tiene atributos `style` ni manejadores en línea (solo el snippet anti-parpadeo del tema).
- Todas las rutas son relativas: no hay `src="/…"` ni `href="/…"` en los HTML.
- JavaScript con un punto de entrada único y un módulo por funcionalidad (`theme`, `reveal`, `gallery`, `contact`, `menu`), cada uno con su `init*()` auto-protegido; `localStorage` dentro de `try/catch` (`themeManager.js`).
- Los 19 íconos de Material Symbols de las cinco páginas llevan `aria-hidden="true"`.
- `styles.css` define `:focus-visible` y respeta `prefers-reduced-motion` (3 bloques).
- Configuración de Tailwind en ESM con el `content` correcto, y tokens en tres capas documentados en `DESIGN.md`.

## 3. Verificaciones técnicas

| Verificación | Comando o medición | Resultado |
| :----------- | :----------------- | :-------- |
| Enlaces vacíos | `grep -c 'href="#"' *.html` | 13: clases 3, contacto 4, index 3, taller 3, galería 0 |
| Datos de contacto de relleno | Lectura de `contacto.html` | `https://wa.me/56900000000` y el texto `+56 9 0000 0000` (líneas 143–145) |
| Imágenes remotas | Búsqueda de `images.unsplash.com` y `lh3.googleusercontent.com` | 18 `<img>` remotas: 16 usos de 8 fotos de Unsplash y 2 de `lh3.googleusercontent.com/aida-public` (`index.html`, líneas 116 y 220). `DESIGN.md` documenta la licencia de 4 de las 8 fotos de Unsplash |
| Dimensiones de imágenes | Conteo de `<img>` sin `width`/`height` | 18 de 18 sin dimensiones explícitas |
| Carga diferida | Conteo de `loading=` por página | `taller.html`: 3 imágenes sin atributo `loading`; `contacto.html`: 1 |
| Metadatos | `grep -c 'name="description"\|og:\|canonical' *.html` | 0 en las cinco páginas |
| Encabezado principal | `grep -c '<h1' *.html` | 1 en clases, galería, index y taller; **0 en `contacto.html`**, que no tiene ningún encabezado |
| Marca y año | Lectura de `<title>` y del pie | Los cinco `<title>` dicen «Orfebrería Sustentable»; el pie dice «Joyería Sustentable» y «© 2024» (4 páginas) |
| Verificación automatizada | `scripts` de `package.json` y búsqueda de `.github/` | Solo `dev` y `build`; sin linters, formateador, pruebas ni CI |
| Configuración de despliegue | Búsqueda de `wrangler.*`, `_headers`, `_redirects` | Ninguna: la configuración de Cloudflare vive solo en su panel |
| Secretos versionados | Búsqueda de archivos `.env` y credenciales en `git ls-files` | Ninguno |

## 4. Conformidad con DESIGN.md y AGENTS.md

- Se cumplen: rutas relativas, cero CSS y JavaScript en línea, íconos con `aria-hidden`, roles semánticos, `:focus-visible` y movimiento reducido.
- No se cumple «un solo `<h1>` por página» en `contacto.html` (no tiene `<h1>`).
- No se cumple «toda imagen con dimensiones explícitas» (estándar de rendimiento de la documentación nueva) en ninguna página.
- `DESIGN.md` no documenta la licencia de 4 fotos de Unsplash ni de las 2 imágenes de `lh3.googleusercontent.com`.
- Documentos fuera de `.claude/hooks/documentos-permitidos.md`: ninguno.

## 5. Hallazgos

| ID | Severidad | Área | Hallazgo | Dónde | Acción recomendada |
| :- | :-------- | :--- | :------- | :---- | :----------------- |
| AUD-01-001 | Alta | Contenido | El sitio publicado muestra un WhatsApp de relleno (`+56 9 0000 0000`, enlace `wa.me/56900000000`): una persona que quiere contactar a la clienta por esa vía no llega | `contacto.html`, líneas 143–145 | Reemplazar por el número real de la clienta o retirar el bloque hasta tenerlo |
| AUD-01-002 | Media | Navegación | 13 enlaces apuntan a `#`: Instagram, Pinterest y Términos en el pie de cuatro páginas, y `@nataliamartinez.cl` en contacto | `index.html`, `taller.html`, `clases.html`, `contacto.html` | Poner las URL reales o retirar los enlaces hasta tenerlas; decidir si existe una página de términos |
| AUD-01-003 | Media | Imágenes y licencias | 18 imágenes de maqueta remotas: pueden volver a romperse y 6 no tienen licencia documentada (4 de Unsplash y 2 de `lh3.googleusercontent.com/aida-public`, de origen y licencia desconocidos) | Las cinco páginas; `index.html`, líneas 116 y 220 | Documentar la licencia de cada imagen en uso o reemplazarla; a mediano plazo, fotografías propias en `static/img/` |
| AUD-01-004 | Media | Rendimiento | Ninguna de las 18 `<img>` tiene `width` y `height`: el navegador no reserva su espacio y el diseño salta al cargar (CLS) | Las cinco páginas | Agregar dimensiones explícitas a cada imagen y medir el CLS antes y después |
| AUD-01-005 | Media | SEO | Ninguna página tiene `meta description`, Open Graph ni `<link rel="canonical">`: los buscadores y las redes muestran la página sin descripción ni imagen | Las cinco páginas | Agregar los tres, con textos aprobados por la clienta y la URL de producción |
| AUD-01-006 | Media | Accesibilidad | `contacto.html` no tiene ningún encabezado: los lectores de pantalla no pueden navegar la página por títulos | `contacto.html` | Agregar un `<h1>` con un texto aprobado, sin cambiar el diseño |
| AUD-01-007 | Baja | Rendimiento | 4 imágenes sin atributo `loading` (3 en `taller.html`, 1 en `contacto.html`) | `taller.html`, `contacto.html` | Decidir `eager` o `lazy` según su posición en la página |
| AUD-01-008 | Baja | Contenido | Marca inconsistente («Orfebrería Sustentable» en los `<title>`, «Joyería Sustentable» en el pie) y año «© 2024» en el pie | Las cinco páginas | Confirmar con la clienta el nombre de la marca y actualizar el año |
| AUD-01-009 | Baja | Mantenibilidad | Tokens sin uso en `tailwind.config.js` (`font-script`, `font-nav`) y comentario «PROPUESTA» en `brand.deep`, que ya está aceptado | `tailwind.config.js` | Retirar los tokens sin uso y el comentario, comprobando que el CSS compilado no cambia |
| AUD-01-010 | Baja | Despliegue | La configuración de despliegue no está versionada: no se sabe desde el repositorio si Cloudflare compila o publica el repositorio tal cual | Raíz del repositorio | Documentar la configuración actual del proyecto en Cloudflare y versionarla con la migración a Workers |

## 6. Cierre de hallazgos anteriores

Ninguno.
