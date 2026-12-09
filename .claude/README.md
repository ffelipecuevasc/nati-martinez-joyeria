# .claude · Permisos y protecciones de Claude Code

Esta carpeta define qué puede hacer Claude Code en el repositorio sin preguntar, qué debe consultar antes, qué tiene prohibido y qué bloquean los hooks. Este README explica cada grupo de reglas y por qué existe. Ningún agente edita esta carpeta: la mantiene el desarrollador.

---

## 1. Qué hay en esta carpeta

| Archivo | Para qué sirve |
| :------ | :------------- |
| `settings.json` | Permisos (`allow`, `ask`, `deny`) y registro de los hooks. |
| `README.md` | Esta explicación. |
| `commands/` | Atajos de Claude Code (sección 7). Remiten a los flujos de `_planificacion/README.md`, que siguen todos los agentes. |
| `hooks/proteger-secretos.sh` | Bloquea la lectura, búsqueda y edición de archivos con secretos. |
| `hooks/restringir-documentos.sh` | Bloquea la creación de archivos `.md` que no están en la lista de documentos permitidos. |
| `hooks/proteger-documentos.sh` | Bloquea que un agente edite, borre, mueva o renombre los documentos protegidos. |
| `hooks/documentos-permitidos.md` | Lista cerrada de documentos y lista de documentos protegidos: las usan los hooks, `settings.json` y `AGENTS.md`. |

## 2. Cómo se resuelven las reglas

- Claude Code evalúa primero `deny`, luego `ask` y al final `allow`. La primera lista que calza decide, sin importar qué regla es más específica: una regla de `allow` nunca abre una excepción dentro de una de `ask` o `deny`.
- Lo que no calza con ninguna regla queda en el comportamiento del modo de permisos activo (en el modo por defecto, Claude Code pregunta).
- Las rutas que empiezan con `/` se leen desde la raíz del proyecto; `*` cubre un nivel de carpeta y `**` cualquier profundidad. `Bash(comando *)` calza con el comando y cualquier argumento.
- Los hooks se ejecutan **antes** de los permisos y su bloqueo vale incluso en los modos que aprueban todo.
- `settings.local.json`, si existe, es personal: no se versiona y no debe usarse para relajar las reglas de `deny`.
- Si en la carpeta del proyecto o más arriba existe un `CLAUDE.md` o un `CLAUDE.local.md`, Claude Code lee ese archivo y deja de cargar `AGENTS.md`. Quien necesite instrucciones personales debe empezar su `CLAUDE.local.md` con la línea `@AGENTS.md`.

## 3. `allow` · Sin consulta

