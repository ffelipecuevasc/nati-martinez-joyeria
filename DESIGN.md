# DESIGN.md · Sistema de diseño de Natalia Martínez · Joyería Sustentable

Fuente única de verdad del diseño del proyecto. Describe el diseño implementado en `tailwind.config.js` y `public/static/css/input/styles.css`. Si el código y este documento discrepan, no adivines: pregunta al desarrollador antes de decidir.

---

## 1. Concepto visual

**Minimalismo de alta gama, cálido y artesanal.** Mucho espacio, tipografía fina y pocos elementos, con la calidez del camel y el cobre de la orfebrería. Modo claro y modo oscuro.

Principios:

1. **Contención de alta gama.** Se permite **un solo gesto audaz por pantalla** (el tríptico del hero). Todo lo demás es disciplina: si un elemento no aporta, sobra.
2. **El filete como hilo conductor.** Líneas de 1 px en color de ornamento unen todo el sitio: costuras del hero, esquinas del marco del taller, subrayados de enlaces y separadores del menú. Es la firma visual de orfebre: se repite con criterio y no se inventan otros motivos decorativos.
3. **Calidez artesanal, luz en claro.** En modo claro el fondo de página es blanco puro, a pedido de la clienta; la calidez la aportan el acento camel, los ornamentos y los rellenos sutiles `secondary` a baja opacidad, no el fondo. En oscuro, grafito `#202020`. Sin negros puros en los fondos.
4. **Claro y oscuro son ciudadanos de primera clase.** Ningún componente está terminado si no se verificó en ambos modos.
5. **Movimiento sobrio y con propósito.** Una sola curva de easing, duraciones largas y suaves, y `prefers-reduced-motion` siempre respetado.
6. **Contenido primero y accesible.** Contraste medido, foco visible, semántica correcta y funcionamiento sin JavaScript (mejora progresiva).
7. **Referencia, no imitación.** La estética de la alta joyería es inspiración. No se replica la identidad de otra marca: las tipografías comerciales `Shelley Script`, `Werdet Script` y `Brilliant Cut Pro` no se usan, porque no se pueden servir en la web sin licencia y acercarían el logotipo a una marca ajena.

## 2. Color

Los tokens se organizan en tres capas:

```text
Capa 1 · PALETA CRUDA        tailwind.config.js  →  brand / surface / content / metallic   (hex)
            │  alimenta
Capa 2 · ROLES SEMÁNTICOS    styles.css :root / .dark  →  --color-background, -main, ...   (RGB, cambian con .dark)
            │  se exponen como colores Tailwind:  background · main · title · secondary · accent · ornament
Capa 3 · COMPONENTES         styles.css  →  .btn-outline, .class-card, .hero-*, .reveal, ...
```

- El HTML consume **roles semánticos** (`bg-background`, `text-main`, `text-accent`…). El tema cambia solo al alternar `.dark` en `<html>`: no se duplica con variantes `dark:`, salvo casos puntuales sin rol semántico.
- La paleta cruda (`brand-*`, `surface-*`, `content-*`, `metallic-*`) sirve para construir la capa 2 y para casos decorativos específicos. No se usa para texto ni fondos corrientes.
- **Prohibido** escribir hex o `rgb()` sueltos en el HTML o en el CSS de componentes. Excepciones: el velo del hero (`.hero-veil`, capa cálida fija sobre fotografía), `.hero-ink` (marfil sobre fotografía) y el favicon SVG, que no puede leer las variables del sitio.
- Ojo con los nombres: `bg-accent` (rol) **no** es `bg-brand-accent` (arena de la paleta cruda), y `text-secondary` (rol) no es `text-content-light-secondary`. Ante la duda, usa el rol semántico.

### 2.1 Superficies

| Token | Hex | Uso |
| :---- | :-- | :-- |
| `surface.light` | `#ffffff` | Fondo de página en claro (rol `background`) |
| `surface.light-secondary` | `#f9f8f6` | Superficie sutil en claro; sin uso: los rellenos `bg-secondary/5` y `/10` dan la profundidad mínima (≈ `#fafaf9`) |
| `surface.dark` | `#202020` | Fondo de página en oscuro (rol `background`) y medallón oscuro del favicon |
| `surface.dark-secondary` | `#181818` | Fondo profundo en oscuro y velos |
| `surface.dark-elevated` | `#2a2a2a` | Tarjetas elevadas en oscuro |

