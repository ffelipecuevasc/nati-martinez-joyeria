# Iteración 06-01 · Tipografía de rótulos más cercana a la referencia

- **Épica:** 06 · Ajustes continuos
- **Estado:** Pendiente
- **Rama sugerida:** iteracion/06-01-tipografia-de-rotulos
- **Depende de:** P-009 aplicada (`DESIGN.md` restaurado por el desarrollador)
- **Especificación:** —
- **Reglas de negocio:** —
- **RDA relacionadas:** RDA-006 (se reemplaza parcialmente), RDA-009 (regla 3), RDA-011
- **Hallazgos que cierra:** —

## Objetivo

Que los rótulos, la navegación y los botones del sitio pasen de Cinzel a una sans geométrica libre en mayúsculas espaciadas, lo más cercana posible a la tipografía de los rótulos de Cartier, sin cambiar títulos, logotipo ni texto corrido.

## Punto de partida

Revisado el 2026-12-11 sobre el commit `3ea5b59`. Verificar leyendo los archivos antes de escribir:

- `tailwind.config.js` define tres familias: `primary` = Playfair Display (títulos y logotipo, en itálica), `secondary` = Cinzel (rótulos en mayúsculas) y `body` / `sans` = Montserrat (texto corrido, pesos 300 y 400). El comentario de `fontFamily` ya anota `Brilliant Cut Pro` como «inspiración comercial NO usable sin licencia».
- Las cinco páginas cargan desde Google Fonts `Cinzel:wght@400;500;600`, `Playfair Display` (normal e itálica, 400 a 600) y `Montserrat:wght@300;400`.
- Usos en las cinco páginas: `font-secondary` 66, `font-primary` 34 y `font-body` 32 (conteo con `grep -o`).
- `public/static/css/input/styles.css` no nombra familias: todas llegan por los tokens.

**Comparación con la referencia.** La imagen de Cartier entregada por el desarrollador muestra dos cosas: el logotipo, que es un dibujo caligráfico exclusivo de la marca (no aplica), y los rótulos («JOYERÍA», «TODAS LAS COLECCIONES», «ANILLOS»), en Brilliant Cut: una sans geométrica, ancha y de trazo uniforme, en mayúsculas con espaciado amplio. En el sitio, ese mismo rol lo cumple Cinzel, que es una serif de inscripción romana. Los títulos en Playfair Display itálica no tienen equivalente en la captura y no se tocan. **Conclusión: el sitio no tiene hoy una tipografía similar en ese rol, así que el cambio sí corresponde.**

## Alcance y entregables

- El token `font-secondary` apunta a la familia elegida; las 66 clases del HTML no cambian de nombre.
- `<link>` de Google Fonts de las cinco páginas sin Cinzel y, si la familia elegida no es Montserrat, con ella en los pesos que se usen.
- Ajuste del espaciado de los rótulos si la familia nueva lo pide (tokens `luxury`, `luxury-wide`, `luxury-ultrawide`), sin valores arbitrarios nuevos.
- RDA nueva que reemplaza parcialmente a RDA-006 y actualización de RDA-009 (regla 3).
- Líneas de las iteraciones 04-01, 04-03 y 04-05 que citan Cinzel, actualizadas.
- Propuesta para `DESIGN.md` (sección 3 «Tipografía» y la capa 1 de la sección 9).

## Decisiones del desarrollador

- Elegir la familia entre las candidatas, con las capturas de la tarea 2 a la vista: PENDIENTE_DESARROLLADOR hasta esa tarea.

| Candidata | Por qué se acerca | Costo | Recomendación |
| :-------- | :---------------- | :---- | :------------ |
| **Montserrat 400** en mayúsculas | Geométrica, ancha y de trazo uniforme, como Brilliant Cut. Cartier usa la misma familia para rótulos y texto; aquí pasaría igual | Ya se carga: el sitio **pierde** la descarga de Cinzel y no suma ninguna | **Recomendada** |
| Jost 400 | Geométrica de corte Futura, más estrecha y de aspecto más «moda» | Una familia nueva | Alternativa |
| Josefin Sans 400 | Geométrica de mayúsculas elegantes, con un aire vintage | Una familia nueva | Alternativa |