| Grupo | Reglas | Por qué |
| :---- | :----- | :------ |
| Comandos del proyecto (HTML y Tailwind) | `Bash(pnpm install)`, `Bash(pnpm dev)`, `Bash(pnpm run dev)`, `Bash(pnpm build)`, `Bash(pnpm run build)`, `Bash(pnpm list *)`, `Bash(pnpm outdated)`, `Bash(pnpm view *)`, `Bash(pnpm --version)`, `Bash(node --version)`, `Bash(python -m http.server *)`, `Bash(py -m http.server *)`, `PowerShell(pnpm install)`, `PowerShell(pnpm run dev)`, `PowerShell(pnpm run build)`, `PowerShell(python -m http.server *)`, `PowerShell(py -m http.server *)` | Instalar lo que ya está en el archivo de bloqueo, compilar el CSS, consultar versiones y servir el sitio en local por HTTP (abrir los `.html` con `file://` bloquea los ES Modules). Se repiten con `PowerShell(...)` porque en Windows Claude Code puede usar PowerShell en vez de Bash. |
| Git | `Bash(git status)`, `Bash(git status *)`, `Bash(git diff)`, `Bash(git diff *)`, `Bash(git log *)`, `Bash(git show *)`, `Bash(git blame *)` | Leer el estado y el historial es necesario para entender el código y no cambia nada. |
| Sistema y servicios | `Bash(ls *)` | Listar carpetas no modifica el repositorio. |
| Sistema y servicios (HTML y Tailwind) | `mcp__playwright__browser_navigate`, `mcp__playwright__browser_navigate_back`, `mcp__playwright__browser_snapshot`, `mcp__playwright__browser_take_screenshot`, `mcp__playwright__browser_resize`, `mcp__playwright__browser_console_messages`, `mcp__playwright__browser_network_requests`, `mcp__playwright__browser_wait_for`, `mcp__playwright__browser_close` | Playwright MCP (RDA-008): solo las herramientas que observan el sitio (abrir una página, snapshot, captura, tamaño de ventana, consola, peticiones de red, esperar y cerrar). Las que interactúan con la página (clic, escribir, teclas, formularios, pestañas) no están en ninguna lista, así que Claude Code las confirma una a una. |
| Edición (HTML y Tailwind) | `Edit(/*.html)`, `Edit(/static/js/**)`, `Edit(/static/css/input/**)`, `Edit(/static/img/**)` | Las páginas `*.html` de la raíz y `static/` (JavaScript, CSS de entrada e imágenes) son las carpetas de trabajo del sitio. |
| Edición (documentos de planificación) | `Edit(/_planificacion/00_producto/producto.md)`, `Edit(/_planificacion/00_producto/registro-pendientes.md)`, `Edit(/_planificacion/00_producto/registro-archivo.md)`, `Edit(/_planificacion/00_producto/decisiones.md)`, `Edit(/_planificacion/00_producto/propuestas-documentos-protegidos.md)`, `Edit(/_planificacion/00_producto/auditoria-tecnica.md)`, `Edit(/_planificacion/00_producto/auditorias/auditoria-*.md)`, `Edit(/_planificacion/00_producto/linea-base-produccion.md)`, `Edit(/_planificacion/10_epicas/epica-*/definicion-epica-*.md)`, `Edit(/_planificacion/10_epicas/epica-*/iteracion-*.md)`, `Edit(/_planificacion/10_epicas/epica-*/bitacoras/bitacora-*.md)` | Solo los documentos vivos de `hooks/documentos-permitidos.md`, sin los de su sección «Protegidos». Un archivo con otro nombre no se crea en silencio: Claude Code pregunta, y además el hook `restringir-documentos.sh` lo bloquea. |
| Web (HTML y Tailwind) | `WebFetch(domain:tailwindcss.com)`, `WebFetch(domain:v3.tailwindcss.com)`, `WebFetch(domain:developer.mozilla.org)`, `WebFetch(domain:developers.cloudflare.com)`, `WebFetch(domain:playwright.dev)` | Documentación oficial del stack, del hosting y de Playwright, de solo lectura. |

## 4. `ask` · Requiere consulta

| Grupo | Reglas | Por qué |
| :---- | :----- | :------ |
| Comandos del proyecto (HTML y Tailwind) | `Bash(pnpm add *)`, `Bash(pnpm remove *)`, `Bash(pnpm update *)`, `Bash(pnpm up *)`, `Bash(pnpm dlx *)`, `Bash(pnpm approve-builds *)`, `Bash(npx *)`, `PowerShell(pnpm add *)`, `PowerShell(pnpm remove *)`, `PowerShell(pnpm update *)`, `PowerShell(pnpm dlx *)`, `PowerShell(npx *)` | Agregar, quitar o actualizar dependencias cambia el archivo de bloqueo y el peso del sitio; `pnpm dlx` y `npx` ejecutan paquetes descargados en el momento (por ejemplo, Lighthouse para la línea base). |
| Git | `Bash(git branch)`, `Bash(git branch *)`, `Bash(git checkout *)`, `Bash(git switch *)`, `Bash(git stash *)`, `Bash(git add *)`, `Bash(git restore *)`, `Bash(git fetch *)` | Crear o cambiar de rama, preparar cambios o descartarlos los aprueba el desarrollador: las ramas siguen la convención del proyecto y `checkout` o `restore` pueden perder trabajo sin guardar. |
| Sistema y servicios | `Bash(rm *)`, `Bash(mv *)` | Mover o borrar archivos requiere aprobación porque puede romper referencias o perder trabajo. |
| Edición | `Edit(/.gitignore)`, `Edit(/.gitattributes)`, `Edit(/.env.example)` | `.gitignore`, `.gitattributes` y `.env.example` se versionan y afectan a todo el equipo. `.env.example` no lleva secretos reales, por eso se puede leer y editar con consulta. |
| Edición (HTML y Tailwind) | `Edit(/package.json)`, `Edit(/tailwind.config.js)`, `Edit(/postcss.config.js)`, `Edit(/.mcp.json)`, `Edit(/.nvmrc)`, `Edit(/wrangler.toml)`, `Edit(/wrangler.json)`, `Edit(/wrangler.jsonc)`, `Edit(/_headers)`, `Edit(/_redirects)` | Archivos de configuración: un error en `package.json`, `tailwind.config.js` o `postcss.config.js` rompe la compilación (con `module.exports` Tailwind compila sin utilidades); `.mcp.json` define qué puede hacer el navegador del agente, y los archivos de Cloudflare (`wrangler.*`, `_headers`, `_redirects`) cambian cómo se publica el sitio. |