### 2.2 Acento, ornamento y texto

**Paleta cruda:**

| Token | Hex | Uso |
| :---- | :-- | :-- |
| `brand.deep` | `#7d6340` | Acento de texto e interacción en claro (rol `accent`) |
| `brand.base` | `#b69a74` | Camel de marca: acento en oscuro y ornamento en ambos modos |
| `brand.dark` | `#9e815d` | Sombra cálida; texto **solo grande** |
| `brand.accent` | `#c9b496` | Arena decorativa |
| `brand.light` | `#f5efe8` | Arena claro; solo el medallón del favicon en claro |
| `content.light.primary` / `secondary` / `muted` | `#202020` / `#6b665f` / `#9c958a` | Texto en claro |
| `content.dark.primary` / `secondary` / `muted` | `#f5f5f5` / `#d1cfc9` / `#807e7b` | Texto en oscuro |
| `metallic.silver` / `platinum` | `#e2e4e6` / `#cbd2d9` | Reflejos plata y platino; detalles puntuales |

**Roles semánticos** (valores en `styles.css`, `:root` y `.dark`):

| Rol (Tailwind) | Función | Claro | Oscuro |
| :------------- | :------ | :---- | :----- |
| `background` | Fondo de página | `surface.light` `#ffffff` | `surface.dark` `#202020` |
| `main` | Texto corrido | `content.light.primary` `#202020` | `content.dark.secondary` `#d1cfc9` |
| `title` | Títulos | `content.light.primary` `#202020` | `content.dark.primary` `#f5f5f5` |
| `secondary` | Filetes, bordes, rellenos sutiles (con alpha). **Nunca texto** | `content.light.muted` `#9c958a` | `content.dark.muted` `#807e7b` |
| `accent` | Texto y controles interactivos, rellenos con texto encima | `brand.deep` `#7d6340` | `brand.base` `#b69a74` |
| `ornament` | Solo decoración (filetes, esquinas, costuras, viñetas) | `brand.base` `#b69a74` | `brand.base` `#b69a74` |

**Regla del ornamento.** Usan `ornament`: `.frame-craft::before/::after`, `.class-card::before`, `.hero-pane::after` (costuras), `.hero-rule`, las viñetas y el `&` del hero (`text-ornament`), y las utilidades `bg-ornament` de las líneas cortas junto a los rótulos (clases, galería) y de las viñetas cuadradas de las tarjetas de clase. Usan `accent`: el texto, los enlaces, el subrayado del nav (`.nav-link::after`), los rellenos con texto encima (`.btn-outline::before`), `.link-email`, `::selection`, `:focus-visible`, la barra de progreso de la galería y el subrayado del correo de contacto.

**Filetes (hairlines).** La opacidad de los filetes se centraliza en variables por modo, calibradas para un contraste fijo contra el fondo. Un `border-secondary` a opacidad completa se marca demasiado: en el HTML se usan estas clases.

| Clase (`styles.css`) | Uso | Alpha claro / oscuro | Contraste objetivo |
| :------------------- | :-- | :------------------- | :----------------- |
| `.border-hairline` · `.bg-hairline` | Bordes y separadores principales (barra de navegación, separador del nav) | `0.6` / `0.48` (`--hairline-alpha`) | 1,83:1 |
| `.border-hairline-soft` · `.bg-hairline-soft` | Bordes suaves y divisiones del menú móvil | `0.22` / `0.16` (`--hairline-soft-alpha`) | ≈ 1,2:1 |
| `.border-hairline-faint` | Paneles de clases | `0.12` / `0.08` (`--hairline-faint-alpha`) | 1,12:1 |

- Las clases solo fijan el **color**; el ancho y el lado los da Tailwind (`border`, `border-t`, `w-px`…). `hover:border-accent` y `group-hover:border-accent` siguen ganando por especificidad.
- `.btn-outline` y `.mobile-menu` usan las mismas variables.
- **No** uses `border-secondary` directo en el HTML. Para ajustar la delicadeza de todo el sitio, cambia solo las variables `--hairline-*`.
- Los rellenos sutiles (`bg-secondary/5` en los paneles de clases, `bg-secondary/10` en fondos de imagen y velos) se mantienen: sobre blanco dan una profundidad mínima que evita un modo claro plano.

### 2.3 Contraste

