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
| P-004 | `DESIGN.md` · sección 6 «Iconografía» | Planificación de la 01-06 | 2026-12-10 | Pendiente (se reaplica con P-009) |
| P-005 | `DESIGN.md` · sección 7 «Imágenes» | Iteración 01-03 | 2026-12-10 | Pendiente (se reaplica con P-009) |
| P-006 | `DESIGN.md` · sección 7 «Imágenes» (licencias e inventario de ranuras) | Iteración 01-04 | 2026-12-10 | Pendiente (se reaplica con P-009) |
| P-007 | `DESIGN.md` · secciones 3 y 9 (tokens de fuente retirados) | Iteración 01-05 | 2026-12-10 | Pendiente (se reaplica con P-009) |
| P-008 | `AGENTS.md` · secciones 5, 6, 7 y 9; `README.md` · secciones 4 y 6; `DESIGN.md` · introducción y secciones 5 y 9 (sobre el archivo restaurado por P-009); `.claude/settings.json` y `.claude/README.md` (rutas de `public/`) | Iteración 02-02 | 2026-12-11 | Pendiente |
| P-009 | `DESIGN.md` · archivo completo: restaurar `32a16e0^` y reaplicar P-004 a P-007 | Iteración 02-02 | 2026-12-11 | Pendiente |
| P-010 | `_planificacion/README.md` · secciones 2.2 y 4.4; `AGENTS.md` · sección 11, paso 10; `.claude/commands/iteracion.md` · paso 9 (épica permanente) | Planificación de la Épica 06 | 2026-12-11 | Pendiente |
| P-011 | `AGENTS.md` · sección 1 (Alcance: seis páginas con la guía de tallas) | Planificación de la Épica 06 | 2026-12-11 | Pendiente |
| P-012 | `AGENTS.md` · sección 9, reglas 8 y 13 (*beacon* de Web Analytics en cada página) | Iteración 02-04 | 2026-12-12 | Pendiente |
| P-013 | `AGENTS.md` · sección 11, paso 3; `.claude/commands/iteracion.md` · paso 3 (si la rama es `main`, el agente se detiene antes de editar) | Iteración 02-04 | 2026-12-12 | Pendiente |
| P-014 | `AGENTS.md` · secciones 5 y 7 (el push a `main` despliega con Workers Builds; el agente sigue sin hacer push ni desplegar) | Iteración 02-05 | 2026-12-12 | Pendiente |
| P-015 | `_planificacion/plantillas/iteracion.md` · «Criterios de aceptación»; `_planificacion/README.md` · secciones 4.6 y 5.4 (etiquetas de estado de los criterios) | Iteración 02-05 | 2026-12-12 | Pendiente |
| P-016 | `AGENTS.md` · sección 1 (Dominio); `README.md` · cabecera, secciones 2 y 6 (el sitio ya se sirve desde Workers y Pages no existe) | Cierre de la Épica 02 | 2026-12-12 | Pendiente |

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
- **Estado:** Pendiente. El texto vigente a reaplicar está en P-009; el de esta sección queda reemplazado.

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
- **Estado:** Pendiente. El texto vigente a reaplicar, con la ruta `public/static/img/`, está en P-009; el de esta sección queda reemplazado.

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
- **Estado:** Pendiente. El texto vigente a reaplicar, con la ruta `public/static/img/`, está en P-009; el de esta sección queda reemplazado.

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
- **Estado:** Pendiente. El texto vigente a reaplicar está en P-009; el de esta sección queda reemplazado.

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

- **Documentos:** `AGENTS.md` (secciones 5, 6, 7 y 9), `README.md` (secciones 4 y 6), `DESIGN.md` (introducción y secciones 5 y 9; la sección 7 va en P-009), `.claude/settings.json` y `.claude/README.md` (secciones 3 y 5).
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

**Texto actual** (línea 251, sección 9):

```text
- **Capa 2** vive en `static/css/input/styles.css`, en `:root` (claro) y `.dark` (oscuro),
```

**Texto propuesto:**

```text
- **Capa 2** vive en `public/static/css/input/styles.css`, en `:root` (claro) y `.dark` (oscuro),
```

La línea 228 (sección 7, punto 1 «Origen») y la ruta `public/static/img/` de P-005 y P-006 se aplican en P-009 (cambios 2 y 3), no aquí: así el texto de esa línea cambia una sola vez.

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

## P-009 · Restaurar `DESIGN.md` y reaplicar P-004 a P-007