## Tareas

1. Lee `DESIGN.md` completo (secciones 3 y 9), RDA-006 y RDA-009, y confirma el punto de partida y los conteos.
2. Con Playwright MCP en el servidor local, toma capturas del nav, de un botón y de un rótulo del inicio a 390 y 1440 px, en claro y en oscuro, con Cinzel y con cada candidata. Para probarlas, cambia el token en `tailwind.config.js` y el `<link>` solo en `index.html`, sin dejar nada de eso en el repositorio. Presenta la comparación al desarrollador y espera su elección.
3. Con la familia elegida, cambia `secondary` en `fontFamily` (consulta previa: es configuración de la raíz), con un respaldo genérico `sans-serif`, y actualiza el comentario de la referencia comercial.
4. Actualiza el `<link>` de Google Fonts en las cinco páginas: sin Cinzel y con los pesos exactos que se usan (`grep` de `font-medium` y `font-semibold` junto a `font-secondary`). Si la elegida es Montserrat y algún rótulo usa 500, decide con el desarrollador entre sumar el peso 500 o bajar ese rótulo a 400.
5. Revisa el espaciado de los rótulos con la familia nueva y ajusta los tokens de `letterSpacing` solo si las capturas muestran rótulos apretados o desarmados.
6. Ejecuta `pnpm run build`, comprueba que el CSS contiene la familia nueva y no contiene `Cinzel`, y mide el peso de las fuentes descargadas en las cinco páginas (`woff2`, con las peticiones de red).
7. Escribe la RDA nueva, la actualización de RDA-009, las líneas de 04-01, 04-03 y 04-05, y la propuesta para `DESIGN.md` con el texto actual copiado literalmente.
8. Verifica las cinco páginas según la definición de terminado y escribe la bitácora con las capturas antes y después.

## Criterios de aceptación

- [ ] `grep -c 'Cinzel'` da 0 en las cinco páginas, en `tailwind.config.js` (salvo el comentario, si lo nombra como familia anterior) y en `public/static/css/output/tailwind.css`.
- [ ] Las 66 clases `font-secondary` se mantienen y se renderizan con la familia elegida (comprobado en el estilo calculado de un rótulo, el nav y un botón de cada página).
- [ ] Peso de las fuentes por página igual o menor que en la medición vigente de `linea-base-produccion.md`. Con Montserrat se espera menor. Con una familia nueva, cualquier aumento se mide y lo acepta el desarrollador.
- [ ] Contraste de los rótulos sin cambios respecto de `DESIGN.md`: la familia cambia, los colores no.
- [ ] Capturas antes y después a 390, 768 y 1440 px, en claro y en oscuro, sin rótulos cortados ni desbordes, y consola sin errores nuevos.
- [ ] RDA nueva `Aceptada` y propuesta para `DESIGN.md` registrada.

## Riesgos

- **Rótulos más anchos:** una sans geométrica en mayúsculas ocupa más que Cinzel y puede empeorar el problema del nav a 768 px que ya está anotado para la 04-02. Se mide en la tarea 2 y se anota en la bitácora; no se corrige de paso.
- **Menos contraste entre rótulo y texto:** si la elegida es Montserrat, rótulos y texto comparten familia. La diferencia queda en las mayúsculas, el espaciado y el tamaño, igual que en la referencia.

## Fuera de alcance

- Playfair Display (títulos y logotipo) y el texto corrido.
- El logotipo «Natalia Martínez»: no se imita el logotipo de Cartier ni el de ninguna otra marca.
- Comprar o usar Brilliant Cut o cualquier fuente propietaria de otra marca.
- La escala tipográfica y el rótulo de 11 px de la Épica 04 (04-01).

## Datos requeridos

### Del cliente

- Ninguno.

### Del desarrollador

- La familia elegida (tarea 2).
- P-009 aplicada antes de empezar.
