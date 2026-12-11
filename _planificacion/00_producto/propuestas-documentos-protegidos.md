# Propuestas de cambio a documentos protegidos

Cambios que los agentes proponen para `AGENTS.md`, `DESIGN.md`, `README.md`, `_planificacion/README.md`, `_planificacion/plantillas/`, `_planificacion/00_producto/reglas-de-negocio.md` o `.claude/`. **Ningún agente los aplica:** los revisa y aplica el desarrollador. Es la única fuente vigente de propuestas: no se repiten en las bitácoras, que solo enlazan aquí.

## Cómo aplicarlas

1. Revisa la tabla de estado y abre cada propuesta `Pendiente`.
2. Comprueba que el «Texto actual» siga igual en el documento. Si cambió, la propuesta ya no vale: pídele al agente que la rehaga.
3. Aplica el «Texto propuesto» o descártala, y cambia su estado en la tabla con la fecha.

## Estado de las propuestas

| ID | Documento y sección | Origen | Fecha | Estado |
| :- | :------------------ | :----- | :---- | :----- |
| P-001 | `.claude/README.md` · secciones 2, 3 y 5 | Iteración 01-01 | 2026-12-10 | Aplicada 2026-12-10 (aplicada por el desarrollador) |
| P-002 | `AGENTS.md` · secciones 1, 6 y 7 | Iteración 01-01 | 2026-12-10 | Aplicada 2026-12-10 |
| P-003 | `AGENTS.md` · sección 1 (Dominio) | Iteración 01-02 | 2026-12-10 | Aplicada 2026-12-10 (aplicada por el desarrollador) |
| P-004 | `DESIGN.md` · sección 6 «Iconografía» | Planificación de la 01-06 | 2026-12-10 | Pendiente |
| P-005 | `DESIGN.md` · sección 7 «Imágenes» | Iteración 01-03 | 2026-12-10 | Pendiente |
| P-006 | `DESIGN.md` · sección 7 «Imágenes» (licencias e inventario de ranuras) | Iteración 01-04 | 2026-12-10 | Pendiente |
| P-007 | `DESIGN.md` · secciones 3 y 9 (tokens de fuente retirados) | Iteración 01-05 | 2026-12-10 | Pendiente |
| P-008 | `AGENTS.md` · secciones 5, 6, 7 y 9; `README.md` · secciones 4 y 6; `DESIGN.md` · secciones 5, 7 y 9 (sobre el archivo restaurado por P-009); `.claude/settings.json` y `.claude/README.md` (rutas de `public/`) | Iteración 02-02 | 2026-12-11 | Pendiente |
| P-009 | `DESIGN.md` · archivo completo (contiene el texto de este archivo de propuestas) | Iteración 02-02 | 2026-12-11 | Pendiente |

## P-001 · Tabla de permisos al día con `settings.json`

- **Documento:** `.claude/README.md`
- **Sección:** 2 «Cómo se resuelven las reglas», 3 «`allow` · Sin consulta» (fila «Comandos del proyecto») y 5 «`deny` · Prohibido» (filas «Comandos del proyecto», «Git», «Sistema y servicios» y «Sistema y servicios (HTML y Tailwind)»).
- **Por qué:** en la iteración 01-01 el desarrollador cambió `.claude/settings.json`: el servidor local quedó en `allow` solo con `--bind 127.0.0.1`, el `deny` sumó reglas de PowerShell y las herramientas `browser_run_code_unsafe` y `browser_drop`, y se agregó `"disableBypassPermissionsMode": "disable"`. El README todavía describe `python -m http.server *` y no menciona nada de lo demás. Si no se aplica, quien lea el README cree que cualquier forma del servidor está permitida, que esas reglas de PowerShell no existen y que el modo que aprueba todo sigue disponible.
- **Estado:** Aplicada 2026-12-10, aplicada por el desarrollador.

**Texto actual** (sección 2, cuarta viñeta, copiado literalmente):

```text
- Los hooks se ejecutan **antes** de los permisos y su bloqueo vale incluso en los modos que aprueban todo.
```

**Texto propuesto:**

```text
- Los hooks se ejecutan **antes** de los permisos y su bloqueo vale incluso en los modos que aprueban todo.
- `"disableBypassPermissionsMode": "disable"` impide activar el modo que aprueba todo (`bypassPermissions`, `--dangerously-skip-permissions`): así las listas `ask` y `deny` siempre se aplican.
```

**Texto actual** (sección 3, fila «Comandos del proyecto», celda «Reglas», copiado literalmente):

```text
`Bash(pnpm install)`, `Bash(pnpm dev)`, `Bash(pnpm run dev)`, `Bash(pnpm build)`, `Bash(pnpm run build)`, `Bash(pnpm list *)`, `Bash(pnpm outdated)`, `Bash(pnpm view *)`, `Bash(pnpm --version)`, `Bash(node --version)`, `Bash(python -m http.server *)`, `Bash(py -m http.server *)`, `PowerShell(pnpm install)`, `PowerShell(pnpm run dev)`, `PowerShell(pnpm run build)`, `PowerShell(python -m http.server *)`, `PowerShell(py -m http.server *)`
```

