# Iteración 06-04 · Página de guía de tallas

- **Épica:** 06 · Ajustes continuos
- **Estado:** Pendiente
- **Rama sugerida:** iteracion/06-04-pagina-guia-de-tallas
- **Depende de:** Épica 04 cerrada (la página nace con los componentes refinados); P-011 aplicada (alcance de seis páginas); decisión del enlace en el nav; datos de la clienta
- **Especificación:** —
- **Reglas de negocio:** —
- **RDA relacionadas:** RDA-001, RDA-002, RDA-011
- **Hallazgos que cierra:** —

## Objetivo

Publicar `guia-de-tallas.html`, una página que explica cómo saber la talla de una pulsera, un collar y un anillo, con tres secciones desplegables sin JavaScript y la tabla de tallas de anillo. Su objetivo es que quien encarga una pieza pueda dar su medida.

## Punto de partida

- El sitio tiene cinco páginas en `public/` (RDA-010) y `AGENTS.md` §1 fija el alcance en esas cinco. P-011 propone sumar esta sexta.
- `AGENTS.md` §9.9 exige que una página nueva tenga su enlace en el nav de todas las páginas, en escritorio y en el menú móvil. A 768 px el nav ya se monta sobre el logotipo (propuesta para la 04-02). Verificar cómo lo dejó la Épica 04 antes de sumar un enlace.
- `content` de Tailwind cubre `./public/*.html`: la página nueva queda cubierta sin cambiar la configuración.
- Referencia de contenido: las capturas de la guía de tallas de La Diamantería que entregó el desarrollador el 2026-12-11. Tiene tres secciones desplegables (pulsera, collar y anillo), con texto en la de pulsera, un diagrama de largos en la de collar y texto con tabla en la de anillo.

## Alcance y entregables

- `public/guia-de-tallas.html` con todo lo que exige `AGENTS.md` §9.8 (anti-parpadeo, fuentes, favicon, CSS, `noscript` y módulo de entrada), metadatos como los de la 01-03 y un solo `<h1>`.
- Tres secciones con `<details>` y `<summary>` nativos (accesibles con teclado y sin JavaScript): «Talla de pulsera», «Talla de collar» y «Talla de anillo». El indicador más/menos se dibuja con CSS en `styles.css`, sin íconos nuevos de Material Symbols.
- Tabla de tallas de anillo como `<table>` semántica, con `<caption>`, `<th scope="col">` y desplazamiento horizontal en móvil si no cabe.
- Sección de collar con la lista de largos en texto. La ilustración llega en la 06-05; mientras tanto, la sección se entiende sin ella.
- Enlaces a la página según la decisión del desarrollador, y un enlace desde `contacto.html` («¿No sabes tu talla?»), si la clienta lo aprueba.
- `producto.md` actualizado (sección 2: seis páginas).

## Contenido aprobado (copiar tal cual)

Los textos los redacta el agente **con palabras propias**, sin copiar los de La Diamantería, y la clienta los aprueba antes de publicarlos. Hasta entonces, la página no se publica y los textos llevan `PENDIENTE_CLIENTE`. Contenido que deben transmitir:

- **Pulsera:** medir la muñeca con una huincha justo detrás del hueso, sumar entre 0,5 y 1 cm según se prefiera ajustada o suelta, y que esa medida es la talla. Cómo pedir una talla a medida: PENDIENTE_CLIENTE (el sitio no tiene carro ni notas de pedido; probablemente por WhatsApp o correo).
- **Collar:** largos de referencia de 35, 40, 45, 50, 60, 70 y 80 cm, y en qué parte del cuerpo cae cada uno. Qué largos ofrece la orfebre: PENDIENTE_CLIENTE.
- **Anillo:** medir con una regla el diámetro interno de un anillo que quede bien; si la medida queda entre dos tallas, elegir la mayor; la medida puede variar unos milímetros según el ancho de la argolla, el tamaño de la piedra o el trabajo hecho a mano; ante dudas, escribir a la orfebre.
- **Tabla de anillo:** datos de referencia tomados de la captura del desarrollador, **por confirmar con la clienta** (rango completo y valores que ella usa en su taller):