Contrastes medidos según WCAG 2.x. Umbrales: **4,5:1** texto normal; **3:1** texto grande (≥ 24 px, o ≥ 18,66 px en negrita) y controles o íconos.

**Sobre fondo claro `#ffffff`:**

| Combinación | Ratio | Resultado |
| :---------- | :---- | :-------- |
| `content.light.primary` `#202020` (`main`, `title`) | 16,29:1 | AAA |
| `main` al 80 % (copyright) | 8,51:1 | AAA |
| `main` al 70 % (rótulos pequeños) | 6,02:1 | AA |
| `content.light.secondary` `#6b665f` | 5,69:1 | AA |
| `brand.deep` `#7d6340` (`accent`) | 5,63:1 | AA |
| `brand.dark` `#9e815d` | 3,65:1 | Solo texto grande o interfaz |
| `content.light.muted` `#9c958a` (`secondary`) | 2,97:1 | Falla: solo decorativo |
| `brand.base` `#b69a74` (`ornament`) | 2,67:1 | Falla: solo decorativo |
| `brand.accent` `#c9b496` | 2,01:1 | Falla: solo decorativo |

**Sobre fondo oscuro `#202020`:**

| Combinación | Ratio | Resultado |
| :---------- | :---- | :-------- |
| `content.dark.primary` `#f5f5f5` (`title`) | 14,94:1 | AAA |
| `content.dark.secondary` `#d1cfc9` (`main`) | 10,46:1 | AAA |
| `main` al 80 % | 7,18:1 | AAA |
| `main` al 70 % | 5,83:1 | AA |
| `brand.accent` `#c9b496` | 8,11:1 | AAA |
| `brand.base` `#b69a74` (`accent`, `ornament`) | 6,10:1 | AA |
| `brand.dark` `#9e815d` | 4,46:1 | Solo texto grande o interfaz |
| `content.dark.muted` `#807e7b` (`secondary`) | 4,03:1 | Texto grande o interfaz; no se usa como texto |

**Rellenos con texto encima** (`.btn-outline` en hover): texto `#ffffff` sobre `brand.deep` = 5,63:1 (claro); texto `#202020` sobre `brand.base` = 6,10:1 (oscuro). Ambos cumplen AA.

**Hero sobre fotografía con velo:** `ornament` `#b69a74` sobre el velo (≈ `#2a2420`) ≈ 5,7:1. Por eso en el hero se usa `ornament` y **no** `accent`: en claro `accent` es `#7d6340`, ilegible sobre el velo oscuro.

Regla práctica:

1. Texto pequeño (≤ 16 px), enlaces y etiquetas en mayúscula de 11–12 px: **solo** `main`, `title`, `accent` o `content.*.secondary`. Nunca `secondary`, `ornament` ni `brand-*`. Excepción: el `&` y las viñetas decorativas del hero, sobre fotografía.
2. Opacidad mínima para texto con `main`: 70 % (≥ 5,8:1 en ambos modos). Los rótulos pequeños secundarios (etiquetas de contacto, fichas y progreso de la galería) usan `text-main/70`.
3. Todo color de texto nuevo se mide antes de usarlo y se agrega a estas tablas.

## 3. Tipografía

| Rol | Token | Familia | Pesos | Uso |
| :-- | :---- | :------ | :---- | :-- |
| Título | `font-primary` | Playfair Display, **itálica** | 400, 500, 600 | H1, H2, H3 y logotipo |
| Rótulo | `font-secondary` | Cinzel | 400, 500, 600 | Nav, eyebrows, botones y etiquetas, en MAYÚSCULAS con tracking amplio |
| Cuerpo | `font-body` | Montserrat | 300, 400 | Texto corrido |

Fallbacks: `serif` para Playfair Display y Cinzel; `sans-serif` para Montserrat. La pila `sans` por defecto del documento es Montserrat, Inter, `-apple-system`, `sans-serif`, así que el texto sin clase `font-*` también sale en Montserrat.

Origen de las fuentes: Google Fonts, cargadas en el `<head>` de cada página junto con Material Symbols Outlined. **Toda fuente nueva se agrega a ese `<link>` en las cinco páginas.**

No hay otras familias: el logotipo va en Playfair Display itálica y los rótulos en Cinzel. Los tokens `font-script` y `font-nav` se retiraron en la iteración 01-05 (RDA-006); no se agregan fuentes sin una RDA.