**Texto propuesto** (celda «Reglas», y una frase al final de la celda «Por qué»):

```text
`Bash(pnpm install)`, `Bash(pnpm dev)`, `Bash(pnpm run dev)`, `Bash(pnpm build)`, `Bash(pnpm run build)`, `Bash(pnpm list *)`, `Bash(pnpm outdated)`, `Bash(pnpm view *)`, `Bash(pnpm --version)`, `Bash(node --version)`, `Bash(python -m http.server 8000 --bind 127.0.0.1)`, `Bash(py -m http.server 8000 --bind 127.0.0.1)`, `PowerShell(pnpm install)`, `PowerShell(pnpm run dev)`, `PowerShell(pnpm run build)`, `PowerShell(python -m http.server 8000 --bind 127.0.0.1)`, `PowerShell(py -m http.server 8000 --bind 127.0.0.1)`

«Por qué», agregar al final: El servidor se permite solo con ese comando exacto: sin `--bind 127.0.0.1` escucha en toda la red local y expone la carpeta del repositorio, incluido `.git`.
```

**Texto actual** (sección 5, fila «Comandos del proyecto», final de la celda «Reglas», copiado literalmente):

```text
`PowerShell(npm install *)`, `PowerShell(npm i *)`, `PowerShell(yarn *)`, `PowerShell(wrangler *)`, `PowerShell(pnpm dlx wrangler *)`, `PowerShell(pnpm exec wrangler *)`, `PowerShell(npx wrangler *)`
```

**Texto propuesto:**

```text
`PowerShell(npm install *)`, `PowerShell(npm i *)`, `PowerShell(yarn *)`, `PowerShell(wrangler *)`, `PowerShell(pnpm dlx wrangler *)`, `PowerShell(pnpm exec wrangler *)`, `PowerShell(npx wrangler *)`, `PowerShell(npm publish *)`, `PowerShell(pnpm publish *)`, `PowerShell(pnpm dlx vercel *)`, `PowerShell(npx vercel *)`, `PowerShell(pnpm dlx netlify-cli *)`, `PowerShell(npx netlify-cli *)`
```

**Texto actual** (sección 5, fila «Git», final de la celda «Reglas», copiado literalmente):

```text
`PowerShell(git commit *)`, `PowerShell(git push *)`, `PowerShell(git merge *)`, `PowerShell(git pull *)`, `PowerShell(git rebase *)`, `PowerShell(git cherry-pick *)`, `PowerShell(git revert *)`, `PowerShell(git reset *)`, `PowerShell(git tag *)`, `PowerShell(git clean *)`, `PowerShell(git apply *)`, `PowerShell(git filter-branch *)`, `PowerShell(git filter-repo *)`
```

**Texto propuesto:**

```text
`PowerShell(git commit)`, `PowerShell(git commit *)`, `PowerShell(git push)`, `PowerShell(git push *)`, `PowerShell(git merge)`, `PowerShell(git merge *)`, `PowerShell(git pull)`, `PowerShell(git pull *)`, `PowerShell(git rebase *)`, `PowerShell(git cherry-pick *)`, `PowerShell(git revert *)`, `PowerShell(git reset *)`, `PowerShell(git tag *)`, `PowerShell(git clean *)`, `PowerShell(git apply *)`, `PowerShell(git filter-branch *)`, `PowerShell(git filter-repo *)`, `PowerShell(git config *)`, `PowerShell(git remote *)`, `PowerShell(git -C *)`, `PowerShell(git update-index *)`, `PowerShell(git branch -d *)`, `PowerShell(git branch -D *)`, `PowerShell(git branch --delete *)`, `PowerShell(gh pr merge *)`, `PowerShell(gh repo *)`, `PowerShell(gh release *)`
```

**Texto actual** (sección 5, fila «Sistema y servicios», celda «Reglas», copiado literalmente):

```text
`Bash(sudo *)`, `Bash(rm -rf *)`, `Bash(wrangler *)`, `Bash(vercel *)`, `Bash(netlify *)`, `Bash(railway *)`, `Bash(flyctl *)`, `Bash(heroku *)`, `Bash(gcloud *)`, `Bash(aws *)`, `Bash(az *)`, `Bash(docker push *)`, `Bash(kubectl *)`
```

**Texto propuesto:**

```text
`Bash(sudo *)`, `Bash(rm -rf *)`, `Bash(wrangler *)`, `Bash(vercel *)`, `Bash(netlify *)`, `Bash(railway *)`, `Bash(flyctl *)`, `Bash(heroku *)`, `Bash(gcloud *)`, `Bash(aws *)`, `Bash(az *)`, `Bash(docker push *)`, `Bash(kubectl *)`, `PowerShell(vercel *)`, `PowerShell(netlify *)`, `PowerShell(railway *)`, `PowerShell(flyctl *)`, `PowerShell(heroku *)`, `PowerShell(gcloud *)`, `PowerShell(aws *)`, `PowerShell(az *)`, `PowerShell(docker push *)`, `PowerShell(kubectl *)`
```

