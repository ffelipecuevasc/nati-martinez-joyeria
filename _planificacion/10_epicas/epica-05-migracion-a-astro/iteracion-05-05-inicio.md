# Iteración 05-05 · Página de inicio

- **Épica:** 05 · Migración a Astro
- **Estado:** Pendiente
- **Rama sugerida:** iteracion/05-05-inicio
- **Depende de:** 05-02
- **Especificación:** —
- **Reglas de negocio:** —
- **RDA relacionadas:** RDA de Astro (05-01), RDA-009
- **Hallazgos que cierra:** —

## Objetivo

Migrar `index.html` a `src/pages/index.astro`, incluida la variante de navegación transparente sobre la portada, sin que cambie lo que recibe el navegador.

## Punto de partida

- Layout y componentes listos (05-02).
- El inicio es la página más larga y la única con portada. Tras la Épica 04 (iteraciones 04-02 y 04-03), la barra es transparente sobre la portada y un módulo de JavaScript la vuelve sólida al bajar; la imagen de la portada es la única con `loading="eager"`. Verificar al empezar las clases exactas del `<nav>` en el inicio frente a las otras páginas.
- El canónico del inicio es `https://nataliamartinez.cl/` (con barra), distinto del patrón de las demás páginas.

## Alcance y entregables

- `src/pages/index.astro`, movida con `git mv` desde `public/index.html`.
- Si el nav del inicio difiere del resto, una propiedad de `Nav.astro` (por ejemplo, `sobrePortada`) que agrega las clases que hoy tiene solo el inicio, sin cambiar el nav de las otras páginas.

## Tareas

1. Guarda fuera del repositorio la referencia de `index` (árbol de accesibilidad, listas de `href`, `src`, atributos de `<img>` y metaetiquetas, y capturas a 390, 768 y 1440 px en claro y en oscuro, con la barra sobre la portada y después de bajar).
2. Compara el `<nav>` del inicio con el de `Nav.astro` y anota las diferencias de clases o atributos.
3. Si hay diferencias, agrega a `Nav.astro` la propiedad necesaria y comprueba que el `<nav>` de las páginas ya migradas no cambia (lectura de `dist/`).
4. Con consulta previa, mueve `public/index.html` a `src/pages/index.astro` con `git mv` y reemplaza `<head>`, nav y pie por el layout.
5. Ejecuta `pnpm run build` y `pnpm run preview`, y compara con la referencia, incluida la transición de la barra al bajar.
6. Comprueba que `public/` ya no tiene ningún `.html` (`find public -name '*.html'`).
7. Escribe la bitácora y actualiza el registro.

## Criterios de aceptación

- [ ] `public/index.html` no existe y `src/pages/index.astro` conserva el historial (`git log --follow`).
- [ ] Árbol de accesibilidad, listas de atributos y metaetiquetas idénticos a la referencia (`diff` sin salida, salvo identificadores de Playwright); `canonical` y `og:url` siguen siendo `https://nataliamartinez.cl/`.
- [ ] Capturas a 390, 768 y 1440 px, en claro y en oscuro, con la barra sobre la portada y después de bajar, sin diferencias visibles; consola sin errores.
- [ ] La barra cambia a sólida al salir de la portada (clase de estado leída con Playwright antes y después del scroll).
- [ ] El `<nav>` de `contacto`, `galeria`, `taller` y `clases` en `dist/` es idéntico al de la iteración anterior (`diff`).
- [ ] `find public -name '*.html'` no devuelve resultados.
- [ ] `pnpm run build` termina sin errores ni advertencias de Tailwind, y el CSS compilado es idéntico al de la iteración anterior (SHA-256).

## Fuera de alcance

- Cambiar la portada, sus imágenes o su comportamiento.
- Procesar el CSS o el JavaScript con Astro (05-06).

## Datos requeridos

### Del cliente

- Ninguno.

### Del desarrollador

- Ninguno.