### 3.1 Escala tipográfica

Medidas vigentes, mobile-first:

| Elemento | Tamaño / interlínea | Tracking | Peso y estilo | Familia |
| :------- | :------------------ | :------- | :------------ | :------ |
| Hero H1 (`.hero-name`) | `clamp(2rem, (100vw − 3rem) / 8.6, 6rem)` · `leading-[0.95]` | `tracking-tight` | Itálica | `font-primary` |
| Hero, línea 2 («Jewelry Studio», `<p lang="en">`) | `text-sm md:text-base` | `tracking-luxury-wide` | Mayúsculas | `font-secondary` |
| Hero, línea 3 («Silvestre & Sustentable») | `text-[11px] md:text-xs` | `tracking-luxury` | Mayúsculas, `opacity-80`, `&` en `text-ornament` | `font-secondary` |
| Correo grande (`.contact-email`) | `clamp(1.5rem, (100vw − 3rem) / 10.9, 5.5rem)` | — | Itálica | `font-primary` |
| Logotipo (nav) | `text-lg md:text-xl` | `tracking-[0.06em]` | Itálica, `whitespace-nowrap` | `font-primary` |
| Enlaces del nav | `text-[11px]` | `tracking-luxury-wide` | Mayúsculas | `font-secondary` |
| Botones | `text-[11px]` | `tracking-[0.2em]` | Mayúsculas | `font-secondary` |
| Texto corrido | — | — | `font-light` | `font-body` |

Tokens de tracking: `tracking-luxury` (0.15em), `tracking-luxury-wide` (0.25em) y `tracking-luxury-ultrawide` (0.35em).

Reglas:

1. El nombre del hero, «• Natalia Martínez •» (≈ 8,3 em de ancho), cabe siempre en **una** línea: 36 px a 360 px, 40 px a 390 px, 84 px a 768 px y 96 px desde ~880 px. Las viñetas van pegadas a la palabra, sin espacio, para que nunca queden huérfanas.
2. El correo grande (≈ 10,6 em) mide 29 px a 360 px, 66 px a 768 px y 88 px desde ~1000 px, con `overflow-wrap: anywhere` como red de seguridad.
3. Prefiere los tokens de tracking; usa valores arbitrarios (`tracking-[0.3em]`) solo cuando ningún token calce.
4. Render fino global en `styles.css`: `antialiased` y `optimizeLegibility`.

## 4. Espaciado, retícula y forma

| Token | Valor |
| :---- | :---- |
| Breakpoint decisivo | `md` (768 px): enlaces del nav ↔ hamburguesa; tríptico de 1 ↔ 3 columnas |
| Contenedor de la barra | `max-w-[1440px] mx-auto px-6 md:px-12` |
| Navbar | `fixed top-0 w-full z-50 bg-background/90 backdrop-blur-md border-b border-hairline` |
| Gap del taller en `index.html` | `md:gap-12 lg:gap-16 xl:gap-24` |
| Gap de las filas de `taller.html` | `md:gap-12 lg:gap-20` |

- Contenedor: hasta 1440 px, centrado, con 24 px de margen lateral en móvil y 48 px desde `md`.
- Retícula: 12 columnas (`md:grid-cols-12`). Los 11 huecos suman `11 × gap`, que debe caber holgado en el ancho útil: el gap se escalona por breakpoint. Un `md:gap-24` fijo desborda entre 768 y ~1100 px.
- Radios: ninguno. No se agregan bordes redondeados.
- Sombras: ninguna pesada; la elevación de las tarjetas es un desplazamiento de 4 px al hover, no una sombra. Tampoco degradados llamativos ni gradientes «de plantilla».

## 5. Componentes

Definidos en `public/static/css/input/styles.css`. Antes de crear un componente nuevo, revisa si uno existente cubre el caso. Los nuevos van en `styles.css` (nunca en un `<style>` del HTML), consumen solo roles semánticos y se documentan en esta tabla.

