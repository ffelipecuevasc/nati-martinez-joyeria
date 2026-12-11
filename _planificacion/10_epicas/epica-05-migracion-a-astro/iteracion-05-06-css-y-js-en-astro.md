# Iteración 05-06 · Estilos y JavaScript dentro de Astro

- **Épica:** 05 · Migración a Astro
- **Estado:** Pendiente
- **Rama sugerida:** iteracion/05-06-css-y-js-en-astro
- **Depende de:** 05-03, 05-04, 05-05
- **Especificación:** —
- **Reglas de negocio:** —
- **RDA relacionadas:** RDA de Astro (05-01), RDA de hosting en Workers (Épica 02), RDA-004, RDA-010
- **Hallazgos que cierra:** —

## Objetivo

Que Astro compile la hoja de Tailwind y empaquete los módulos de JavaScript, con un solo comando de compilación y sin CSS compilado en el repositorio, manteniendo las mismas reglas de estilo y el mismo comportamiento en las cinco páginas.

## Punto de partida

- Las cinco páginas están en `src/pages/` (05-02 a 05-05) y siguen enlazando `./static/css/output/tailwind.css` y `./static/js/index.js`, que viven en `public/` y se copian sin procesar.
- `pnpm run build` ejecuta primero la CLI de Tailwind (`build:css`) y después `astro build`. El CSS compilado se versiona (RDA de hosting vigente).
- Astro procesa con Vite los CSS importados desde un `.astro` y aplica el `postcss.config.js` del proyecto, que ya carga `tailwindcss` y `autoprefixer`; no hace falta ninguna integración. La integración `@astrojs/tailwind` está obsoleta y no se usa.
- Un `<script>` sin atributos en un `.astro` se empaqueta como módulo y se publica en `dist/_astro/` con un nombre con hash.

## Alcance y entregables

- `src/styles/styles.css` (movido con `git mv` desde `public/static/css/input/styles.css`), importado en el *frontmatter* de `BaseLayout.astro`.
- `src/scripts/` (movido con `git mv` desde `public/static/js/`), importado desde un `<script>` sin `is:inline` en `BaseLayout.astro`.
- `tailwind.config.js` con `content` en `./src/**/*.{astro,js}` y su comentario al día.
- `public/static/css/` y `public/static/js/` eliminados; `public/static/img/` y los archivos de Workers se quedan.
- Script `build:css` retirado y `build` = `astro build`.
- Actualización de la RDA de hosting (el CSS compilado deja de versionarse) y de RDA-010 (`styles.css` ya no se publica).

## Plan técnico

- **CSS:** `import "../styles/styles.css";` en el layout. Astro genera una hoja con hash en `dist/_astro/` y la enlaza en cada página con una ruta absoluta (`/_astro/…`). Con `build.inlineStylesheets` en su valor por defecto (`auto`), una hoja pequeña podría quedar en línea; con unos 32 KB actuales no debería, pero se comprueba en `dist/`. Si queda en línea, se fija `inlineStylesheets: "never"` con consulta, para respetar la regla de cero CSS en línea y que la hoja quede en caché entre páginas.
- **JavaScript:** `<script>import "../scripts/index.js";</script>` en el layout. Un solo paquete para las cinco páginas, como hoy: cada `init*()` ya se auto-protege, y separar un paquete por página no ahorra nada medible con este tamaño. Se comprueba que Astro lo publica como archivo y no en línea.
- **Rutas:** las hojas y scripts que genera Astro usan rutas absolutas desde la raíz. El sitio se publica en la raíz del dominio, así que funciona; servirlo desde una subcarpeta dejaría de funcionar sin configurar `base`. La regla de rutas relativas de `AGENTS.md` §9.4 se propone acotada a los enlaces e imágenes escritos a mano.
- **Caché:** los archivos de `/_astro/` cambian de nombre cuando cambia su contenido, así que admiten una caché larga (`Cache-Control: public, max-age=31536000, immutable`) con `public/_headers`. Es una mejora de rendimiento que se decide aparte: PENDIENTE_DESARROLLADOR (recomendación: sí, en esta iteración, porque es parte de adoptar el empaquetado de Astro y se mide en la 05-07).
- **Estándares que aplican:** sin dependencias nuevas, sin integraciones, sin cambiar el código de los módulos salvo las rutas de importación si hiciera falta.

## Tareas

