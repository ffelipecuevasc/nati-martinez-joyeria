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