## 5. `deny` · Prohibido

| Grupo | Reglas | Por qué |
| :---- | :----- | :------ |
| Comandos del proyecto (HTML y Tailwind) | `Bash(npm install *)`, `Bash(npm i *)`, `Bash(npm publish *)`, `Bash(yarn *)`, `Bash(pnpm publish *)`, `Bash(pnpm dlx wrangler *)`, `Bash(pnpm exec wrangler *)`, `Bash(npx wrangler *)`, `Bash(pnpm dlx vercel *)`, `Bash(npx vercel *)`, `Bash(pnpm dlx netlify-cli *)`, `Bash(npx netlify-cli *)`, `PowerShell(npm install *)`, `PowerShell(npm i *)`, `PowerShell(yarn *)`, `PowerShell(wrangler *)`, `PowerShell(pnpm dlx wrangler *)`, `PowerShell(pnpm exec wrangler *)`, `PowerShell(npx wrangler *)` | El único gestor es PNPM: `npm` y `yarn` generan otro archivo de bloqueo. Publicar paquetes y las CLI de hosting, también vía `pnpm dlx`, `pnpm exec`, `npx` o PowerShell, quedan fuera del alcance del agente: nunca despliega. |
| Git | `Bash(git commit)`, `Bash(git commit *)`, `Bash(git push)`, `Bash(git push *)`, `Bash(git merge)`, `Bash(git merge *)`, `Bash(git pull)`, `Bash(git pull *)`, `Bash(git rebase *)`, `Bash(git cherry-pick *)`, `Bash(git revert *)`, `Bash(git reset *)`, `Bash(git tag *)`, `Bash(git clean *)`, `Bash(git remote *)`, `Bash(git config *)`, `Bash(git apply *)`, `Bash(git update-index *)`, `Bash(git filter-branch *)`, `Bash(git filter-repo *)`, `Bash(git branch -d *)`, `Bash(git branch -D *)`, `Bash(git branch --delete *)`, `Bash(git -C *)`, `Bash(gh pr merge *)`, `Bash(gh repo *)`, `Bash(gh release *)`, `PowerShell(git commit *)`, `PowerShell(git push *)`, `PowerShell(git merge *)`, `PowerShell(git pull *)`, `PowerShell(git rebase *)`, `PowerShell(git cherry-pick *)`, `PowerShell(git revert *)`, `PowerShell(git reset *)`, `PowerShell(git tag *)`, `PowerShell(git clean *)`, `PowerShell(git apply *)`, `PowerShell(git filter-branch *)`, `PowerShell(git filter-repo *)` | Publicar, fusionar, etiquetar o reescribir el historial lo hace solo el desarrollador. Las reglas con `PowerShell(...)` repiten las de Git porque en Windows Claude Code puede usar PowerShell en vez de Bash. `git -C` se bloquea porque permite ejecutar Git en otra carpeta y saltarse estas reglas; `gh` repite las mismas operaciones desde la CLI de GitHub. |
| Sistema y servicios | `Bash(sudo *)`, `Bash(rm -rf *)`, `Bash(wrangler *)`, `Bash(vercel *)`, `Bash(netlify *)`, `Bash(railway *)`, `Bash(flyctl *)`, `Bash(heroku *)`, `Bash(gcloud *)`, `Bash(aws *)`, `Bash(az *)`, `Bash(docker push *)`, `Bash(kubectl *)` | `sudo`, el borrado recursivo y las herramientas de hosting y nube tocan el sistema o producción: el agente nunca despliega. |
| Sistema y servicios (HTML y Tailwind) | `mcp__playwright__browser_evaluate`, `mcp__playwright__browser_run_code`, `mcp__playwright__browser_file_upload`, `mcp__playwright__browser_install` | Playwright MCP (RDA-008): ejecutar JavaScript o código de Playwright en la página, subir archivos locales a un sitio e instalar navegadores. Son las vías por las que una página con instrucciones maliciosas podría ejecutar código o sacar archivos del equipo. El filtro `--allowed-origins` de `.mcp.json` no es una frontera de seguridad: la protección son estas reglas. |
| Edición | `Edit(/.git/**)`, `Edit(**/.env)`, `Edit(**/.env.local)`, `Edit(**/.env.*.local)`, `Edit(**/.env.development)`, `Edit(**/.env.production)`, `Edit(**/.env.staging)`, `Edit(**/.env.test)`, `Edit(**/.dev.vars)`, `Edit(**/.env.prod)`, `Edit(**/.env.dev)`, `Edit(**/.env.preview)` | `.git/` lo mantiene el desarrollador. Los archivos de secretos (`.env` y sus variantes, `.dev.vars`) nunca se editan; el hook `proteger-secretos.sh` cubre el resto de los nombres. Las reglas de los documentos protegidos no están aquí: `preparar_claude.py` las genera desde la sección «Protegidos» de `hooks/documentos-permitidos.md` (ver «Edición (documentos protegidos)»). |
| Edición (HTML y Tailwind) | `Edit(/static/css/output/**)`, `Edit(/pnpm-lock.yaml)` | `static/css/output/tailwind.css` lo genera `pnpm run build` y `pnpm-lock.yaml` lo escribe pnpm: editarlos a mano deja el repositorio desalineado con su fuente. |
| Edición (documentos protegidos) | `Edit(/AGENTS.md)`, `Edit(/DESIGN.md)`, `Edit(/README.md)`, `Edit(/CLAUDE.md)`, `Edit(/CLAUDE.local.md)`, `Edit(/_planificacion/README.md)`, `Edit(/_planificacion/plantillas/**)`, `Edit(/_planificacion/00_producto/reglas-de-negocio.md)`, `Edit(/.claude/**)` | Salen de la sección «Protegidos» de `hooks/documentos-permitidos.md`: ningún agente los edita, borra, mueve ni renombra. Esta regla cubre las herramientas de archivos de Claude Code; el hook `proteger-documentos.sh` cubre además los comandos de Bash y PowerShell que escriben, borran o mueven esos archivos. `CLAUDE.md` y `CLAUDE.local.md` no se crean porque harían que Claude Code dejara de leer `AGENTS.md`. |
| Lectura | `Read(**/.env)`, `Read(**/.env.local)`, `Read(**/.env.*.local)`, `Read(**/.env.development)`, `Read(**/.env.production)`, `Read(**/.env.staging)`, `Read(**/.env.test)`, `Read(**/.dev.vars)`, `Read(**/*.pem)`, `Read(**/id_rsa*)`, `Read(**/id_ed25519*)`, `Read(**/.env.prod)`, `Read(**/.env.dev)`, `Read(**/.env.preview)`, `Read(**/.envrc)`, `Read(**/*.key)`, `Read(**/*.p12)`, `Read(**/*.pfx)`, `Read(**/*.jks)`, `Read(**/*.keystore)`, `Read(**/*.ppk)`, `Read(**/id_ecdsa*)`, `Read(**/id_dsa*)`, `Read(**/credentials.json)`, `Read(**/secrets.json)`, `Read(**/secrets.yml)`, `Read(**/secrets.yaml)`, `Read(**/secrets.toml)`, `Read(**/service-account*.json)`, `Read(**/*.tfvars)`, `Read(**/terraform.tfstate*)`, `Read(**/.npmrc)`, `Read(**/.pypirc)`, `Read(**/.netrc)`, `Read(**/.pgpass)`, `Read(**/.git-credentials)`, `Read(**/.htpasswd)`, `Read(~/.ssh/**)`, `Read(~/.aws/**)`, `Read(~/.gnupg/**)`, `Read(~/.kube/**)`, `Read(~/.config/gcloud/**)`, `Read(~/.azure/**)`, `Read(~/.docker/config.json)` | Los archivos de secretos, las llaves privadas y las carpetas de credenciales del usuario (`~/.ssh`, `~/.aws`, `~/.kube`…) no se leen. Se enumeran las variantes de `.env` en vez de usar `.env.*` para que `.env.example`, que se versiona sin secretos, siga legible. Estas reglas cubren las herramientas de Claude Code (Read, Grep, Glob) y no los comandos de Bash, que sí revisa el hook `proteger-secretos.sh` (con las variantes de `.env` que no están en esta lista). Ninguna de las dos capas ve lo que abre por dentro un programa (un script que carga `.env`): esa parte la cubren las reglas de `AGENTS.md` y la revisión del desarrollador. |