| Componente | Descripción y reglas |
| :--------- | :------------------- |
| Enlace de nav (`.nav-link`) | Subrayado animado con el color de acento. Los enlaces apuntan a archivos de página; página activa: `text-accent border-b border-accent` en escritorio y `text-accent` en móvil |
| Hero tríptico (`.hero`, `.hero-pane`, `.hero-veil`, `.hero-ink`, `.hero-rule`) | Tres fotografías (creación · reparación · clases) con duotono cálido, costuras de ornamento entre paneles (≥ `md`), velo cálido temado por modo y texto en marfil |
| Retardos del hero (`.hero-delay-1` 0.2 s · `.hero-delay-2` 0.8 s) | Se combinan con `animate-fade-in-up` y van después de las utilidades, para ganar a su shorthand. No se usa `style="animation-delay"` |
| Nombre del hero (`.hero-name`) | Tamaño fluido que mantiene el nombre en una línea desde 360 px (sección 3.1) |
| Viñeta del hero (`.hero-bullet`) | `•` decorativo a 0.32 em, centrado verticalmente junto al nombre; color `text-ornament`; siempre con `aria-hidden="true"` |
| Correo grande (`.contact-email`) | Tamaño fluido y `overflow-wrap: anywhere`; conserva el hover-reveal (`#main-email-link`) |
| Filetes (`.border-hairline`, `-soft`, `-faint`, `.bg-hairline`, `-soft`) | Color de filete con opacidad centralizada por modo (sección 2.2) |
| Marco del taller (`.frame-craft`) | Esquinas de `ornament` arriba a la izquierda y abajo a la derecha que se abren al hover del `.group` |
| Tarjeta de clase (`.class-card`) | Filete superior de `ornament` que crece y elevación de 4 px al hover |
| Enlace de correo (`.link-email`) | Subrayado grabado que se despliega |
| Revelado al scroll (`.reveal` + `--up`, `--left`, `--right` + `--delay-1`, `--delay-2` + `.is-visible`) | Lo activa `RevealOnScroll` (IntersectionObserver). Sin JavaScript, el contenido queda visible gracias al `<noscript>` |
| Hover-reveal (`.hover-reveal` + `.is-revealed`) | Imagen de fondo que emerge al posar el cursor o el foco (contacto) |
| Menú móvil (`.mobile-menu` + `.is-open`) | Panel desplegable bajo la barra; lo controla `MobileMenu`. Mantiene `aria-expanded`, `aria-controls`, cierre con `Escape` y `visibility: hidden` cuando está cerrado |
| Progreso de lectura (`#scroll-progress`, `#scroll-percentage`) | Solo en la galería; lo controla `ScrollProgress` |

### 5.1 Botones

| Variante | Fondo | Texto | Hover |
| :------- | :---- | :---- | :---- |
| Contorno (`.btn-outline`) | Transparente, borde de filete (`--hairline-alpha`) | `font-secondary text-[11px] tracking-[0.2em] uppercase` | Relleno de `accent` en barrido ascendente; texto `#ffffff` en claro y `#202020` en oscuro |
| Botón de ícono (apariencia y menú móvil) | Transparente | `text-main` | `hover:text-accent` |

Todos: `:focus-visible` con anillo de acento visible en todo elemento interactivo (ya existe en `styles.css`); nunca `outline: none` sin sustituto. El botón de ícono lleva el nombre accesible en el `aria-label` del `<button>`.

## 6. Iconografía

Material Symbols Outlined, por Google Fonts (eje de peso 100–700 y relleno 0–1), como ligaduras dentro de `<span class="material-symbols-outlined">`. El `<link>` pide solo los íconos en uso con el parámetro `icon_names`, en orden alfabético. **Todo ícono nuevo, incluido el que el JavaScript escribe en `textContent`, se agrega a `icon_names` en las cinco páginas y a la tabla de abajo**; si no, se ve como texto.

| Uso | Ícono |
| :-- | :---- |
| Flecha de enlace o botón | `east` y `arrow_forward` |
| Menú móvil | `menu` cerrado y `close` abierto (el JavaScript cambia el `textContent` del span) |
| Cambio de apariencia | `contrast` |
| Cita | `format_quote` |

Íconos decorativos con `aria-hidden="true"`: **todos** los spans de Material Symbols lo llevan, para que el lector de pantalla no lea la ligadura. Si el ícono es el único contenido de un control, el nombre accesible lo da el `aria-label` del `<button>`; si acompaña a texto visible, el texto basta. Como el JavaScript del menú solo cambia el `textContent`, el atributo se conserva.

## 7. Imágenes