- **Documento:** `DESIGN.md`, archivo completo.
- **Por qué:** `DESIGN.md` hoy no contiene el sistema de diseño: es una copia del archivo de propuestas. `AGENTS.md` §4 manda leerlo completo antes de tocar HTML, CSS o Tailwind, y la Épica 04 depende de él. Restaurar solo `32a16e0^` no basta, porque esa versión no tiene P-004 a P-007 (ver más abajo).
- **Estado:** Pendiente. Lo restaura el desarrollador.

### 1. Qué contenía realmente el commit `32a16e0`

Commit `32a16e0` («Épica 01 - Iteración 01-06: actualización de DESIGN.md», Felipe Cuevas, 2026-12-10). Toca un solo archivo, `DESIGN.md`:

| | `32a16e0^` (antes) | `32a16e0` (después, y hoy en `main`) |
| :-- | :----------------- | :------------------------------------ |
| Tamaño | 23 592 B, 287 líneas | 21 795 B, 274 líneas |
| Primera línea | `# DESIGN.md · Sistema de diseño de Natalia Martínez · Joyería Sustentable` | `# Propuestas de cambio a documentos protegidos` |
| Contenido | Las 10 secciones del sistema de diseño (concepto, color, tipografía, espaciado, componentes, iconografía, imágenes, movimiento, implementación, voz) | Encabezado, «Cómo aplicarlas», tabla de estado y las secciones P-001 a P-007 |

El texto de `32a16e0` es casi idéntico (97 %) al archivo de propuestas tal como quedó en el commit `44506e9` (iteración 01-05). Solo se diferencia en 8 líneas: en la tabla de estado y en la línea «Estado» de P-004, P-005, P-006 y P-007, que pasan de `Pendiente` a `Aplicada 2026-12-10 (aplicada por el desarrollador)`. Verificado con `git show` y una comparación línea a línea.

Lectura probable, sin confirmar: el desarrollador aplicó P-004 a P-007 a `DESIGN.md` el 2026-12-10 y marcó su estado, pero la copia con los estados actualizados quedó guardada sobre `DESIGN.md`. Por eso el archivo de propuestas del repositorio sigue diciendo `Pendiente` en las cuatro, aunque `DESIGN.md` las daba por aplicadas.

### 2. Qué propuestas constan como aplicadas y qué se perdería

| Propuesta | Documento | Estado en el archivo de propuestas | Estado en la copia que hoy es `DESIGN.md` | ¿Se pierde al restaurar `32a16e0^`? |
| :-------- | :-------- | :--------------------------------- | :---------------------------------------- | :----------------------------------- |
| P-001 | `.claude/README.md` | Aplicada 2026-12-10 | Aplicada | No: no toca `DESIGN.md` |
| P-002 | `AGENTS.md` | Aplicada 2026-12-10 | Aplicada | No: no toca `DESIGN.md` |
| P-003 | `AGENTS.md` | Aplicada 2026-12-10 | Aplicada | No: no toca `DESIGN.md` |
| P-004 | `DESIGN.md` §6 | Pendiente | Aplicada 2026-12-10 | **Sí** |
| P-005 | `DESIGN.md` §7 | Pendiente | Aplicada 2026-12-10 | **Sí** |
| P-006 | `DESIGN.md` §7 | Pendiente | Aplicada 2026-12-10 | **Sí** |
| P-007 | `DESIGN.md` §3 y §9 | Pendiente | Aplicada 2026-12-10 | **Sí** |

Comprobado con un script de solo lectura sobre `git show 32a16e0^:DESIGN.md`: el «Texto actual» de las cuatro está **literal** en esa versión (líneas 215, 228, 235, 231, 142 y 250), y ninguno de sus textos propuestos aparece. Es decir, `32a16e0^` es el estado anterior a la aplicación y hay que reaplicarlas las cuatro.

No se puede saber si en la versión que el desarrollador editó había otros cambios además de estos cuatro: Git no conserva esa versión. Si WebStorm guarda historial local de `DESIGN.md`, ahí podría estar; no lo verifiqué.

### 3. Pasos

1. Restaurar el archivo desde `32a16e0^` (`git show 32a16e0^:DESIGN.md`).
2. Reaplicar los cambios 1 a 6 de la sección siguiente, en ese orden. Los textos propuestos ya llevan la ruta `public/static/img/` de la 02-02, así que sustituyen a los de P-004 a P-007 (que dicen `static/img/`) y al ítem de la línea 228 de P-008.
3. Aplicar el resto de P-008 sobre `DESIGN.md`: líneas 3, 185 y 251.
4. Marcar P-004 a P-007 como aplicadas en la tabla de estado.