## 6. Hooks

Los tres hooks son scripts de shell POSIX sin dependencias. Corren con `sh` en macOS y Linux, y con Git Bash en Windows (Git para Windows lo instala y Claude Code lo usa para ejecutar los hooks). Responden con código 2 para bloquear, y el motivo le llega al agente; con código 0 no objetan nada. **Fallan cerrados:** si algo inesperado ocurre dentro del script, bloquean la acción.

| Hook | Qué revisa | Qué bloquea |
| :--- | :--------- | :---------- |
| `proteger-secretos.sh` | Herramientas de lectura, edición y búsqueda, y comandos de Bash o PowerShell | Cualquier acceso a `.env` y sus variantes, `.dev.vars`, llaves privadas y certificados, archivos de credenciales (`credentials.json`, `.npmrc`, `.netrc`, `*.tfvars`, `terraform.tfstate`…) y carpetas como `~/.ssh` o `~/.aws`. También detecta el nombre partido con comillas (`.e""nv`) o con prefijo (`git show HEAD:.env`), los comodines que podrían calzar (`.env*`, `.*`, `*.pem`), los volcados del entorno (`env`, `printenv`, `export -p`, `Get-ChildItem Env:`, `echo $API_KEY`) y los comandos que recorren toda la raíz sin nombrar el secreto (`grep -r` sin carpeta o sobre `.`, `rg --hidden`, `find . -exec cat`, `cp -r .`, `tar`/`zip` de `.`, `Get-ChildItem -Recurse \| Select-String`). `.env.example`, `.env.sample`, `.env.template` y `.env.dist` se pueden leer porque se versionan sin secretos. |
| `restringir-documentos.sh` | La herramienta de escritura y los comandos que escriben archivos | La **creación** de un `.md` en las zonas de documentación que no calza con ningún patrón de `documentos-permitidos.md`. Editar un archivo que ya existe siempre se permite (los protegidos los cubre el hook siguiente). |
| `proteger-documentos.sh` | La herramienta de escritura y los comandos de Bash o PowerShell que escriben, borran, mueven o renombran archivos | Cualquier cambio a un archivo o carpeta de la sección «Protegidos» de `documentos-permitidos.md` (`AGENTS.md`, `DESIGN.md`, `README.md`, `_planificacion/README.md`, `_planificacion/plantillas/`, `reglas-de-negocio.md`, `.claude/`…): redirecciones, `tee`, `sed -i`, `rm`, `mv`, `cp` hacia el archivo, `touch`, `Remove-Item`, `Set-Content`, `git rm`… No distingue mayúsculas de minúsculas y sigue los `cd` simples. Se suma a las reglas `deny` de `settings.json`, que solo cubren las herramientas de archivos. |

