# Iteración 05-02 · Layout, navegación, pie y página de contacto

- **Épica:** 05 · Migración a Astro
- **Estado:** Pendiente
- **Rama sugerida:** iteracion/05-02-layout-y-contacto
- **Depende de:** 05-01
- **Especificación:** —
- **Reglas de negocio:** —
- **RDA relacionadas:** RDA de Astro (05-01), RDA-009
- **Hallazgos que cierra:** —

## Objetivo

Escribir una sola vez el `<head>` común, la navegación y el pie como layout y componentes de Astro, y probarlos migrando `contacto.html`, la página más corta, sin que cambie lo que recibe el navegador.

## Punto de partida

- Las cinco páginas repiten el `<head>` (anti-parpadeo, favicon, CSS, Google Fonts, Material Symbols con `icon_names`, `noscript`), el `<nav>` con su menú móvil y, en cuatro de ellas, el pie. Verificar al empezar qué página no tiene pie y cómo quedaron nav y pie tras la Épica 04 (barra transparente sobre la portada del inicio, indicador de página activa).
- Cambian por página: `<title>`, `meta description`, `canonical`, las etiquetas Open Graph, la clase del `<body>` si difiere y la página activa del nav.
- Astro procesa por defecto los `<script>` y `<style>` de un `.astro`: los agrupa, les cambia la ubicación y, en el caso de `<style>`, los limita al componente. Un `<script>` o `<style>` con `is:inline` llega tal cual.

## Alcance y entregables

- `src/layouts/BaseLayout.astro`: el documento completo (`<html lang="es">`, `<head>`, `<body>` con su `<slot />`), con propiedades para los metadatos de la página, la página activa y si lleva pie.
- `src/components/Nav.astro` (escritorio y menú móvil) y `src/components/Footer.astro`.
- `src/pages/contacto.astro`, movida desde `public/contacto.html` con `git mv`.

## Plan técnico

- **Propiedades del layout:** `title`, `description`, `canonical`, `ogUrl` (si difiere del canónico), `paginaActiva` (`"inicio" | "galeria" | "taller" | "clases" | "contacto"`) y `conPie` (booleano). Los textos de cada página se pasan como cadenas literales copiadas del HTML actual; no se calculan con `Astro.url` ni `Astro.site`, para no cambiar ninguna URL publicada.
- **Datos de la navegación:** un arreglo con texto, `href` y clave de página dentro de `Nav.astro`, recorrido para la lista de escritorio y la del menú móvil. Los `href` siguen como hoy (`galeria.html`).
- **Directivas:** el anti-parpadeo con `<script is:inline>`; el `<style>` dentro de `<noscript>` con `is:inline`; el módulo de entrada con `<script type="module" src="./static/js/index.js" is:inline>`, porque el JavaScript sigue en `public/` hasta la 05-06. La hoja de estilos sigue enlazada con su ruta relativa actual.
- **Lo que cambia sin que se note:** Astro compacta los espacios del HTML (`compressHTML`, activado por defecto) y puede reordenar atributos. Por eso la comparación es por árbol de accesibilidad, atributos y capturas, no por bytes.
- **Estándares que aplican:** un componente por responsabilidad, sin lógica que no exista hoy, sin TypeScript obligatorio, sin estilos con alcance de componente (todo sigue en Tailwind y `styles.css`).

## Tareas

1. Con `pnpm run build` y `pnpm run preview` sobre la rama recién creada, guarda la referencia de `contacto.html` fuera del repositorio: árbol de accesibilidad (Playwright), lista ordenada de `href`, `src`, atributos de `<img>` y metaetiquetas (`grep -o`), y capturas a 390, 768 y 1440 px en claro y en oscuro. Repite el árbol de accesibilidad para el nav y el pie de una segunda página que use pie.
2. Crea `BaseLayout.astro` con el `<head>` común y las directivas del plan técnico.
3. Crea `Nav.astro` con el arreglo de enlaces y el estado activo por propiedad, conservando `aria-expanded`, `aria-label` y las clases de estado que usa el JavaScript.
4. Crea `Footer.astro` con el pie actual, sin cambiar textos ni enlaces.
5. Con consulta previa, mueve `public/contacto.html` a `src/pages/contacto.astro` con `git mv` y reemplaza en ella el `<head>`, el nav y el pie por el layout y sus propiedades.
6. Con consulta previa, agrega `./src/**/*.astro` al `content` de `tailwind.config.js`. Ejecuta `pnpm run build` y `pnpm run preview`, comprueba que el CSS compilado es idéntico al anterior (SHA-256) y compara `contacto` con la referencia de la tarea 1.
7. Comprueba que las otras cuatro páginas, aún en `public/`, siguen idénticas (sumas SHA-256 de `dist/` frente a `public/`).
8. Registra las propuestas (`AGENTS.md` §9: reglas 8 y 9 pasan a cumplirse en el layout y en `Nav.astro`; la excepción de JavaScript en línea se escribe con `is:inline`), escribe la bitácora y actualiza el registro.

## Criterios de aceptación

- [ ] `public/contacto.html` no existe y `src/pages/contacto.astro` conserva su historial (`git log --follow` muestra los commits previos).
- [ ] El árbol de accesibilidad de `contacto` en `pnpm run preview` es idéntico al de la referencia, salvo los identificadores internos de Playwright (comparación con `diff`).
- [ ] Las listas de `href`, `src`, atributos de `<img>` y metaetiquetas de `dist/contacto.html` son idénticas a las de la referencia (`diff` sin salida).
- [ ] Capturas de `contacto` a 390, 768 y 1440 px, en claro y en oscuro, sin diferencias visibles frente a la referencia, y consola sin errores.
- [ ] El anti-parpadeo llega en línea y antes de la hoja de estilos en `dist/contacto.html` (lectura del archivo), y al recargar en oscuro no hay destello claro (captura o comprobación con Playwright).
- [ ] Con JavaScript desactivado, el contenido `.reveal` y el menú móvil siguen visibles (Playwright con JavaScript desactivado).
- [ ] Las cuatro páginas restantes de `dist/` tienen la misma suma SHA-256 que en `public/`.
- [ ] `pnpm run build` termina sin errores ni la advertencia `No utility classes were detected`.

## Riesgos

- **Tailwind no ve las clases de los `.astro`:** el `content` de `tailwind.config.js` solo mira `./public/*.html` y `./public/static/**/*.js`. Las clases del layout, del nav y de contacto vienen de los HTML actuales, así que hoy siguen generándose, pero dejarían de hacerlo al migrar las cinco páginas. Por eso la tarea 6 amplía el glob y compara el CSS compilado.
- **`<style>` del `noscript` procesado por Astro:** sin `is:inline`, Astro lo saca del `noscript` y lo aplica siempre, y el contenido animado quedaría visible desde el inicio con JavaScript activo. Lo detecta la captura con JavaScript activo y la lectura de `dist/contacto.html`.
- **Página activa del nav:** un error en la propiedad marca otra página; lo detecta la comparación de clases del enlace activo y la captura. Hoy ningún enlace usa `aria-current`; agregarlo es una mejora de accesibilidad que se propone aparte, no se hace en la migración.

## Fuera de alcance

- Migrar galería, taller, clases o inicio.
- Procesar el CSS o el JavaScript con Astro (05-06).
- Cambiar cualquier texto, enlace o clase del nav, del pie o de contacto.

## Datos requeridos

### Del cliente

- Ninguno.

### Del desarrollador

- Ninguno.