**Texto actual** (sección 5, fila «Sistema y servicios (HTML y Tailwind)», copiado literalmente):

```text
| Sistema y servicios (HTML y Tailwind) | `mcp__playwright__browser_evaluate`, `mcp__playwright__browser_run_code`, `mcp__playwright__browser_file_upload`, `mcp__playwright__browser_install` | Playwright MCP (RDA-008): ejecutar JavaScript o código de Playwright en la página, subir archivos locales a un sitio e instalar navegadores. Son las vías por las que una página con instrucciones maliciosas podría ejecutar código o sacar archivos del equipo. El filtro `--allowed-origins` de `.mcp.json` no es una frontera de seguridad: la protección son estas reglas. |
```

**Texto propuesto:**

```text
| Sistema y servicios (HTML y Tailwind) | `mcp__playwright__browser_evaluate`, `mcp__playwright__browser_run_code`, `mcp__playwright__browser_file_upload`, `mcp__playwright__browser_install`, `mcp__playwright__browser_run_code_unsafe`, `mcp__playwright__browser_drop` | Playwright MCP (RDA-008): ejecutar JavaScript o código de Playwright en la página, subir o soltar archivos locales en un sitio e instalar navegadores. Son las vías por las que una página con instrucciones maliciosas podría ejecutar código o sacar archivos del equipo. En la 0.0.86 solo existen `browser_run_code_unsafe` y `browser_drop`; las otras cuatro se conservan por si vuelven en otra versión. Al cambiar la versión en `.mcp.json`, repite el inventario de herramientas. El filtro `--allowed-origins` de `.mcp.json` no es una frontera de seguridad: la protección son estas reglas. |
```

## P-002 · Dominio, servidor local y Playwright MCP en `AGENTS.md`

- **Documento:** `AGENTS.md`
- **Sección:** 1 «Contexto en 30 segundos» (Dominio), 6 «Comandos» y 7 «Límites de actuación» (Playwright MCP).
- **Por qué:** después de la iteración 01-01, `AGENTS.md` decía que el dominio estaba pendiente, servía el sitio sin `--bind 127.0.0.1` (que los permisos ya no aceptan) y nombraba herramientas de Playwright que no existen en la 0.0.86. **Aplicada por el desarrollador el 2026-12-10**; se deja registrada aquí como constancia.

**Texto actual** (antes del cambio, copiado literalmente):

```text
- **Dominio:** PENDIENTE_DESARROLLADOR (dominio de producción publicado en Cloudflare).

python -m http.server 8000    # sirve el sitio en http://localhost:8000 (en Windows también: py -m http.server 8000)

- En el navegador de Playwright MCP: ejecutar código en la página o subir archivos (`browser_evaluate`, `browser_run_code`, `browser_file_upload`), instalar navegadores (`browser_install`), escribir credenciales o datos personales, y navegar a sitios que no sean el servidor local (`http://localhost`) o el sitio de producción del proyecto.

… en Playwright MCP, abrir el sitio servido en local, tomar capturas y snapshots, cambiar el tamaño de la ventana y leer la consola y las peticiones de red.
```

**Texto propuesto** (el que quedó en el documento):

```text
- **Dominio:** publicado en Cloudflare Pages en `https://natalia-martinez.pages.dev`, `https://nataliamartinez.cl` y `https://www.nataliamartinez.cl`. Cuál es el canónico (el que usan `canonical` y Open Graph) es PENDIENTE_DESARROLLADOR.

python -m http.server 8000 --bind 127.0.0.1    # sirve el sitio solo en tu equipo, en http://localhost:8000 (en Windows también: py -m http.server 8000 --bind 127.0.0.1)

- **Servidor local siempre con `--bind 127.0.0.1`:** sin esa opción escucha en toda la red local y expone la carpeta del repositorio, incluido `.git`. Los permisos de Claude Code solo aceptan ese comando exacto.
- **Playwright MCP** se lanza desde `.mcp.json` con `cmd /c pnpm dlx`. `npx` no sirve en este proyecto: el `devEngines` de `package.json` lo rechaza (`EBADDEVENGINES`).

- En el navegador de Playwright MCP: ejecutar código en la página (`browser_run_code_unsafe`, y `browser_evaluate` o `browser_run_code` si una versión futura los trae), subir o soltar archivos locales (`browser_drop`, `browser_file_upload`), instalar navegadores (`browser_install`), usar el parámetro `filename` de cualquier herramienta (podría sobrescribir archivos del repositorio), escribir credenciales o datos personales, y navegar a sitios que no sean el servidor local (`http://localhost`) o el sitio de producción del proyecto. Los nombres de las herramientas cambian entre versiones de `@playwright/mcp`: al cambiar la versión en `.mcp.json`, repite el inventario y revisa las reglas `deny` de `.claude/settings.json`.