**Prueba rápida** desde la raíz del repositorio (en Windows, desde Git Bash). La primera debe responder `2` y la segunda `0`:

```bash
printf '%s' '{"tool_name":"Read","tool_input":{"file_path":".env"}}' | sh .claude/hooks/proteger-secretos.sh; echo $?
printf '%s' '{"tool_name":"Read","tool_input":{"file_path":".env.example"}}' | sh .claude/hooks/proteger-secretos.sh; echo $?
```

**Versión de los hooks y cómo actualizarlos:** cada hook declara su versión en la segunda línea (`# versión: N`). Cuando la skill publique una versión nueva, `preparar_claude.py --simular` te mostrará la diferencia y `--actualizar` reemplazará solo los hooks que sigan tal como los generó una versión anterior de la skill. Si editaste un hook, no lo toca: te lo informa («CONSERVADO») y tú decides cómo combinar tus cambios con la versión nueva. Para dejar tus ajustes fuera de ese riesgo, no edites el hook: agrega tus rutas en `documentos-permitidos.md`.

**Aprobar un documento nuevo:** agrega su patrón a `hooks/documentos-permitidos.md` y a la tabla «Documentos permitidos» de `AGENTS.md`. Si el documento vive en `_planificacion/` y quieres que el agente lo edite sin consulta, agrega también su regla `Edit(...)` en `allow`.

