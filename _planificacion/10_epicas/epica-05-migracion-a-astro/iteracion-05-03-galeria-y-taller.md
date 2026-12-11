# Iteración 05-03 · Páginas de galería y taller

- **Épica:** 05 · Migración a Astro
- **Estado:** Pendiente
- **Rama sugerida:** iteracion/05-03-galeria-y-taller
- **Depende de:** 05-02
- **Especificación:** —
- **Reglas de negocio:** —
- **RDA relacionadas:** RDA de Astro (05-01)
- **Hallazgos que cierra:** —

## Objetivo

Migrar `galeria.html` y `taller.html` a `src/pages/` con el layout y los componentes de la 05-02, sin que cambie lo que recibe el navegador.

## Punto de partida

- `BaseLayout.astro`, `Nav.astro` y `Footer.astro` existen y `contacto` ya está migrada (05-02).
- Hoy `galeria.html` no tiene pie y es la única página con la barra de progreso de lectura (`scrollProgress.js`); verificar al empezar si eso sigue así tras la Épica 04.
- Verificar también si alguna de las dos tiene en el `<head>` algo propio que el layout no cubra (por ejemplo, otra imagen Open Graph o un `<link rel="preload">`). Si lo hay, el layout recibe un `<slot name="head" />` en esta iteración; no se crea antes de que haga falta.

## Alcance y entregables

- `src/pages/galeria.astro` y `src/pages/taller.astro`, movidas con `git mv` desde `public/`.

## Tareas

1. Guarda fuera del repositorio la referencia de `galeria` y `taller` (árbol de accesibilidad, listas de `href`, `src`, atributos de `<img>` y metaetiquetas, y capturas a 390, 768 y 1440 px en claro y en oscuro), con `pnpm run build` y `pnpm run preview`.
2. Compara el `<head>` de ambas páginas con el del layout y anota lo que no cubre.
3. Con consulta previa, mueve `public/galeria.html` a `src/pages/galeria.astro` con `git mv` y reemplaza `<head>`, nav y pie por el layout con sus propiedades (`conPie` según la página).
4. Con consulta previa, mueve `public/taller.html` a `src/pages/taller.astro` y haz lo mismo.
5. Ejecuta `pnpm run build` y `pnpm run preview`, y compara ambas páginas con su referencia.
6. Comprueba que la barra de progreso de la galería sigue avanzando al hacer scroll y que el revelado al hacer scroll sigue funcionando en ambas, con y sin `prefers-reduced-motion: reduce`.
7. Comprueba que `clases` e `index`, aún en `public/`, tienen la misma suma SHA-256 en `dist/`.
8. Escribe la bitácora y actualiza el registro.

## Criterios de aceptación

- [ ] `public/galeria.html` y `public/taller.html` no existen y sus `.astro` conservan el historial (`git log --follow`).
- [ ] Árbol de accesibilidad, listas de atributos y metaetiquetas de ambas páginas idénticos a la referencia (`diff` sin salida, salvo identificadores de Playwright).
- [ ] Capturas a 390, 768 y 1440 px, en claro y en oscuro, sin diferencias visibles, y consola sin errores en ambas.
- [ ] La barra de progreso de la galería cambia de ancho al hacer scroll (dos lecturas del ancho con Playwright a distinta altura).
- [ ] `clases` e `index` siguen con la misma suma SHA-256 en `dist/` que en `public/`.
- [ ] `pnpm run build` termina sin errores ni la advertencia `No utility classes were detected`, y el CSS compilado es idéntico al de la 05-02 (SHA-256).

## Fuera de alcance

- Clases e inicio (05-04 y 05-05).
- Cualquier corrección de contenido o de diseño detectada al migrar: se anota como propuesta.

## Datos requeridos

### Del cliente

- Ninguno.

### Del desarrollador

- Ninguno.