… en Playwright MCP, abrir el sitio servido en local, tomar capturas y snapshots (sin `filename`), cambiar el tamaño de la ventana y leer la consola y las peticiones de red.
```

## P-003 · Dominio canónico decidido en `AGENTS.md`

- **Documento:** `AGENTS.md`
- **Sección:** 1 «Contexto en 30 segundos», viñeta «Dominio».
- **Por qué:** el 2026-12-10, al iniciar la iteración 01-02, el desarrollador definió el canónico: `https://nataliamartinez.cl`. La medición mostró que `www` y `http` redirigen a él con `301`, que `natalia-martinez.pages.dev` no redirige (se tratará en la Épica 02) y que Cloudflare Pages sirve URL limpias (`/galeria`). El desarrollador decidió que los enlaces internos siguen con `.html` y que `canonical` y `og:url` usan la URL limpia. Si no se aplica, `AGENTS.md` sigue diciendo que el canónico está pendiente y un agente podría detener la 01-03 o elegir otro dominio.
- **Estado:** Aplicada 2026-12-10, aplicada por el desarrollador.

**Texto actual** (copiado literalmente):

```text
- **Dominio:** publicado en Cloudflare Pages en `https://natalia-martinez.pages.dev`, `https://nataliamartinez.cl` y `https://www.nataliamartinez.cl`. Cuál es el canónico (el que usan `canonical` y Open Graph) es PENDIENTE_DESARROLLADOR.
```

**Texto propuesto:**

```text
- **Dominio:** publicado en Cloudflare Pages. El canónico es `https://nataliamartinez.cl` (el que usan `canonical` y Open Graph, con la URL limpia que sirve Cloudflare, por ejemplo `https://nataliamartinez.cl/galeria`); `https://www.nataliamartinez.cl` redirige a él con `301`. `https://natalia-martinez.pages.dev` sirve el mismo sitio sin redirigir: se resuelve en la Épica 02.
```

## P-004 · Todo ícono nuevo se agrega a `icon_names`

- **Documento:** `DESIGN.md`
- **Sección:** 6 «Iconografía», primer párrafo.
- **Por qué:** la iteración 01-06 pedirá a Google Fonts solo los íconos en uso con el parámetro `icon_names`, porque la fuente completa pesa 1 146 960 B (línea base 01-02). Con ese parámetro, un ícono que no está en la lista no tiene glifo y se ve como texto (por ejemplo, la palabra «east»). Si no se aplica, una iteración de la Épica 04 que sume un ícono lo romperá sin que `DESIGN.md` lo advierta. Conviene aplicarla cuando la 01-06 esté `Terminada`, porque antes el `<link>` no tiene `icon_names`.
- **Estado:** Pendiente.

**Texto actual** (copiado literalmente):

```text
Material Symbols Outlined, por Google Fonts (eje de peso 100–700 y relleno 0–1), como ligaduras dentro de `<span class="material-symbols-outlined">`.
```

**Texto propuesto:**

```text
Material Symbols Outlined, por Google Fonts (eje de peso 100–700 y relleno 0–1), como ligaduras dentro de `<span class="material-symbols-outlined">`. El `<link>` pide solo los íconos en uso con el parámetro `icon_names`, en orden alfabético. **Todo ícono nuevo, incluido el que el JavaScript escribe en `textContent`, se agrega a `icon_names` en las cinco páginas y a la tabla de abajo**; si no, se ve como texto.
```

## P-005 · Imagen Open Graph local en `DESIGN.md`

- **Documento:** `DESIGN.md`
- **Sección:** 7 «Imágenes», punto 1 («Origen») y tabla de licencias del punto 4.
- **Por qué:** la iteración 01-03 agregó `static/img/og-imagen.jpg` (1200 × 630, recorte del colgante «Tierra Nómada» de Unsplash). Con eso, el punto 1 deja de ser cierto («solo `favicon.svg`») y la tabla de licencias no dice que esa foto también se usa como `og:image`. Si no se aplica, una auditoría de licencias o un agente podría tomar la imagen como de origen desconocido o borrarla.
- **Estado:** Pendiente.

**Texto actual** (copiado literalmente):

```text
1. **Origen:** no hay fotografías de la clienta en `static/img/` (solo `favicon.svg`); las imágenes son de maqueta y remotas.
```

```text
| Colgante «Tierra Nómada» (index, galería) | `images.unsplash.com/photo-1746458258667-63bf641e4db3` | Lena Laurentez |
```

**Texto propuesto:**

```text
1. **Origen:** no hay fotografías de la clienta en `static/img/`; ahí solo están `favicon.svg` y `og-imagen.jpg` (imagen Open Graph de 1200 × 630, recorte de maqueta del colgante «Tierra Nómada»). El resto de las imágenes son de maqueta y remotas.
```

```text
| Colgante «Tierra Nómada» (index, galería y `static/img/og-imagen.jpg` para `og:image`) | `images.unsplash.com/photo-1746458258667-63bf641e4db3` | Lena Laurentez |
```

## P-006 · Licencias completas e inventario de ranuras en `DESIGN.md`

- **Documento:** `DESIGN.md`
- **Sección:** 7 «Imágenes», punto 4 (tabla de licencias) y un punto nuevo 6.
- **Por qué:** la iteración 01-04 inventarió las 11 fotos en uso y las 8 ranuras de imagen del sitio ([bitácora 01-04](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-04.md)). Hoy la tabla de §7 cubre 4 de las 11 fotos y no dice que **todas** son marcadores de posición. Si no se aplica, el próximo agente no sabrá qué imágenes son provisionales ni en qué formato pedirle las fotos a la clienta (Épica 03). Si se aplica P-005 antes, combina las dos.
- **Estado:** Pendiente.

**Texto actual** (copiado literalmente):

```text
4. **Licencias:** no se usan imágenes con derechos de terceros sin licencia confirmada. Imágenes de maqueta documentadas, todas de Unsplash con Unsplash License (uso comercial gratuito, sin atribución obligatoria):
```

**Texto propuesto** (reemplaza el párrafo y la tabla del punto 4, y agrega el punto 6):

```text
4. **Licencias:** no se usan imágenes con derechos de terceros sin licencia confirmada. **Todas las imágenes actuales son marcadores de posición ficticios, no de la clienta; se reemplazan en la Épica 03.** Inventario (iteración 01-04):