### 4. Cambios a reaplicar

Los números de línea son los de `32a16e0^:DESIGN.md`.

#### Cambio 1 · P-004 · sección 6 «Iconografía», primer párrafo (línea 215)

**Texto actual** (copiado literalmente):

```text
Material Symbols Outlined, por Google Fonts (eje de peso 100–700 y relleno 0–1), como ligaduras dentro de `<span class="material-symbols-outlined">`.
```

**Texto propuesto:**

```text
Material Symbols Outlined, por Google Fonts (eje de peso 100–700 y relleno 0–1), como ligaduras dentro de `<span class="material-symbols-outlined">`. El `<link>` pide solo los íconos en uso con el parámetro `icon_names`, en orden alfabético. **Todo ícono nuevo, incluido el que el JavaScript escribe en `textContent`, se agrega a `icon_names` en las cinco páginas y a la tabla de abajo**; si no, se ve como texto.
```

#### Cambio 2 · P-005 y P-008 · sección 7 «Imágenes», punto 1 «Origen» (línea 228, solo la primera oración y el inicio de la segunda)

La tabla de licencias que pedía P-005 la reemplaza completa el cambio 3. El resto de la línea (los nombres `hero-creacion.jpg`… y la frase de las imágenes remotas) no cambia.

**Texto actual** (copiado literalmente):

```text
1. **Origen:** no hay fotografías de la clienta en `static/img/` (solo `favicon.svg`); las imágenes son de maqueta y remotas. Las fotos reales van en `./static/img/`, con nombres descriptivos
```

**Texto propuesto:**

```text
1. **Origen:** no hay fotografías de la clienta en `public/static/img/`; ahí solo están `favicon.svg` y `og-imagen.jpg` (imagen Open Graph de 1200 × 630, recorte de maqueta del colgante «Tierra Nómada»). El resto de las imágenes son de maqueta y remotas. Las fotos reales van en `public/static/img/` (se enlazan como `./static/img/...`), con nombres descriptivos
```

#### Cambio 3 · P-006 · sección 7, punto 4: párrafo y tabla (líneas 231 a 238)

**Texto actual** (copiado literalmente, párrafo y tabla):

```text
4. **Licencias:** no se usan imágenes con derechos de terceros sin licencia confirmada. Imágenes de maqueta documentadas, todas de Unsplash con Unsplash License (uso comercial gratuito, sin atribución obligatoria):

| Uso | URL base | Autor |
| :-- | :------- | :---- |
| Colgante «Tierra Nómada» (index, galería) | `images.unsplash.com/photo-1746458258667-63bf641e4db3` | Lena Laurentez |
| Brazalete «Erosión» (galería) | `images.unsplash.com/photo-1708221235482-a6e2a807198f` | Oscar Ramirez |
| Orfebre en su banco (clases nivel 02, taller fila 2) | `images.unsplash.com/photo-1772442125267-7640b4b5f2fe` | GN Group |
| Mesa de trabajo con herramientas (clases nivel 03, taller fila 1) | `images.unsplash.com/photo-1659032882718-3e54e7da86ab` | Ruan Richard Rodrigues |
```

**Texto propuesto** (reemplaza todo lo anterior):

```text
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
```

#### Cambio 4 · P-006 · sección 7, punto 6 nuevo (sin texto actual)

Se agrega **al final de la sección 7, después del punto 5 «Favicon» (línea 240) y antes de `## 8. Movimiento`**.

**Texto nuevo:**