1. **Origen:** no hay fotografías de la clienta en `public/static/img/`; ahí solo están `favicon.svg` y `og-imagen.jpg` (imagen Open Graph de 1200 × 630, recorte de maqueta del colgante «Tierra Nómada»). El resto de las imágenes son de maqueta y remotas. Las fotos reales van en `public/static/img/` (se enlazan como `./static/img/...`), con nombres descriptivos (`hero-creacion.jpg`, `hero-reparacion.jpg`, `hero-clases.jpg`) y rutas relativas. Las imágenes remotas pueden romperse: se comprueban con una petición HTTP antes de publicar.
2. **Formato y tratamiento:** tríptico con fotos verticales de ~1200 × 1600 px, en tono cálido. El tratamiento de color se unifica por CSS (`.hero-pane img`); no se edita cada foto por separado. `loading="eager"` solo en la imagen sobre el pliegue y `loading="lazy"` en el resto. Formatos de archivo y optimización de las fotos reales: PENDIENTE_DESARROLLADOR.
3. Todas con texto alternativo descriptivo en español (o `alt=""` si son decorativas) y dimensiones explícitas.
4. **Licencias:** no se usan imágenes con derechos de terceros sin licencia confirmada. **Todas las imágenes actuales son marcadores de posición ficticios, no de la clienta; se reemplazan en la Épica 03.** Inventario (iteración 01-04):

| Uso | URL base | Licencia |
| :-- | :------- | :------- |
| Portada panel 1 (index), taller fila 3, clases nivel 01, fondo de contacto | `images.unsplash.com/photo-1617038220319` | Unsplash License, autor sin registrar, provisional |
| Portada panel 2 (index) | `images.unsplash.com/photo-1600003263720` | Unsplash License, autor sin registrar, provisional |
| Obra «Génesis» (index, galería) | `images.unsplash.com/photo-1611591437281` | Unsplash License, autor sin registrar, provisional |
| Colgante «Tierra Nómada» (index, galería, `public/static/img/og-imagen.jpg`) | `images.unsplash.com/photo-1746458258667-63bf641e4db3` | Unsplash License, Lena Laurentez |
| Obra «Luz de Viento» (index, galería) | `images.unsplash.com/photo-1535632066927` | Unsplash License, autor sin registrar, provisional |
| Brazalete «Erosión» (galería) | `images.unsplash.com/photo-1708221235482-a6e2a807198f` | Unsplash License, Oscar Ramirez |
| Orfebre en su banco (clases nivel 02, taller fila 2) | `images.unsplash.com/photo-1772442125267-7640b4b5f2fe` | Unsplash License, GN Group |
| Mesa de trabajo con herramientas (clases nivel 03, taller fila 1) | `images.unsplash.com/photo-1659032882718-3e54e7da86ab` | Unsplash License, Ruan Richard Rodrigues |
| Portada panel 3 y marco «Raíces & Materia» (index) | `lh3.googleusercontent.com/aida-public/…` (2) | Desconocida y URL no permanente; riesgo aceptado por el desarrollador hasta la Épica 03 |

5. **Favicon:** `./static/img/favicon.svg`, medallón con monograma «N» que se adapta a claro y oscuro. Medallón `brand.light` `#f5efe8` en claro (no blanco, para conservar la silueta en pestañas claras) y `surface.dark` `#202020` en oscuro; anillo y chispa en `brand.base` `#b69a74`; monograma `#202020` en claro y `#f5f5f5` en oscuro. Legible a 16 px.

6. **Ranuras de imagen** (para pedir fotos a la clienta; relaciones de las clases actuales y de la Épica 04):

| Ranura | Página | Fotos | Relación | Ancho máx. a 1440 px |
| :----- | :----- | :---- | :------- | :------------------- |
| Portada (tríptico) | index | 3 | Vertical, ~3:4 (llena 1/3 de la portada) | ≈ 477 px |
| Obras de autor | index | 3 | 3:4 (04-04: «Génesis» 4:5, las otras 3:4) | ≈ 368 px |
| Marco «Raíces & Materia» | index | 1 | 4:5 | ≈ 437 px |
| Obras de la galería | galeria | 4 | 4:5 móvil, 3:4 desde `md` | ≈ 705 px |
| Filas del taller | taller | 3 | 4:5 | 552 px |
| Niveles de clases | clases | 3 | 1:1, 3:4 desde `xl` | ≈ 420 px |
| Fondo de contacto | contacto | 1 | La de la ventana (`fixed inset-0`) | Ancho de la ventana |
| Imagen Open Graph | `<head>` | 1 | 1200 × 630 (1,91:1) | — |