| Uso | URL base | Licencia |
| :-- | :------- | :------- |
| Portada panel 1 (index), taller fila 3, clases nivel 01, fondo de contacto | `images.unsplash.com/photo-1617038220319` | Unsplash License, autor sin registrar, provisional |
| Portada panel 2 (index) | `images.unsplash.com/photo-1600003263720` | Unsplash License, autor sin registrar, provisional |
| Obra «Génesis» (index, galería) | `images.unsplash.com/photo-1611591437281` | Unsplash License, autor sin registrar, provisional |
| Colgante «Tierra Nómada» (index, galería, `static/img/og-imagen.jpg`) | `images.unsplash.com/photo-1746458258667-63bf641e4db3` | Unsplash License, Lena Laurentez |
| Obra «Luz de Viento» (index, galería) | `images.unsplash.com/photo-1535632066927` | Unsplash License, autor sin registrar, provisional |
| Brazalete «Erosión» (galería) | `images.unsplash.com/photo-1708221235482-a6e2a807198f` | Unsplash License, Oscar Ramirez |
| Orfebre en su banco (clases nivel 02, taller fila 2) | `images.unsplash.com/photo-1772442125267-7640b4b5f2fe` | Unsplash License, GN Group |
| Mesa de trabajo con herramientas (clases nivel 03, taller fila 1) | `images.unsplash.com/photo-1659032882718-3e54e7da86ab` | Unsplash License, Ruan Richard Rodrigues |
| Portada panel 3 y marco «Raíces & Materia» (index) | `lh3.googleusercontent.com/aida-public/…` (2) | Desconocida y URL no permanente; riesgo aceptado por el desarrollador hasta la Épica 03 |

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
```

## P-007 · `DESIGN.md` sin los tokens de fuente retirados

- **Documento:** `DESIGN.md`
- **Secciones:** 3 «Tipografía» (párrafo de `font-script` y `font-nav`) y 9 «Implementación de los tokens» (lista de `fontFamily`).
- **Por qué:** la iteración 01-05 retiró `fontFamily.script` y `fontFamily.nav` de `tailwind.config.js` ([bitácora 01-05](../10_epicas/epica-01-estabilizacion-y-medicion/bitacoras/bitacora-01-05.md)). Si no se aplica, `DESIGN.md` describe tokens que ya no existen, y un agente podría usar `font-script` sin que genere CSS.
- **Estado:** Pendiente.

**Texto actual** (copiado literalmente):

```text
`font-script` (Pinyon Script, Great Vibes) y `font-nav` (Montserrat, Jost, Tenor Sans) existen en la configuración pero **no se usan**: el logotipo va en Playfair Display itálica y los rótulos en Cinzel. No se cargan fuentes para ellos.
```

```text
junto con `fontFamily` (`primary`, `secondary`, `body`, `script`, `nav`, `sans`),
```

**Texto propuesto:**

```text
No hay otras familias: el logotipo va en Playfair Display itálica y los rótulos en Cinzel. Los tokens `font-script` y `font-nav` se retiraron en la iteración 01-05 (RDA-006); no se agregan fuentes sin una RDA.
```

```text
junto con `fontFamily` (`primary`, `secondary`, `body`, `sans`),
```

## P-008 · Rutas de `public/` en los documentos protegidos

- **Documentos:** `AGENTS.md` (secciones 5, 6, 7 y 9), `README.md` (secciones 4 y 6), `DESIGN.md` (secciones 5, 7 y 9), `.claude/settings.json` y `.claude/README.md` (secciones 3 y 5).
- **Por qué:** la iteración 02-02 mueve las cinco páginas y `static/` a `public/` y el build escribe ahí ([RDA-010](decisiones.md), [bitácora 02-02](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-02.md)). Mientras no se aplique: (1) las reglas `Edit(/*.html)` y `Edit(/static/...)` de `.claude/settings.json` ya no calzan con nada, y editar las páginas pide confirmación cada vez; (2) la regla `deny` `Edit(/static/css/output/**)` ya no protege `public/static/css/output/tailwind.css`, así que ese archivo generado queda sin la barrera de permisos (la regla de `AGENTS.md` §7 sigue vigente, pero ya sin respaldo del permiso); (3) `AGENTS.md`, `README.md` y `DESIGN.md` mandan a rutas que no existen.
- **Orden recomendado:** aplicar P-009 antes que la parte de `DESIGN.md`, y todo P-008 después de verificar el despliegue en producción (`bitacora-02-02-produccion.md`).
- **Qué no cambia:** las rutas **relativas del HTML** (`./static/...`, `galeria.html`, `AGENTS.md` §9.4, §9.7 y §9.8) siguen igual, porque páginas y `static/` se mueven juntas. Tampoco cambian `tailwind.config.js`, `postcss.config.js`, `package.json` ni `pnpm-lock.yaml`, que siguen en la raíz.
- **Estado:** Pendiente.

### 1. `AGENTS.md`

**Texto actual** (copiado literalmente), sección 5:

```text
- Hosting: Cloudflare Pages.
```

**Texto propuesto:**

```text
- Hosting: Cloudflare Pages, que publica solo la carpeta `public/` (RDA-010).
```

**Texto actual**, sección 6 (bloque de comandos):

```text
pnpm run build                # compila y minifica el CSS en static/css/output/tailwind.css
```

**Texto propuesto:**

```text
pnpm run build                # compila y minifica el CSS en public/static/css/output/tailwind.css
```

**Texto nuevo** (viñeta que se agrega después de «Servidor local siempre con `--bind 127.0.0.1`», sección 6; no hay texto actual):

```text
- **El servidor sirve `public/`:** ejecuta el comando con el directorio de trabajo en `public/` (sin `--directory`, para que siga calzando con los permisos). Si lo ejecutas desde la raíz, el sitio queda en `/public/...` y expone la carpeta del repositorio.
```

**Texto actual**, sección 7 («Prohibido», lectura de secretos):

```text
Acota tus búsquedas y copias a carpetas o tipos de archivo (`static/`, `--include='*.html'`, `git grep`)
```

**Texto propuesto:**

```text
Acota tus búsquedas y copias a carpetas o tipos de archivo (`public/`, `--include='*.html'`, `git grep`)
```

**Texto actual**, sección 7 («Prohibido»):

```text
- Editar a mano `static/css/output/tailwind.css` (se regenera con `pnpm run build`) o `pnpm-lock.yaml` (lo escribe pnpm).
```

**Texto propuesto:**

```text
- Editar a mano `public/static/css/output/tailwind.css` (se regenera con `pnpm run build`) o `pnpm-lock.yaml` (lo escribe pnpm).
```

**Texto actual**, sección 7 («Permitido sin consulta»):

```text
editar las páginas `*.html` de la raíz, `static/js/`, `static/css/input/` y `static/img/`, y los documentos vivos
```

**Texto propuesto:**

```text
editar las páginas `public/*.html`, `public/static/js/`, `public/static/css/input/` y `public/static/img/`, y los documentos vivos
```

**Texto actual**, sección 9, regla 2:

```text
2. **`content` de Tailwind:** `["./*.html", "./static/**/*.js"]`. Toda página nueva en la raíz queda cubierta; si creas HTML en otra carpeta, amplía el glob con consulta.
```

**Texto propuesto:**

```text
2. **`content` de Tailwind:** `["./public/*.html", "./public/static/**/*.js"]`. Toda página nueva en `public/` queda cubierta; si creas HTML en otra carpeta, amplía el glob con consulta.
```

**Texto actual**, sección 9, regla 10:

```text
estilos repetidos, estados y animaciones como clases semánticas en `static/css/input/styles.css` (patrón `.reveal`, `.btn-outline`), el único lugar para CSS propio.
```

**Texto propuesto:**

```text
estilos repetidos, estados y animaciones como clases semánticas en `public/static/css/input/styles.css` (patrón `.reveal`, `.btn-outline`), el único lugar para CSS propio.
```

**Texto actual**, sección 9, regla 12:

```text
punto de entrada único `static/js/index.js`.
```

**Texto propuesto:**

```text
punto de entrada único `public/static/js/index.js`.
```

**Texto actual**, sección 9, regla 14:

```text
Las fotografías propias van en `./static/img/` con nombres descriptivos en ASCII.
```

**Texto propuesto:**

```text
Las fotografías propias van en `public/static/img/` (se enlazan como `./static/img/...` desde el HTML) con nombres descriptivos en ASCII.
```

### 2. `README.md`

**Texto actual**, sección 4 «Organización del repositorio» (bloque completo):

```text
/
├── index.html · galeria.html · taller.html · clases.html · contacto.html   Las cinco páginas
├── tailwind.config.js · postcss.config.js                                  Configuración de los estilos
├── package.json · pnpm-lock.yaml                                           Dependencias de desarrollo
├── static/
│   ├── css/input/styles.css       Tokens y componentes propios (fuente)
│   ├── css/output/tailwind.css    Hoja compilada que se publica
│   ├── img/                       Imágenes y favicon
│   └── js/
│       ├── index.js               Punto de entrada único
│       ├── modules/               Un módulo por funcionalidad (tema, revelado, galería, contacto, menú)
│       └── utils/                 Utilidades compartidas
├── AGENTS.md · DESIGN.md · README.md
├── .claude/                       Permisos y protecciones para Claude Code
└── _planificacion/                Producto, backlog, decisiones, auditorías, épicas e iteraciones
```

**Texto propuesto:**

```text
/
├── public/                            Lo único que se publica
│   ├── index.html · galeria.html · taller.html · clases.html · contacto.html   Las cinco páginas
│   └── static/
│       ├── css/input/styles.css       Tokens y componentes propios (fuente)
│       ├── css/output/tailwind.css    Hoja compilada que se publica
│       ├── img/                       Imágenes y favicon
│       └── js/
│           ├── index.js               Punto de entrada único
│           ├── modules/               Un módulo por funcionalidad (tema, revelado, galería, contacto, menú)
│           └── utils/                 Utilidades compartidas
├── tailwind.config.js · postcss.config.js                                  Configuración de los estilos
├── package.json · pnpm-lock.yaml                                           Dependencias de desarrollo
├── AGENTS.md · DESIGN.md · README.md
├── .claude/                       Permisos y protecciones para Claude Code
└── _planificacion/                Producto, backlog, decisiones, auditorías, épicas e iteraciones
```

**Texto actual**, sección 6 «Cómo se publica»:

```text
Cloudflare sirve el repositorio como sitio estático: entrega las páginas, la hoja de estilos compilada y los módulos de JavaScript tal como están en el repositorio, con rutas relativas entre ellos.
```

**Texto propuesto:**

```text
Cloudflare sirve la carpeta `public/` como sitio estático: entrega las páginas, la hoja de estilos compilada y los módulos de JavaScript tal como están en esa carpeta, con rutas relativas entre ellos. Lo que queda fuera de `public/` (documentos, configuración y planificación) no se publica.
```

### 3. `DESIGN.md` (sobre el archivo restaurado por P-009)

Las líneas son las de la versión anterior al commit `32a16e0` (`git show 32a16e0^:DESIGN.md`), la última con el contenido de diseño.

**Texto actual** (línea 3, introducción):

```text
Describe el diseño implementado en `tailwind.config.js` y `static/css/input/styles.css`.
```

**Texto propuesto:**

```text
Describe el diseño implementado en `tailwind.config.js` y `public/static/css/input/styles.css`.
```

**Texto actual** (línea 185, sección 5):

```text
Definidos en `static/css/input/styles.css`.
```

**Texto propuesto:**

```text
Definidos en `public/static/css/input/styles.css`.
```

**Texto actual** (línea 228, sección 7, punto 1; solo el principio que cita rutas):

```text
no hay fotografías de la clienta en `static/img/` (solo `favicon.svg`); las imágenes son de maqueta y remotas. Las fotos reales van en `./static/img/`, con nombres descriptivos
```

**Texto propuesto:**

```text
no hay fotografías de la clienta en `public/static/img/` (solo `favicon.svg`); las imágenes son de maqueta y remotas. Las fotos reales van en `public/static/img/` (se enlazan como `./static/img/...`), con nombres descriptivos
```

**Texto actual** (línea 251, sección 9):

```text
- **Capa 2** vive en `static/css/input/styles.css`, en `:root` (claro) y `.dark` (oscuro),
```

**Texto propuesto:**

```text
- **Capa 2** vive en `public/static/css/input/styles.css`, en `:root` (claro) y `.dark` (oscuro),
```

Si P-005 y P-006 se aplican después de la 02-02, su «Texto propuesto» debe decir `public/static/img/` en vez de `static/img/` (menciones de `og-imagen.jpg` y de `static/img/` en esas dos propuestas). Esas mismas dos líneas se escriben en la sección 7 de la versión restaurada.

### 4. `.claude/settings.json`

**Texto actual** (`allow`, líneas 51 a 54):

```text
      "Edit(/*.html)",
      "Edit(/static/js/**)",
      "Edit(/static/css/input/**)",
      "Edit(/static/img/**)",
```

**Texto propuesto:**

```text
      "Edit(/public/*.html)",
      "Edit(/public/static/js/**)",
      "Edit(/public/static/css/input/**)",
      "Edit(/public/static/img/**)",
```

**Texto actual** (`deny`, línea 237):

```text
      "Edit(/static/css/output/**)",
```

**Texto propuesto:**

```text
      "Edit(/public/static/css/output/**)",
```

**Opcional, para la 02-03** (sin texto actual): en `ask`, junto a `Edit(/_headers)` y `Edit(/_redirects)`, agregar `Edit(/public/_headers)` y `Edit(/public/_redirects)`. Cloudflare lee esos dos archivos desde la carpeta publicada, y `AGENTS.md` §7 exige consulta para editarlos; hoy esas rutas nuevas no calzan con ninguna regla.

### 5. `.claude/README.md`

**Texto actual** (sección 3, grupo «Edición (HTML y Tailwind)»):

```text
| Edición (HTML y Tailwind) | `Edit(/*.html)`, `Edit(/static/js/**)`, `Edit(/static/css/input/**)`, `Edit(/static/img/**)` | Las páginas `*.html` de la raíz y `static/` (JavaScript, CSS de entrada e imágenes) son las carpetas de trabajo del sitio. |
```

**Texto propuesto:**

```text
| Edición (HTML y Tailwind) | `Edit(/public/*.html)`, `Edit(/public/static/js/**)`, `Edit(/public/static/css/input/**)`, `Edit(/public/static/img/**)` | Las páginas `*.html` y `static/` (JavaScript, CSS de entrada e imágenes) de la carpeta `public/` son las carpetas de trabajo del sitio. |
```

**Texto actual** (sección 5, grupo «Edición (HTML y Tailwind)»):

```text
| Edición (HTML y Tailwind) | `Edit(/static/css/output/**)`, `Edit(/pnpm-lock.yaml)` | `static/css/output/tailwind.css` lo genera `pnpm run build` y `pnpm-lock.yaml` lo escribe pnpm: editarlos a mano deja el repositorio desalineado con su fuente. |
```

**Texto propuesto:**

```text
| Edición (HTML y Tailwind) | `Edit(/public/static/css/output/**)`, `Edit(/pnpm-lock.yaml)` | `public/static/css/output/tailwind.css` lo genera `pnpm run build` y `pnpm-lock.yaml` lo escribe pnpm: editarlos a mano deja el repositorio desalineado con su fuente. |
```

## P-009 · `DESIGN.md` contiene el texto del archivo de propuestas

- **Documento:** `DESIGN.md`, archivo completo.
- **Por qué:** el commit `32a16e0` («Épica 01 - Iteración 01-06: actualización de DESIGN.md», 2026-12-10) reemplazó el contenido de `DESIGN.md` (23 592 B, con sus 10 secciones) por texto que empieza con «# Propuestas de cambio a documentos protegidos» y reproduce las propuestas P-001 a P-007 (21 795 B, 273 líneas; no es idéntico byte a byte a ninguna versión confirmada de este archivo). Verificado el 2026-12-11 con `git show HEAD:DESIGN.md` y `git show 32a16e0^:DESIGN.md`; `git status` no muestra cambios sin confirmar en `DESIGN.md`. Si no se corrige, la fuente única de verdad del diseño no existe: `AGENTS.md` §4 manda leerla antes de tocar HTML o CSS, y la Épica 04 depende de ella.
- **Qué no se sabe:** si la intención del commit era aplicar P-004 (la tabla de estado la marca `Pendiente`), ni qué cambios de diseño de la 01-06 contenía el archivo correcto.
- **Estado:** Pendiente.

**Texto actual** (primeras líneas de `DESIGN.md` en `HEAD`, copiadas literalmente):

```text
# Propuestas de cambio a documentos protegidos

Cambios que los agentes proponen para `AGENTS.md`, `DESIGN.md`, `README.md`, `_planificacion/README.md`, `_planificacion/plantillas/`, `_planificacion/00_producto/reglas-de-negocio.md` o `.claude/`.
```

**Texto propuesto:** restaurar `DESIGN.md` desde `git show 32a16e0^:DESIGN.md`, que empieza con:

```text
# DESIGN.md · Sistema de diseño de Natalia Martínez · Joyería Sustentable

Fuente única de verdad del diseño del proyecto.
```

Después, volver a aplicar sobre él lo que la 01-06 quería dejar en el archivo (por ejemplo P-004) y las propuestas `Pendiente` que correspondan (P-005, P-006 y P-007), y recién entonces P-008 (parte `DESIGN.md`).