```text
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

#### Cambio 5 · P-007 · sección 3 «Tipografía» (línea 142)

**Texto actual** (copiado literalmente):

```text
`font-script` (Pinyon Script, Great Vibes) y `font-nav` (Montserrat, Jost, Tenor Sans) existen en la configuración pero **no se usan**: el logotipo va en Playfair Display itálica y los rótulos en Cinzel. No se cargan fuentes para ellos.
```

**Texto propuesto:**

```text
No hay otras familias: el logotipo va en Playfair Display itálica y los rótulos en Cinzel. Los tokens `font-script` y `font-nav` se retiraron en la iteración 01-05 (RDA-006); no se agregan fuentes sin una RDA.
```

#### Cambio 6 · P-007 · sección 9 «Implementación de los tokens», capa 1 (línea 250)

**Texto actual** (copiado literalmente):

```text
junto con `fontFamily` (`primary`, `secondary`, `body`, `script`, `nav`, `sans`),
```

**Texto propuesto:**

```text
junto con `fontFamily` (`primary`, `secondary`, `body`, `sans`),
```

## P-010 · Épica permanente en el flujo de cierre

- **Documentos:** `_planificacion/README.md` (secciones 2.2 y 4.4), `AGENTS.md` (sección 11, paso 10) y `.claude/commands/iteracion.md` (paso 9).
- **Por qué:** [RDA-011](decisiones.md) crea la Épica 06 como permanente. Hoy los tres documentos ordenan cerrar la épica y planificar la siguiente al terminar su última iteración. Si no se aplica, el agente que termine la última iteración escrita de la Épica 06 intentará cerrarla y proponer otra épica, y solo lo evita si lee RDA-011.
- **Estado:** Pendiente.

### 1. `_planificacion/README.md` · sección 2.2

**Texto actual** (copiado literalmente):

```text
Si el proyecto ya tenía código cuando se adoptó esta documentación, existe `epica-00-linea-base/`: describe lo que ya estaba construido, está `Terminada` y no lleva iteraciones ni carpeta de bitácoras. No se modifica; sirve de punto de partida para el backlog y la primera auditoría.
```

**Texto propuesto:**

```text
Si el proyecto ya tenía código cuando se adoptó esta documentación, existe `epica-00-linea-base/`: describe lo que ya estaba construido, está `Terminada` y no lleva iteraciones ni carpeta de bitácoras. No se modifica; sirve de punto de partida para el backlog y la primera auditoría.