**Proteger un documento más:** agrega su ruta a la sección «Protegidos» de `hooks/documentos-permitidos.md` (una carpeta termina en `/`) y ejecuta `preparar_claude.py --actualizar`: la regla `Edit(...)` de `deny` se genera desde esa sección, y el hook `proteger-documentos.sh` la lee directamente. El validador marca como error un documento protegido sin su regla `deny`. No lo agregues a la tabla «Documentos permitidos» sin comprobar que no quede también en `allow`: `deny` gana, pero el script `preparar_claude.py` se detiene ante ese conflicto.

**Prueba del hook de protección** (debe responder `2`):

```bash
printf '%s' '{"tool_name":"Bash","tool_input":{"command":"echo x >> AGENTS.md"}}' | sh .claude/hooks/proteger-documentos.sh; echo $?
```

## 7. Comandos

| Comando | Qué hace | Flujo completo |
| :------ | :------- | :------------- |
| `/siguiente-epica [XX]` | Cierra la épica con su bitácora de cierre, revisa como experto en el stack y propone las iteraciones de la siguiente. | `_planificacion/README.md`, sección 4.4 |
| `/iteracion XX-YY` | Ejecuta una iteración completa: preparada, implementación, verificación medida, bitácora y registro. | `AGENTS.md`, «Flujo de trabajo por iteración» |
| `/auditar-epica XX` | Audita una épica antes de cerrarla, en una sesión nueva, y registra los hallazgos. | `_planificacion/README.md`, sección 4.6 |

## 8. Límites de la protección

- **Las reglas `Read` y `Edit` solo gobiernan las herramientas de archivos de Claude Code.** No cubren un programa que abre el archivo por dentro (un script de Python, un servidor de desarrollo que carga `.env`). Los hooks revisan el texto de los comandos, pero no pueden ver qué hace un programa al ejecutarse: un script de Python o de Node guardado en un archivo, o una ruta armada con variables, puede escribir un documento protegido sin que `proteger-documentos.sh` lo note. La última red es `git diff` antes de cada commit, y el sandbox del sistema operativo si el desarrollador lo activa.
- **Búsquedas y copias desde la raíz.** `proteger-secretos.sh` bloquea con un mensaje claro las que recorren toda la raíz y llegarían a `.env` sin nombrarlo: `grep -r` sin carpeta o sobre `.`, `rg`/`ag` con `--hidden` o `--no-ignore`, `find .` con `-exec cat` o `xargs`, y `cp`, `rsync`, `tar` o `zip` de `.`. La salida es acotar: una carpeta (`grep -rn foo src`), un tipo de archivo (`--include='*.ts'`, `rg -g '*.ts'`) o `git grep`, que solo mira archivos versionados. Aun así, `.env` y sus variantes deben estar en `.gitignore`: `rg` y la herramienta de búsqueda de Claude Code respetan ese archivo.
- **Lo que el hook no ve.** Un programa que arma el nombre con variables (`cat $(printf ".en%s" v)`), lo codifica (base64) o lee `.env` por dentro, y `echo $X` de una variable con un nombre que no parece sensible. También puede bloquear de más una palabra que termina en `.key` o `.pem` aunque sea código (`item.key`): si pasa, reformula la búsqueda o pídele el dato al desarrollador.
- **Sin shell, sin hooks.** Si la máquina no tiene `sh` ni Git Bash, los hooks no se ejecutan y solo quedan los permisos de `settings.json`. Con Git para Windows instalado, que el flujo de trabajo ya exige, esto no ocurre.
- **Sin sandbox en Windows nativo.** El sandbox de Claude Code, que limitaría a nivel de sistema los archivos que leen los comandos, no existe en Windows nativo: ahí las barreras son los permisos, los hooks y la revisión del desarrollador.
- **Otros agentes.** Codex, Antigravity u otros no leen esta carpeta. Para ellos valen las reglas de `AGENTS.md`, y el comando `/auditar-epica` detecta después los documentos que no debieran existir.