Al reemplazar una foto, se miden de nuevo su `width` y su `height` sobre lo que entrega la URL o el archivo.

## 8. Movimiento

- Permitido: una sola curva de easing, `--expo-out: cubic-bezier(0.16, 1, 0.3, 1)`; el subrayado del nav usa `cubic-bezier(0.86, 0, 0.07, 1)`. Duraciones: reveal 1 s · botón 0.5–0.55 s · nav y enlaces 0.3–0.4 s · paneles del hero 1.7 s · View Transition del cambio de tema 0.7 s · menú móvil 0.4–0.5 s. Animación `fade-in-up`: 1.5 s, `ease-out`, desde `opacity: 0` y `translateY(30px)`.
- No se usa: animar desde JavaScript con estilos en línea, salvo valores calculados (el ancho de la barra de progreso). El CSS define qué se ve (estado inicial, final y transición); el JavaScript solo alterna **una clase de estado** (`is-visible`, `is-open`, `is-revealed`).
- Con `prefers-reduced-motion: reduce`, se desactivan las animaciones y las transiciones (ya implementado); todo componente nuevo debe respetarlo.

## 9. Implementación de los tokens

- **Capa 1** vive en `tailwind.config.js` (`theme.extend.colors`: `brand`, `surface`, `content`, `metallic`), junto con `fontFamily` (`primary`, `secondary`, `body`, `sans`), `letterSpacing` (`luxury`, `luxury-wide`, `luxury-ultrawide`) y la animación `fade-in-up`. Configuración en ESM (`export default`), `darkMode: "class"` y `content: ["./public/*.html", "./public/static/**/*.js"]`.
- **Capa 2** vive en `public/static/css/input/styles.css`, en `:root` (claro) y `.dark` (oscuro), como **tripletes RGB sin comas** (`255 255 255`), para que Tailwind pueda aplicar opacidad (`bg-background/90`, `border-secondary/30`). En `tailwind.config.js` cada rol se declara como `rgb(var(--color-<rol>) / <alpha-value>)`.

```css
:root {
    --color-background: 255 255 255; /* surface.light #ffffff */
    --color-main: 32 32 32;          /* content.light.primary #202020 */
    --color-title: 32 32 32;         /* content.light.primary #202020 */
    --color-secondary: 156 149 138;  /* content.light.muted #9c958a · solo decorativo */
    --color-accent: 125 99 64;       /* brand.deep #7d6340 · 5,63:1 sobre blanco */
    --color-ornament: 182 154 116;   /* brand.base #b69a74 · solo decorativo */
    --hairline-alpha: 0.6;
    --hairline-soft-alpha: 0.22;
    --hairline-faint-alpha: 0.12;
    --expo-out: cubic-bezier(0.16, 1, 0.3, 1);
}
.dark {
    --color-background: 32 32 32;    /* surface.dark #202020 */
    --color-main: 209 207 201;       /* content.dark.secondary #d1cfc9 */
    --color-title: 245 245 245;      /* content.dark.primary #f5f5f5 */
    --color-secondary: 128 126 123;  /* content.dark.muted #807e7b */
    --color-accent: 182 154 116;     /* brand.base #b69a74 · 6,10:1 */
    --color-ornament: 182 154 116;   /* brand.base #b69a74 */
    --hairline-alpha: 0.48;
    --hairline-soft-alpha: 0.16;
    --hairline-faint-alpha: 0.08;
}
```

- **Modo oscuro:** la clase `dark` vive en `<html>`; la conmuta `ThemeManager`, se guarda en `localStorage["theme"]` y se aplica **antes del primer render** con el snippet anti-parpadeo del `<head>` (no cambies la clave `"theme"`). El cambio de tema usa la View Transitions API cuando el navegador la soporta.
- **Capa 3** vive en `styles.css` (sección 5).

## 10. Voz y textos

- Español de Chile, trato de tú, frases cortas. Primero la acción, después la explicación.
- Los textos de la clienta (descripciones de piezas, clases y filosofía) no se cambian sin su autorización.
- Las palabras en inglés llevan su `lang="en"` (por ejemplo, «Jewelry Studio» en el hero).
- Nombre de la marca en los `<title>` y el pie de página: PENDIENTE_CLIENTE («Orfebrería Sustentable» o «Joyería Sustentable»; el sitio usa los dos).