Una épica puede ser **permanente** si una RDA lo decide (por ejemplo, la de ajustes continuos): su estado es `Permanente`, no tiene criterio de término ni bitácora de cierre, y cada iteración nueva se agrega a su tabla cuando el desarrollador la pide. No se cierra al terminar sus iteraciones ni cuenta como «épica siguiente» de otra.
```

### 2. `_planificacion/README.md` · sección 4.4, primer párrafo

**Texto actual** (copiado literalmente):

```text
Se activa en dos casos: como paso final de la última iteración de una épica, o cuando el desarrollador lo pide («planifica la siguiente épica», o el comando `/siguiente-epica` en Claude Code). Si la épica todavía tiene iteraciones sin terminar, el agente lo dice y no la cierra.
```

**Texto propuesto:**

```text
Se activa en dos casos: como paso final de la última iteración de una épica, o cuando el desarrollador lo pide («planifica la siguiente épica», o el comando `/siguiente-epica` en Claude Code). Si la épica todavía tiene iteraciones sin terminar, el agente lo dice y no la cierra. No se activa en una épica permanente (sección 2.2): al terminar su última iteración escrita, solo se actualiza el registro.
```

### 3. `AGENTS.md` · sección 11, paso 10

**Texto actual** (copiado literalmente):

```text
10. Si era la última iteración de su épica, en la misma entrega cierra la épica y propón las iteraciones de la siguiente, según la sección 4.4 de `_planificacion/README.md`: bitácora de cierre, revisión como experto en el stack, propuesta con nombre y objetivo de cada iteración, y espera de aprobación. Con la aprobación, genera todas las iteraciones de la épica siguiente de una vez. El desarrollador también puede pedirlo en cualquier momento («planifica la siguiente épica» o `/siguiente-epica`).
```

**Texto propuesto:**

```text
10. Si era la última iteración de su épica, en la misma entrega cierra la épica y propón las iteraciones de la siguiente, según la sección 4.4 de `_planificacion/README.md`: bitácora de cierre, revisión como experto en el stack, propuesta con nombre y objetivo de cada iteración, y espera de aprobación. Con la aprobación, genera todas las iteraciones de la épica siguiente de una vez. El desarrollador también puede pedirlo en cualquier momento («planifica la siguiente épica» o `/siguiente-epica`). Las épicas permanentes (como la Épica 06 · Ajustes continuos, RDA-011) no se cierran.
```

### 4. `.claude/commands/iteracion.md` · paso 9

**Texto actual** (copiado literalmente):

```text
9. Si era la **última iteración de su épica**, sigue con el cierre y la propuesta de la siguiente (`/siguiente-epica`).
```

**Texto propuesto:**

```text
9. Si era la **última iteración de su épica**, sigue con el cierre y la propuesta de la siguiente (`/siguiente-epica`), salvo que la épica sea permanente (`_planificacion/README.md`, sección 2.2): esa no se cierra.
```

## P-011 · Alcance de seis páginas con la guía de tallas

- **Documento:** `AGENTS.md`
- **Sección:** 1 «Contexto en 30 segundos», línea «Alcance».
- **Por qué:** el desarrollador pidió el 2026-12-11 sumar una guía de tallas de pulsera, collar y anillo ([iteración 06-04](../10_epicas/epica-06-ajustes-continuos/iteracion-06-04-pagina-guia-de-tallas.md)). Es una página de contenido, sin formularios, así que no cambia el nivel de proceso (RDA-001). Si no se aplica, `AGENTS.md` sigue fijando el alcance en cinco páginas y la 06-04 no puede empezar sin contradecirlo. La regla §9.9 (enlace en el nav) depende de la decisión pendiente de la 06-04: si se elige el pie, la 06-04 registra su propia propuesta.
- **Estado:** Pendiente.

**Texto actual** (copiado literalmente):

```text
- **Alcance:** cinco páginas (`index.html`, `galeria.html`, `taller.html`, `clases.html`, `contacto.html`), sin formularios, tienda, reservas ni cuentas de usuario. Todo lo que salga de ese alcance se anota como propuesta en `registro-pendientes.md`; no se construye.
```

**Texto propuesto:**

```text
- **Alcance:** seis páginas (`index.html`, `galeria.html`, `taller.html`, `clases.html`, `contacto.html` y `guia-de-tallas.html`, esta última desde la iteración 06-04), sin formularios, tienda, reservas ni cuentas de usuario. Todo lo que salga de ese alcance se anota como propuesta en `registro-pendientes.md`; no se construye.
```

---

## P-012 · El *beacon* de Web Analytics como parte de cada página

- **Documento:** `AGENTS.md`
- **Sección:** 9 «Reglas técnicas», reglas 8 («Cada página incluye») y 13 («Recursos de terceros»).
- **Por qué:** la iteración 02-04 (RDA-013) versiona en las cinco páginas el *snippet* oficial de Cloudflare Web Analytics con el token del sitio `nataliamartinez.cl`. Hoy la regla 13 dice que el sitio carga solo Google Fonts y Material Symbols y que cualquier otro script, incluida la analítica, exige consulta, y la regla 8 no lista el *beacon*. Si no se aplica: (1) un agente puede tomar el *beacon* por un recurso de terceros no autorizado y retirarlo; (2) una página nueva (la guía de tallas de la 06-04, el layout de la Épica 05) puede quedar sin él y dejar de registrar visitas. La regla 6 (cero JavaScript en línea) no cambia: el *snippet* es un script externo con un atributo `data-`, no código en línea.
- **Qué no cambia:** el *snippet* no se pasa a `defer` ni se mueve al `<head>`; es `type='module'` y va antes de `index.js`.
- **Estado:** Pendiente.

### 1. `AGENTS.md` · sección 9, regla 8

**Texto actual** (copiado literalmente):

```text
8. **Cada página incluye:** el snippet anti-parpadeo, el `<link>` de Google Fonts, el favicon `./static/img/favicon.svg`, la hoja `./static/css/output/tailwind.css`, el `<noscript>` de respaldo y `<script type="module" src="./static/js/index.js">` al final del `<body>`.
```

**Texto propuesto:**

```text
8. **Cada página incluye:** el snippet anti-parpadeo, el `<link>` de Google Fonts, el favicon `./static/img/favicon.svg`, la hoja `./static/css/output/tailwind.css`, el `<noscript>` de respaldo, el snippet oficial de Cloudflare Web Analytics (RDA-013) y `<script type="module" src="./static/js/index.js">`. Los dos scripts van al final del `<body>`, en ese orden, y el snippet de Web Analytics es idéntico en todas las páginas, sin `defer` ni cambios.
```

### 2. `AGENTS.md` · sección 9, regla 13

**Texto actual** (copiado literalmente):

```text
13. **Recursos de terceros:** el sitio carga Google Fonts y Material Symbols. No agregues otros (scripts, fuentes, CDN, analítica) sin consulta. Nunca uses fuentes propietarias de otras marcas ni imites su identidad (detalle en `DESIGN.md`).
```

**Texto propuesto:**

```text
13. **Recursos de terceros:** el sitio carga Google Fonts, Material Symbols y el beacon de Cloudflare Web Analytics (RDA-013). No agregues otros (scripts, fuentes, CDN, analítica) sin consulta. Nunca uses fuentes propietarias de otras marcas ni imites su identidad (detalle en `DESIGN.md`).
```

---

## P-013 · Regla de inicio: no editar desde `main`

- **Documentos:** `AGENTS.md` (sección 11, paso 3) y `.claude/commands/iteracion.md` (paso 3).
- **Por qué:** en la iteración 02-04 el agente empezó a editar con la rama `main` activa, sin crear ni pedir la rama, y el trabajo se commiteó directamente en `main` (`031ceb3`). Hoy la regla dice «propón el nombre de la rama y espera aprobación», pero no obliga a comprobar dónde se está ni a detenerse antes de la primera edición, así que depende de que el agente lo recuerde. Si no se aplica, una iteración puede volver a quedar en `main` sin rama, sin revisión previa a la fusión y sin poder descartarla. Una alternativa más fuerte, que decide el desarrollador, es un *hook* en `.claude/` que bloquee `Edit` y `Write` cuando `git branch --show-current` sea `main`.
- **Estado:** Pendiente.

### 1. `AGENTS.md` · sección 11, paso 3

**Texto actual** (copiado literalmente):

```text
3. Propón el nombre de la rama de la iteración y espera aprobación antes de crearla.
```

**Texto propuesto:**

```text
3. Antes de editar cualquier archivo, ejecuta `git branch --show-current`. Si la rama es `main`, detente: no edites ni marques la iteración `En curso`; propón el nombre `iteracion/XX-YY-descripcion-corta` (o `correccion/descripcion-corta`) y pide al desarrollador que cree la rama. Sigue solo cuando él confirme que existe y que estás en ella. El agente no crea ramas (sección 7).
```

### 2. `.claude/commands/iteracion.md` · paso 3

**Texto actual** (copiado literalmente):

```text
3. **Marca la iteración `En curso`** en el registro y, si el proyecto trabaja con ramas, propón el nombre de la rama y espera aprobación.
```

**Texto propuesto:**

```text
3. **Comprueba la rama** con `git branch --show-current`. Si es `main`, detente antes de editar: propón el nombre de la rama (`iteracion/XX-YY-descripcion-corta`) y pide al desarrollador que la cree; sigue solo cuando confirme que estás en ella. Después **marca la iteración `En curso`** en el registro.
```

---

## P-014 · El push a `main` despliega: reflejarlo en `AGENTS.md`

- **Documento:** `AGENTS.md`
- **Secciones:** 5 «Stack y versiones» y 7 «Límites de actuación».
- **Por qué:** el desarrollador conectó el repositorio al Worker con Workers Builds (RDA-014): un push o merge a `main` ejecuta `pnpm run build` y `pnpm dlx wrangler@4.172.1 deploy` en la nube (el primer *build* usó `npx wrangler deploy` y falló con `EBADDEVENGINES`; el comando que funciona es el de `pnpm dlx`, verificado el 2026-12-12). Hoy `AGENTS.md` dice que el hosting es Cloudflare Pages y prohíbe `git push` solo por reescribir o publicar historial. Si no se aplica: (1) un agente puede creer que un push es solo historial y no un despliegue a producción; (2) la sección 7 sigue nombrando Cloudflare Pages, que ya no existe (se borró el 2026-12-11); (3) un cambio en la conexión del repositorio, el comando de build o el token de API del Worker no figura como configuración prohibida.
- **Qué no cambia:** el agente sigue sin hacer `commit`, `push`, `merge` ni despliegues, y sigue sin ejecutar `wrangler`. `AGENTS.md` §6 ya dice que `npx` no sirve en este proyecto; sigue valiendo para el comando de despliegue de Workers Builds. Si P-008 se aplica antes, revisa que su texto actual de la sección 5 coincida con el de abajo (P-008 cita `Hosting: Cloudflare Pages.`); la línea «Dominio» de la sección 1 también nombra Pages y no se toca aquí.
- **Estado:** Pendiente.

### 1. `AGENTS.md` · sección 5

**Texto actual** (copiado literalmente):

```text
- Hosting: Cloudflare Pages, que publica solo la carpeta `public/` (RDA-010).
```

**Texto propuesto:**

```text
- Hosting: Cloudflare Workers con recursos estáticos (RDA-012), que publica solo la carpeta `public/` (RDA-010). Workers Builds está conectado al repositorio (RDA-014): un push o merge a `main` ejecuta `pnpm run build` y `pnpm dlx wrangler@4.172.1 deploy`.
```

### 2. `AGENTS.md` · sección 7, primer punto de «Prohibido»

**Texto actual** (copiado literalmente):

```text
- `git commit`, `git push`, `git merge`, `git pull`, `git rebase`, `git reset`, `git tag` y cualquier operación que reescriba o publique historial, también desde PowerShell.
```

**Texto propuesto:**

```text
- `git commit`, `git push`, `git merge`, `git pull`, `git rebase`, `git reset`, `git tag` y cualquier operación que reescriba o publique historial, también desde PowerShell. Un push o merge a `main` despliega el sitio en producción (Workers Builds, RDA-014): lo hace solo el desarrollador.
```

### 3. `AGENTS.md` · sección 7, segundo punto de «Prohibido»

**Texto actual** (copiado literalmente):

```text
- Desplegar o modificar la configuración del hosting, del DNS o de servicios externos (Cloudflare Pages y Workers, Cloudflare Web Analytics, el DNS del dominio). Eso incluye ejecutar `wrangler` de cualquier forma.
```

**Texto propuesto:**

```text
- Desplegar o modificar la configuración del hosting, del DNS o de servicios externos (Cloudflare Workers y Workers Builds, Cloudflare Web Analytics, el DNS del dominio). Eso incluye ejecutar `wrangler` de cualquier forma y cambiar la conexión del repositorio, los comandos de build y de despliegue o el token de API del Worker.
```

---

## P-015 · Etiquetas de estado en los criterios de aceptación

- **Documentos:** `_planificacion/plantillas/iteracion.md` («Criterios de aceptación») y `_planificacion/README.md` (secciones 4.6 y 5.4).
- **Por qué:** en la 02-05 la casilla `[x]` y la casilla vacía no distinguían un criterio cumplido de uno incumplido pero aceptado (caché, ofuscación de correos, Pages vivo 24 h) ni de uno cumplido por decisión del desarrollador (rutas de borde). Hoy `_planificacion/README.md` dice «una casilla de criterio se marca solo si se midió» y la auditoría revisa «cada criterio marcado como cumplido»: con solo dos estados, un incumplimiento aceptado se queda sin marcar para siempre o se marca como cumplido sin serlo. Si no se aplica, el estado real de cada criterio depende de leer las notas en cursiva de cada iteración.
- **Convención (aplicada a mano en la 02-05):** cada criterio empieza con una etiqueta en cursiva y entre paréntesis: *(cumplido)*, *(cumplido por decisión)*, *(incumplido aceptado)* con su motivo y su destino (otra iteración, causa externa o desviación), o *(abierto)*. Las tres primeras llevan `[x]`; las abiertas, `[ ]`.
- **Riesgo de la convención:** un `[x]` con *(incumplido aceptado)* puede leerse como cumplido si alguien mira solo la casilla; por eso el tercer cambio obliga al auditor a leer la etiqueta.
- **Estado:** Pendiente.

### 1. `_planificacion/plantillas/iteracion.md` · «Criterios de aceptación»

**Texto actual** (copiado literalmente):

```text
## Criterios de aceptación

