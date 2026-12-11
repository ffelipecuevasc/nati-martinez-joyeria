# Iteración 05-04 · Página de clases

- **Épica:** 05 · Migración a Astro
- **Estado:** Pendiente
- **Rama sugerida:** iteracion/05-04-clases
- **Depende de:** 05-02
- **Especificación:** —
- **Reglas de negocio:** —
- **RDA relacionadas:** RDA de Astro (05-01)
- **Hallazgos que cierra:** —

## Objetivo

Migrar `clases.html` a `src/pages/clases.astro` con el layout de la 05-02, sin que cambie lo que recibe el navegador.

## Punto de partida

- Layout y componentes listos (05-02). Si la 05-03 ya está terminada, el layout puede tener un `<slot name="head" />`.
- Hoy `clases.html` repite el mismo bloque por cada nivel de clase (título, nivel, descripción, imagen y enlace). Verificar al empezar cuántos bloques hay y si siguen teniendo la misma estructura tras las épicas 03 y 04.

## Alcance y entregables

- `src/pages/clases.astro`, movida con `git mv` desde `public/clases.html`.
- Si los bloques de nivel son idénticos en estructura, un arreglo de datos dentro de la misma página recorrido con `.map()`; si difieren en algo más que el texto, se dejan escritos uno por uno. No se crea un componente ni una colección de contenido para tres o cuatro bloques de una sola página.

## Tareas

1. Guarda fuera del repositorio la referencia de `clases` (árbol de accesibilidad, listas de `href`, `src`, atributos de `<img>` y metaetiquetas, y capturas a 390, 768 y 1440 px en claro y en oscuro).
2. Compara los bloques de nivel y decide, con el criterio de «Alcance y entregables», si van como arreglo o escritos; anota la decisión y su motivo en la bitácora.
3. Con consulta previa, mueve `public/clases.html` a `src/pages/clases.astro` con `git mv` y reemplaza `<head>`, nav y pie por el layout.
4. Si corresponde, pasa los bloques de nivel a un arreglo copiando los textos tal cual.
5. Ejecuta `pnpm run build` y `pnpm run preview`, y compara con la referencia.
6. Comprueba que `index`, aún en `public/`, tiene la misma suma SHA-256 en `dist/`.
7. Escribe la bitácora y actualiza el registro.

## Criterios de aceptación

- [ ] `public/clases.html` no existe y `src/pages/clases.astro` conserva el historial (`git log --follow`).
- [ ] Árbol de accesibilidad, listas de atributos y metaetiquetas idénticos a la referencia (`diff` sin salida, salvo identificadores de Playwright).
- [ ] Capturas a 390, 768 y 1440 px, en claro y en oscuro, sin diferencias visibles, y consola sin errores.
- [ ] Los textos de los niveles en `dist/clases.html` coinciden carácter a carácter con la referencia (`diff` del texto extraído).
- [ ] `index` sigue con la misma suma SHA-256 en `dist/` que en `public/`.
- [ ] `pnpm run build` termina sin errores ni advertencias de Tailwind, y el CSS compilado es idéntico al de la iteración anterior (SHA-256).

## Fuera de alcance

- Cambiar los textos o los niveles de las clases.
- Crear colecciones de contenido de Astro o archivos de datos aparte.

## Datos requeridos

### Del cliente

- Ninguno.

### Del desarrollador

- Ninguno.