| Talla US | Talla CH | Diámetro interno |
| :------- | :------- | :--------------- |
| 4 | 7 | 15 mm |
| 4.5 | 8 | 15,3 mm |
| 5 | 9 | 15,6 mm |
| 5.5 | 10 | 15,9 mm |
| 5.75 | 11 | 16,2 mm |
| 6 | 12 | 16,5 mm |
| 6.5 | 13 | 16,8 mm |
| 7 | 14 | 17,2 mm |
| 7.5 | 15 | 17,5 mm |

## Decisiones del desarrollador

- **Dónde se enlaza la página:** PENDIENTE_DESARROLLADOR. (a) En el nav de todas las páginas, como exige hoy `AGENTS.md` §9.9: un sexto enlace en un nav que ya se aprieta a 768 px. (b) Solo en el pie de todas las páginas y desde contacto, con una excepción a §9.9 propuesta como P-nueva. **Recomendación: (b).** Es contenido de apoyo, como en los sitios de joyería de referencia, y no compite con las cinco secciones principales.

## Tareas

1. Confirma que P-011 está aplicada, que la decisión del enlace está tomada y que la clienta aprobó los textos y la tabla; si falta algo, no empieces.
2. Crea `guia-de-tallas.html` a partir de la estructura de una página existente (`<head>`, nav, pie y scripts), con su título, `meta description`, `canonical` y Open Graph.
3. Escribe las tres secciones con `<details>`/`<summary>` y los textos aprobados, y la tabla de anillo semántica.
4. Agrega a `styles.css` una clase semántica para el desplegable (indicador más/menos con CSS, foco visible y transición que respeta `prefers-reduced-motion`), con roles semánticos y sin hex sueltos.
5. Agrega los enlaces a la página en las otras cinco según la decisión (nav de escritorio y móvil, o pie), y el enlace desde contacto si la clienta lo aprobó.
6. Ejecuta `pnpm run build` y comprueba que el CSS contiene las clases nuevas.
7. Verifica la página nueva y las que cambiaron a 390, 768 y 1440 px, en claro y en oscuro: teclado (abrir y cerrar con Enter y Espacio), contraste de la tabla, consola y enlaces.
8. Actualiza `producto.md`, registra en `propuestas-documentos-protegidos.md` lo que `DESIGN.md` (componente desplegable y tabla) y, con la opción (b), `AGENTS.md` §9.9 deben decir, y escribe la bitácora.

## Criterios de aceptación

- [ ] `public/guia-de-tallas.html` existe, tiene un solo `<h1>`, `lang="es"`, los elementos de `AGENTS.md` §9.8 y sus metadatos con la URL limpia `https://nataliamartinez.cl/guia-de-tallas`.
- [ ] Las tres secciones abren y cierran con teclado y funcionan sin JavaScript (comprobado con JavaScript desactivado o en el `noscript`).
- [ ] La tabla tiene `<caption>` y encabezados con `scope`, y a 390 px no desborda la página (se desplaza dentro de su contenedor).
- [ ] La página nueva tiene su enlace en las otras cinco según la decisión (conteo con `grep -c 'guia-de-tallas.html'` por página), con su estado activo en el nav si va en él.
- [ ] Contraste de todo texto nuevo de 4,5:1 o más en claro y en oscuro, medido.
- [ ] Ningún texto copiado de La Diamantería (comparado frase por frase con las capturas) y ningún `PENDIENTE_CLIENTE` en lo publicado.
- [ ] Consola sin errores y CLS de 0,000 en la página nueva.

## Riesgos

- **La Épica 05 (Astro) pasa a seis páginas:** si esta iteración termina antes de la 05-01, las iteraciones de la Épica 05 deben incluir la página nueva al revisarse (ver la definición de la Épica 05).
- **Tabla incompleta:** la captura cubre de la talla 7 a la 15 chilena. Publicar un rango corto puede dejar fuera a parte de las personas; el rango lo define la clienta.

## Fuera de alcance

- La ilustración de largos de collar (06-05).
- Un formulario para personalizar joyas o elegir talla (como el de La Diamantería): el sitio no recibe datos por formularios (`producto.md`, sección 3; RDA-001).
- Medidor de anillos imprimible.

## Datos requeridos

### Del cliente

- Aprobación de los textos de las tres secciones.
- Tabla de tallas de anillo que usa en su taller (rango completo).
- Largos de collar que ofrece.
- Canal para pedir una talla a medida y aprobación del enlace desde contacto.

### Del desarrollador

- Decisión del enlace en el nav o en el pie, y aplicación de P-011.