- [ ] CA-01 de la especificación (se cita, no se copia)
- [ ] … (criterio técnico propio, verificable con una medición o un comando)
```

**Texto propuesto:**

```text
## Criterios de aceptación

> Cada criterio empieza con una etiqueta en cursiva y entre paréntesis: *(cumplido)*, *(cumplido por decisión)*, *(incumplido aceptado)* (con motivo y destino) o *(abierto)*. Las tres primeras llevan `[x]`; las abiertas, `[ ]`.

- [ ] *(abierto)* CA-01 de la especificación (se cita, no se copia)
- [ ] *(abierto)* … (criterio técnico propio, verificable con una medición o un comando)
```

### 2. `_planificacion/README.md` · sección 5.4

**Texto actual** (copiado literalmente):

```text
- Una casilla de criterio se marca solo si se midió.
```

**Texto propuesto:**

```text
- Una casilla de criterio se marca solo si se midió. Cada criterio lleva su etiqueta (`*(cumplido)*`, `*(cumplido por decisión)*`, `*(incumplido aceptado)*` o `*(abierto)*`): `[x]` para las tres primeras y `[ ]` para las abiertas. «Incumplido aceptado» exige motivo, destino (otra iteración, causa externa o desviación) y el OK del desarrollador.
```

### 3. `_planificacion/README.md` · sección 4.6, paso 1

**Texto actual** (copiado literalmente):

```text
1. El auditor lee las fuentes de verdad (iteraciones, bitácoras, RDA, especificaciones, `AGENTS.md`, `DESIGN.md`) y **comprueba con mediciones reales**, no con lo que dicen las bitácoras, cada criterio marcado como cumplido.
```

**Texto propuesto:**

```text
1. El auditor lee las fuentes de verdad (iteraciones, bitácoras, RDA, especificaciones, `AGENTS.md`, `DESIGN.md`) y **comprueba con mediciones reales**, no con lo que dicen las bitácoras, cada criterio marcado como cumplido (`*(cumplido)*` o `*(cumplido por decisión)*`). Los `*(incumplido aceptado)*` los lista como excepciones documentadas, aunque lleven `[x]`.
```

---

## P-016 · Dominio y hosting al día tras el paso a Workers

- **Documentos:** `AGENTS.md` (sección 1, viñeta «Dominio») y `README.md` (cabecera, sección 2 «Tecnologías» y sección 6 «Cómo se publica»).
- **Por qué:** la revisión al cierre de la Épica 02 ([bitácora de cierre](../10_epicas/epica-02-migracion-a-workers/bitacoras/bitacora-02-cierre.md)) comprobó que el sitio se sirve desde el Worker `natalia-martinez` (RDA-012) y que el proyecto de Pages se borró el 2026-12-11: `natalia-martinez.pages.dev` no resuelve y `*.workers.dev` responde `404` (medido el 2026-12-12). `AGENTS.md` §1 todavía dice que el sitio está en Cloudflare Pages, que `pages.dev` «sirve el mismo sitio sin redirigir» y que eso «se resuelve en la Épica 02». `README.md` deja el sitio como `PENDIENTE_DESARROLLADOR` aunque el canónico está decidido desde el 2026-12-10, y no dice cómo se publica hoy. Si no se aplica, un agente puede buscar o medir `pages.dev`, o creer que hay un proyecto de Pages que configurar.
- **Relación con otras propuestas:** la sección 5 de `AGENTS.md` («Hosting: Cloudflare Pages…») y la sección 7 ya están en [P-014](#p-014--el-push-a-main-despliega-reflejarlo-en-agentsmd), que dice expresamente que la línea «Dominio» no se toca ahí; esta propuesta la cubre. Con P-014 y P-016 aplicadas, `AGENTS.md` ya no nombra Pages salvo donde habla de la RDA-003.
- **Estado:** Pendiente.

### 1. `AGENTS.md` · sección 1, viñeta «Dominio»

**Texto actual** (copiado literalmente):

```text
- **Dominio:** publicado en Cloudflare Pages. El canónico es `https://nataliamartinez.cl` (el que usan `canonical` y Open Graph, con la URL limpia que sirve Cloudflare, por ejemplo `https://nataliamartinez.cl/galeria`); `https://www.nataliamartinez.cl` redirige a él con `301`. `https://natalia-martinez.pages.dev` sirve el mismo sitio sin redirigir: se resuelve en la Épica 02.
```

**Texto propuesto:**

```text
- **Dominio:** publicado en Cloudflare Workers (RDA-012). El canónico es `https://nataliamartinez.cl` (el que usan `canonical` y Open Graph, con la URL limpia que sirve el Worker, por ejemplo `https://nataliamartinez.cl/galeria`); `https://www.nataliamartinez.cl` redirige a él con `301`. `natalia-martinez.pages.dev` ya no existe (el proyecto de Pages se borró el 2026-12-11) y el subdominio `workers.dev` del Worker está desactivado (responde `404`).
```

### 2. `README.md` · cabecera

**Texto actual** (copiado literalmente):

```text
🔹 **Sitio:** PENDIENTE_DESARROLLADOR
```

**Texto propuesto:**

```text
🔹 **Sitio:** https://nataliamartinez.cl
```

### 3. `README.md` · sección 2 «Tecnologías»

**Texto actual** (copiado literalmente):

```text
🔸 **Cloudflare:** el hosting del sitio publicado.
```

**Texto propuesto:**

```text
🔸 **Cloudflare Workers (recursos estáticos) y Workers Builds:** el hosting del sitio publicado y su despliegue automático desde la rama `main`.
```

### 4. `README.md` · sección 6 «Cómo se publica»

**Texto actual** (copiado literalmente):

```text
Cloudflare sirve la carpeta `public/` como sitio estático: entrega las páginas, la hoja de estilos compilada y los módulos de JavaScript tal como están en esa carpeta, con rutas relativas entre ellos. Lo que queda fuera de `public/` (documentos, configuración y planificación) no se publica.
```

**Texto propuesto:**

```text
Un Worker de Cloudflare sin código (`wrangler.jsonc`) sirve la carpeta `public/` como sitio estático: entrega las páginas, la hoja de estilos compilada y los módulos de JavaScript tal como están en esa carpeta, con rutas relativas entre ellos. Lo que queda fuera de `public/` (documentos, configuración y planificación) no se publica. Cada merge a `main` despliega: Workers Builds ejecuta `pnpm run build` y `pnpm dlx wrangler@4.172.1 deploy` (RDA-012 y RDA-014). Las cabeceras y las redirecciones están en `public/_headers` y `public/_redirects`.
```
