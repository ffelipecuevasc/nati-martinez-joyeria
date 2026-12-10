# Iteración 01-04 · Dimensiones, carga y licencias de las imágenes

- **Épica:** 01 · Estabilización y medición
- **Estado:** En revisión
- **Rama sugerida:** iteracion/01-04-imagenes-dimensiones-y-licencias
- **Depende de:** 01-02
- **Especificación:** —
- **Reglas de negocio:** —
- **RDA relacionadas:** —
- **Hallazgos que cierra:** AUD-01-003, AUD-01-004, AUD-01-007

## Objetivo

Que todas las imágenes tengan dimensiones explícitas, el atributo de carga correcto y una licencia documentada, sin cambiar el aspecto del sitio y sin empeorar el CLS medido en la línea base.

## Punto de partida

- 18 `<img>` remotas, ninguna con `width` ni `height` (AUD-01-004).
- 4 imágenes sin `loading`: 3 en `taller.html` y 1 en `contacto.html` (AUD-01-007).
- `DESIGN.md` documenta la licencia de 4 de las 8 fotos de Unsplash; las 2 de `lh3.googleusercontent.com/aida-public` no tienen origen ni licencia conocidos (AUD-01-003).
- El estado HTTP de cada imagen está en `linea-base-produccion.md` (iteración 01-02).

## Alcance y entregables

- `width` y `height` en las 18 `<img>`, con la proporción real de cada imagen.
- `loading` en todas las imágenes.
- Inventario de imágenes con su licencia, en la bitácora, y la propuesta de tabla completa para `DESIGN.md`, sección 7.

## Tareas

1. Arma el inventario: cada imagen con su página, uso, URL, código HTTP (de la línea base), autor y licencia, o «desconocida».
2. Obtén las dimensiones intrínsecas de cada imagen tal como se pide (por ejemplo, con el parámetro `w=800` de Unsplash) y agrega `width` y `height` con esa proporción. Comprueba que las clases existentes sigan controlando el tamaño mostrado.
3. Define `loading="eager"` o `loading="lazy"` en las 4 imágenes que no lo tienen, según su posición respecto del pliegue.
4. Aplica la decisión del desarrollador sobre las 2 imágenes de `lh3.googleusercontent.com`.
5. Ejecuta `pnpm run build` y toma capturas de las cinco páginas antes y después, a 390 y 1440 px, en claro y en oscuro.
6. Mide el CLS de las cinco páginas con la misma herramienta de la línea base y compáralo.
7. Registra en `propuestas-documentos-protegidos.md` la tabla de licencias completa para `DESIGN.md`, sección 7.
8. Escribe la bitácora, actualiza `auditoria-tecnica.md` y el registro.

## Criterios de aceptación

- [x] 0 `<img>` sin `width` y `height`, y 0 sin `loading` en las cinco páginas (conteo con un script o `grep`).
- [x] Cada imagen en uso tiene licencia documentada en el inventario; ninguna queda como «desconocida» sin decisión del desarrollador.
- [x] Las capturas antes y después no muestran diferencias.
- [x] El CLS de cada página es igual o menor que el de `linea-base-produccion.md`.
- [x] La propuesta para `DESIGN.md` está registrada.

## Fuera de alcance

- Reemplazar las imágenes de maqueta por fotografías propias (Épica 03).
- Convertir o alojar las imágenes en el repositorio.

## Datos requeridos

### Del cliente

- Ninguno.

### Del desarrollador

- Qué hacer con las 2 imágenes de `lh3.googleusercontent.com/aida-public`: reemplazarlas por fotos de Unsplash con licencia documentada o confirmar su origen y licencia (PENDIENTE_DESARROLLADOR).
