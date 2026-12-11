# Épica 06 · Ajustes continuos

- **Estado:** Permanente (siempre abierta, RDA-011)
- **Objetivo:** reunir en un solo lugar los ajustes menores que el sitio necesita a lo largo de su vida (cambios de imágenes, de tipografía o la incorporación de recursos), cada uno como una iteración pequeña, sin abrir una épica nueva por cada ajuste.

## Alcance

1. Cambios acotados de tipografía, imágenes, textos ya aprobados o recursos de contenido que no cambian la arquitectura del sitio.
2. Reemplazo de las imágenes de maqueta por fotografías propias de la clienta (trasladado desde la Épica 03, iteración 03-03).
3. Recursos de contenido nuevos que el desarrollador apruebe, como la guía de tallas.
4. Las propuestas a `DESIGN.md`, `AGENTS.md` o `README.md` que cada ajuste vuelva necesarias.

## Fuera de alcance

- Cambios de arquitectura, de stack o de hosting: van en su propia épica (Épicas 02 y 05).
- Rediseños o cambios de estructura de varias páginas a la vez: van en su propia épica (Épica 04).
- Funcionalidades que cambian el nivel de proceso (formularios con datos personales, tienda, reservas, cuentas): requieren revisar RDA-001.
- Correcciones de errores sueltos: siguen el flujo de corrección (`_planificacion/README.md`, sección 4.3), salvo que el desarrollador las agrupe aquí.

## Iteraciones

La tabla crece con el tiempo: cada ajuste nuevo entra como la siguiente iteración `06-NN`, con su archivo escrito con `plantillas/iteracion.md` en el momento en que el desarrollador lo pide. Las iteraciones no tienen orden fijo entre sí; cada una declara de qué depende.

| Iteración | Nombre | Depende de |
| :-------- | :----- | :--------- |
| 06-01 | [Tipografía de rótulos más cercana a la referencia](iteracion-06-01-tipografia-de-rotulos.md) | P-009 aplicada |
| 06-02 | [Fotografías propias · inicio y Open Graph](iteracion-06-02-fotografias-inicio-y-open-graph.md) | Fotografías de la clienta; decisión de formatos |
| 06-03 | [Fotografías propias · galería, taller, clases y contacto](iteracion-06-03-fotografias-galeria-taller-clases-contacto.md) | 06-02 |
| 06-04 | [Página de guía de tallas](iteracion-06-04-pagina-guia-de-tallas.md) | Épica 04 cerrada; P-011; datos de la clienta |
| 06-05 | [Ilustración de largos de collar](iteracion-06-05-ilustracion-largos-de-collar.md) | 06-04 |

## Decisiones de la épica

- RDA-011: la épica es permanente; no se cierra al terminar sus iteraciones (2026-12-11).
- La iteración 03-03 «Fotografías propias» de la Épica 03 se traslada a esta épica como 06-02 y 06-03 (2026-12-11).
- Referencia tipográfica para la 06-01: la tipografía sans de los rótulos de Cartier (Brilliant Cut, propietaria de la marca y no disponible públicamente). Se busca una fuente libre que se le acerque, nunca la fuente de la marca ni una imitación de su identidad (`AGENTS.md`, sección 9.13).
- Referencia de contenido para la 06-04 y la 06-05: la guía de tallas de `https://ladiamanteria.cl/pages/guia-de-tallas` (capturas entregadas por el desarrollador el 2026-12-11). Se toma como referencia de **qué** informar; los textos se redactan con palabras propias y las ilustraciones se dibujan desde cero. No se copian textos ni imágenes de ese sitio.

## Reglas comunes de la épica

- Cada iteración respeta el tamaño máximo (`_planificacion/README.md`, sección 3): un objetivo, revisable en unos 30 minutos y 8 tareas como máximo. Un ajuste más grande se parte en dos iteraciones o se lleva a una épica propia.
- Cada iteración se verifica a 390, 768 y 1440 px, en claro y en oscuro, con capturas antes y después en su bitácora.
- El peso por página y el CLS no empeoran respecto de la medición vigente de `linea-base-produccion.md`, salvo lo que el desarrollador acepte con su constancia en la bitácora.
- Todo cambio que `DESIGN.md`, `AGENTS.md` o `README.md` deban documentar se registra en `propuestas-documentos-protegidos.md`; no se editan.
- Ninguna imagen entra sin su licencia confirmada (`AGENTS.md`, sección 9.14).
- Si una iteración de esta épica se ejecuta antes que una iteración pendiente de otra épica que toca lo mismo (por ejemplo, la Épica 04 o la 05), la iteración de esta épica deja anotado en su bitácora qué líneas de esas iteraciones hay que ajustar, y las ajusta en la misma pasada si son solo documentos `.md`.

## Criterio de término

- No aplica: la épica es permanente (RDA-011). Cada iteración se da por terminada con sus propios criterios de aceptación.

## Cierre

La épica no se cierra. Si el desarrollador decide cerrarla algún día, se reemplaza RDA-011 y se escribe `bitacoras/bitacora-06-cierre.md`.

- **Bitácora de cierre:** no aplica