1. Guarda fuera del repositorio la referencia: el CSS compilado actual, la lista ordenada de sus selectores (extraída con un comando reproducible, anotado en la bitácora) y su peso, y el árbol de accesibilidad y capturas de las cinco páginas en claro y en oscuro a 390 y 1440 px.
2. Con consulta previa, mueve `styles.css` a `src/styles/` y los módulos a `src/scripts/` con `git mv`, y elimina `public/static/css/output/tailwind.css` con `git rm`.
3. Importa la hoja y el script en `BaseLayout.astro` y retira del layout el `<link>` a `tailwind.css` y el `<script is:inline>` de `index.js`.
4. Con consulta previa, ajusta `content` y el comentario de `tailwind.config.js`, y los scripts de `package.json` (`build` = `astro build`; `dev` = `astro dev`).
5. Ejecuta `pnpm run build` y compara la lista de selectores de la hoja nueva con la de referencia, y su peso.
6. Con `pnpm run preview`, comprueba las cinco páginas: árbol de accesibilidad, capturas, consola, cambio de tema (con su View Transition), menú móvil con `Escape`, revelado al hacer scroll, barra de progreso de la galería, revelado de contacto y barra del inicio al bajar, también con `prefers-reduced-motion: reduce`.
7. Si el desarrollador lo aprueba, crea o amplía `public/_headers` con la caché de `/_astro/*` y comprueba la cabecera en `wrangler dev` (lo ejecuta el desarrollador).
8. Registra las actualizaciones de las RDA y las propuestas (`AGENTS.md` §6, §7, §9.2, §9.4, §9.6, §9.8 y §9.12; `README.md` §3 y §4; `DESIGN.md` si cita rutas de `static/`), escribe la bitácora y actualiza el registro.

## Tareas del desarrollador

1. Decidir la caché larga de `/_astro/*`.
2. Si se aprueba, ejecutar `wrangler dev` para medir la cabecera.
3. Desplegar y avisar para verificar en producción.

## Criterios de aceptación

- [ ] `public/static/css/` y `public/static/js/` no existen; `src/styles/styles.css` y `src/scripts/` conservan su historial (`git log --follow`).
- [ ] `git ls-files` no lista ningún CSS compilado.
- [ ] `pnpm run build` termina sin errores ni la advertencia `No utility classes were detected`, con un solo comando (`astro build`).
- [ ] La lista de selectores de la hoja nueva es igual a la de referencia (`diff` sin salida); si difiere, cada diferencia se explica en la bitácora (por ejemplo, prefijos que agrega o quita Autoprefixer) y el desarrollador la acepta.
- [ ] Cada página de `dist/` enlaza una sola hoja de `/_astro/` y un solo script de `/_astro/`, sin CSS ni JavaScript en línea salvo el anti-parpadeo y el `<style>` del `noscript` (lectura de `dist/`).
- [ ] Árbol de accesibilidad y capturas de las cinco páginas sin diferencias frente a la referencia; consola sin errores.
- [ ] Los seis comportamientos de la tarea 6 funcionan, comprobados uno por uno con Playwright.
- [ ] Peso transferido de CSS y JavaScript por página igual o menor que la referencia (Playwright, peticiones de red), o la diferencia explicada y aceptada por el desarrollador.

## Riesgos

- **Selectores perdidos:** un glob de `content` incompleto deja clases sin generar sin dar error. Lo detecta la comparación de selectores de la tarea 5.
- **Orden de la hoja:** Astro inserta la hoja en el `<head>`; si queda después de Google Fonts o el anti-parpadeo queda después de la hoja, puede aparecer un destello. Se comprueba el orden en `dist/` y con una recarga en oscuro.
- **Módulos en otra fase de carga:** el script empaquetado es un módulo diferido, igual que hoy; si Astro lo inserta en el `<head>`, `bootstrap()` sigue esperando el DOM, pero se comprueba que el revelado no parpadea.

## Despliegue

- Lo hace el desarrollador. Verificación: las cinco páginas en producción cargan la hoja y el script de `/_astro/` con `200`, y la consola no tiene errores.
- Reversión: desplegar el commit de la 05-05, que todavía publica `tailwind.css` y `static/js/`.

## Fuera de alcance

- Subir a Tailwind 4 o cambiar PostCSS.
- Dividir el JavaScript por página o reescribir módulos.
- Optimizar imágenes con `astro:assets`.

## Datos requeridos

### Del cliente

- Ninguno.

### Del desarrollador

- Caché larga de `/_astro/*`: sí o no.
