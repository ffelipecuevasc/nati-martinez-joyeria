# Auditoría 02 · Revisión de diseño del sitio

| Metadato | Valor |
| :------- | :---- |
| Fecha | 2026-12-08 |
| Auditor | Claude (Claude Code, modelo Opus 5.5), con la skill de diseño Impeccable |
| Commit auditado | `7817753`, rama `main` |
| Alcance | Diseño, interacción y jerarquía visual de las cinco páginas, con foco en `index.html` |
| Método | Lectura del código; capturas de `index.html` servido en local a 390 y 1440 px, en claro y en oscuro (fuentes locales equivalentes a Google Fonts e imágenes remotas reemplazadas por un fondo neutro, porque el entorno no tenía acceso a ellas); conteos con `grep` sobre los cinco HTML |
| Limitaciones | Las fotografías no se vieron: los juicios sobre imágenes se basan en el código (filtros, proporciones). Las páginas distintas de `index.html` se revisaron solo en el código |

## 1. Veredicto

La base visual es sólida y coherente con `DESIGN.md`: paleta, tipografía y el filete como motivo. Lo que impide que el sitio se vea de alta gama es una mezcla de fallas de interacción (enlaces que van a otra página, botones sin acción, nombres de obras que no se ven en pantallas táctiles) y una composición plana: títulos centrados del mismo tamaño en todas las secciones, el mismo espacio entre ellas, tarjetas iguales y rótulos sobre cada título. La propuesta aprobada para corregirlo es la Épica 04 (RDA-009).

## 2. Qué se implementó bien

- Tokens en tres capas, contrastes medidos y modo oscuro completo.
- El filete de 1 px como motivo propio, ya presente en nav, botones, marcos y tarjetas.
- El tríptico de la portada como único gesto audaz.
- Movimiento con una sola curva y respeto por `prefers-reduced-motion`.

## 3. Verificaciones técnicas

| Verificación | Comando o medición | Resultado |
| :----------- | :----------------- | :-------- |
| Destino de «Explorar catálogo completo» | Lectura de `index.html` | `href="contacto.html"`, no la galería |
| Botones sin acción | `grep -c '<button class' *.html` | 8: 4 en `index.html` («Conocer más» y 3 «Ver detalles») y 4 en `galeria.html` («Consultar pieza»), sin JavaScript asociado |
| Nombres de obras en el inicio | Lectura del `figcaption` | `opacity-0` con `group-hover:opacity-100`: en pantallas táctiles no se ven nunca; las 3 figuras tienen `cursor-pointer` sin ser enlaces |
| Rótulos de 9 y 10 px | `grep -c 'text-\[9px\]\|text-\[10px\]'` | 11 de 9 px y 33 de 10 px en las cinco páginas |
| Filtros de imagen | `grep -c 'mix-blend-luminosity'` | 15 imágenes con `mix-blend-luminosity`, `grayscale` y `sepia`; 3 con `shadow-sm` en `index.html` |
| Jerarquía de encabezados en el inicio | Lectura de `index.html` | «Raíces & Materia» es `h3` y abre su propia sección; los niveles de clases saltan de `h2` a `h4` |
| Captura a 1440 px | Composición del inicio | Los cuatro títulos de sección centrados, con el mismo tamaño (`text-5xl md:text-6xl`) y el mismo `py-32`; la portada no ofrece ninguna acción |

## 4. Conformidad con DESIGN.md y AGENTS.md

- `DESIGN.md` prohíbe sombras pesadas y define el texto mínimo de los rótulos en 11–12 px: hay `shadow-sm` y rótulos de 9 y 10 px.
- `AGENTS.md` exige jerarquía de encabezados sin saltos: no se cumple en el inicio.
- Documentos fuera de `.claude/hooks/documentos-permitidos.md`: ninguno.

## 5. Hallazgos

| ID | Severidad | Área | Hallazgo | Dónde | Acción recomendada |
| :- | :-------- | :--- | :------- | :---- | :----------------- |
| AUD-02-001 | Media | Navegación | «Explorar catálogo completo» lleva a la página de contacto | `index.html` | Enlazar a `galeria.html` |
| AUD-02-002 | Media | Interacción | 8 botones sin acción: «Conocer más», 3 «Ver detalles» y 4 «Consultar pieza» | `index.html`, `galeria.html` | Convertirlos en enlaces a su página de destino |
| AUD-02-003 | Media | Interacción | Los nombres y materiales de las obras del inicio solo aparecen al pasar el mouse (invisibles en táctil) y las figuras tienen cursor de enlace sin serlo | `index.html` | Leyendas siempre visibles y cada obra como enlace |
| AUD-02-004 | Media | Accesibilidad | Jerarquía de encabezados con saltos y secciones sin `h2` propio | `index.html`; citas como `h3` en `taller.html` | Un `h2` por sección, `h3` dentro de ella, citas como `blockquote` |
| AUD-02-005 | Baja | Legibilidad | 44 rótulos en mayúsculas de 9 y 10 px | Las cinco páginas | Mínimo 11 px |
| AUD-02-006 | Baja | Diseño | Rótulos sobre los títulos en todas las páginas y numeración «01./02./03.» en el taller | Las cinco páginas | Retirarlos; en clases, el nivel pasa debajo del título como dato |
| AUD-02-007 | Baja | Diseño | 15 imágenes con filtros que las apagan (`mix-blend-luminosity`, `grayscale`, `sepia`) y 3 con `shadow-sm` | Las cinco páginas | Un tratamiento único y sutil por CSS, sin sombras |
| AUD-02-008 | Baja | Diseño | Composición plana del inicio (títulos centrados del mismo tamaño, ritmo vertical uniforme, tarjetas iguales) y portada sin acción | `index.html` | Refinamiento de la Épica 04 |

## 6. Cierre de hallazgos anteriores

Ninguno.
