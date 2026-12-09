#!/bin/sh
# versión: 1
# proteger-secretos.sh · Hook PreToolUse de Claude Code.
#
# Impide que el agente lea, busque, copie o edite archivos con secretos (.env y sus variantes,
# .dev.vars, llaves privadas, certificados, archivos de credenciales y carpetas como ~/.ssh),
# tanto con las herramientas de archivos como con comandos de Bash o PowerShell.
#
# - Escrito en shell POSIX, sin dependencias: corre con sh en macOS y Linux, y con Git Bash
#   en Windows (Git para Windows lo instala y Claude Code lo usa para los hooks).
# - Falla cerrado: si algo inesperado ocurre dentro del script, bloquea la acción.
# - Código 2 = bloquear (el mensaje de stderr le llega al agente). Código 0 = sin objeción.
# - Archivos de ejemplo que se versionan sin secretos y sí se pueden leer:
#   .env.example, .env.sample, .env.template, .env.dist.
#
# Qué revisa en un comando de Bash o PowerShell:
#   1. Cada palabra: nombre de archivo secreto, ruta secreta (~/.ssh, /proc/*/environ…) o un
#      comodín que podría calzar con uno (.env*, .*, *.pem, id_*). También cuando el nombre
#      va partido con comillas (.e""nv), con prefijo @ o : (git show HEAD:.env) o entre llaves.
#   2. Volcados del entorno: env, printenv, export -p, set, Get-ChildItem Env:, y echo o printf
#      de variables con nombre sensible ($API_KEY, $env:DB_PASSWORD…).
#   3. Operaciones que recorren toda la raíz y llegarían a los secretos sin nombrarlos:
#      grep -r sin carpeta o sobre «.», rg/ag con --hidden o --no-ignore, find con -exec cat,
#      cp/rsync/tar/zip de «.», Get-ChildItem -Recurse con Select-String.
#      Se resuelven acotando la carpeta (src/) o el tipo de archivo (--include, -g).
#
# Límites conocidos (los cubren las reglas deny de .claude/settings.json y AGENTS.md):
# no ve qué abre por dentro un programa (un script de Python que carga .env), ni nombres
# armados con variables o codificados (base64, $(printf …)), ni `echo $X` de variables con
# nombres no sensibles. Tampoco entiende alias ni funciones definidas en el mismo comando.

bloquear() {
  printf '%s\n' "Bloqueado por proteger-secretos.sh: $1. Los archivos con secretos no se leen, no se buscan ni se editan (AGENTS.md, «Límites de actuación»). Si necesitas un valor, usa un marcador PENDIENTE_DESARROLLADOR y pídeselo al desarrollador sin que lo pegue en el chat." >&2
  exit 2
}

bloquear_amplio() {
  printf '%s\n' "Bloqueado por proteger-secretos.sh: $1. Ese comando recorre la raíz del proyecto y alcanzaría archivos con secretos (.env, llaves, credenciales). Acótalo a la carpeta que necesitas (por ejemplo src/), filtra por tipo de archivo (--include='*.ts' con grep, -g '*.ts' con rg) o usa git grep, que solo mira archivos versionados. Si necesitas un valor secreto, pídeselo al desarrollador sin que lo pegue en el chat." >&2
  exit 2
}

# Valor de texto de un campo del JSON de entrada (sin jq). Los saltos de línea del comando
# (\n en el JSON) pasan a ser « ; » para que cada línea se revise como un comando aparte.
campo() {
  printf '%s' "$entrada" |
    sed -n -E "s/.*\"$1\"[[:space:]]*:[[:space:]]*\"(([^\"\\\\]|\\\\.)*)\".*/\\1/p" |
    sed -e 's/\\"/"/g' -e 's#\\/#/#g' -e 's#\\\\#/#g' -e 's/\\n/ ; /g' -e 's/\\[rt]/ /g'
}

# ¿El nombre corresponde a un archivo con secretos? El segundo argumento, «palabra», indica
# que viene de un comando: ahí no se usa *.env, que calzaría con código como process.env.
es_secreto() {
  nombre=$(printf '%s' "$1" | tr '\\' '/' | sed -e 's#/*$##' -e 's#.*/##' | tr 'A-Z' 'a-z')
  case "$nombre" in
    .env.example*|.env.sample*|.env.template*|.env.dist*|.env-example*|.env_example*) return 1 ;;
    .env|.env.*|.env~|.env#|.env-*|.env_*|.envrc|.env\**|.dev.vars|.dev.vars.*) return 0 ;;
    *.env) [ "$2" = palabra ] && return 1; return 0 ;;
    ?*.pem|?*.key|*.p12|*.pfx|*.jks|*.keystore|*.ppk|*.kdbx) return 0 ;;
    id_rsa|id_rsa.*|id_ed25519|id_ed25519.*|id_ecdsa|id_ecdsa.*|id_dsa|id_dsa.*) return 0 ;;
    credentials.json|secrets.json|secrets.yml|secrets.yaml|secrets.toml) return 0 ;;
    *.tfvars|*.tfvars.json|terraform.tfstate|terraform.tfstate.*) return 0 ;;
    .npmrc|.pypirc|.netrc|_netrc|.pgpass|.git-credentials|.htpasswd|.dockercfg|.s3cfg|.boto) return 0 ;;
    .vault_pass|.vault-pass|kubeconfig|*.kubeconfig) return 0 ;;
    service-account*.json|serviceaccount*.json|*-adminsdk-*.json|gcloud-service-key.json) return 0 ;;
  esac
  return 1
}

# ¿Es una carpeta o ruta donde viven credenciales del usuario?
es_ruta_secreta() {
  ruta=$(printf '%s' "$1" | tr '\\' '/' | sed -e 's#/*$##' | tr 'A-Z' 'a-z')
  case "$ruta" in
    .ssh|.ssh/*|*/.ssh|*/.ssh/*|.aws|.aws/*|*/.aws|*/.aws/*) return 0 ;;
    .gnupg|.gnupg/*|*/.gnupg|*/.gnupg/*|.azure|.azure/*|*/.azure|*/.azure/*) return 0 ;;
    .kube|.kube/*|*/.kube|*/.kube/*|.docker/config.json|*/.docker/config.json) return 0 ;;
    */.config/gcloud|*/.config/gcloud/*|/proc/*/environ|/proc/self/environ) return 0 ;;
  esac
  return 1
}

# ¿El comodín podría calzar con un archivo de secretos? Los archivos ocultos solo calzan con
# comodines que empiezan con punto (como hace el shell). Los demás exigen 3 caracteres fijos,
# para que `*` o `*.json` no bloqueen comandos normales.
es_comodin_secreto() {
  nombre=$(printf '%s' "$1" | tr '\\' '/' | sed -e 's#/*$##' -e 's#.*/##' | tr 'A-Z' 'a-z')
  case "$nombre" in
    *[*?[]*) ;;
    *) return 1 ;;
  esac
  case "$nombre" in
    .*)
      for candidato in .env .env.local .env.production .envrc .dev.vars .npmrc .netrc .pgpass; do
        case "$candidato" in
          $nombre) return 0 ;;
        esac
      done
      ;;
    *)
      fijos=$(printf '%s' "$nombre" | tr -d '*?[]!^')
      [ "${#fijos}" -ge 3 ] || return 1
      for candidato in x.pem x.key x.p12 x.pfx x.jks id_rsa id_ed25519 id_ecdsa x.tfvars terraform.tfstate; do
        case "$candidato" in
          $nombre) return 0 ;;
        esac
      done
      ;;
  esac
  return 1
}

revisar_ruta() {
  [ -n "$1" ] || return 0
  if es_secreto "$1"; then bloquear "«$1» contiene o puede contener secretos"; fi
  if es_ruta_secreta "$1"; then bloquear "«$1» es una ruta con credenciales"; fi
  return 0
}

# Revisa cada palabra de un comando o de un patrón de búsqueda. Lo hace dos veces: separando
# por las comillas (cat ".env") y quitándolas (cat .e""nv).
revisar_palabras() {
  for modo in separa une; do
    if [ "$modo" = separa ]; then
      texto=$(printf '%s' "$1" | tr "\"'=<>|;&(),@:{}\`" '                ')
    else
      texto=$(printf '%s' "$1" | tr -d "\"'" | tr "=<>|;&(),@:{}\`" '              ')
    fi
    for palabra in $texto; do
      if es_secreto "$palabra" palabra || es_comodin_secreto "$palabra" || es_ruta_secreta "$palabra"; then
        bloquear "el comando o la búsqueda toca «$palabra»"
      fi
    done
  done
  return 0
}

# ¿La palabra apunta a la raíz del proyecto, al directorio actual, a un padre o al home?
es_raiz() {
  case "$1" in
    ''|-*) return 1 ;;
    '~'|'~/'|'$HOME'|'$HOME/'|'$PWD'|'$PWD/'|'$OLDPWD'|'$CLAUDE_PROJECT_DIR'|'$CLAUDE_PROJECT_DIR/') return 0 ;;
  esac
  resto=$(printf '%s' "$1" | tr -d './\\')
  [ -z "$resto" ] && return 0
  # En PowerShell, `*` y `.\*` sí incluyen los archivos que empiezan con punto.
  if [ "$ps_modo" = 1 ]; then
    case "$1" in
      '*'|./'*'|.\\'*'|../'*'|..\\'*') return 0 ;;
    esac
  fi
  if [ -n "${CLAUDE_PROJECT_DIR:-}" ]; then
    destino=${1%/}
    [ "$destino" = "${CLAUDE_PROJECT_DIR%/}" ] && return 0
  fi
  return 1
}

# ¿Es una variable con nombre sensible? (se compara en mayúsculas)
es_variable_sensible() {
  mayusculas=$(printf '%s' "$1" | tr 'a-z' 'A-Z')
  case "$mayusculas" in
    *SECRET*|*TOKEN*|*PASSWORD*|*PASSWD*|*PRIVATE*|*CREDENTIAL*|*APIKEY*|*API_KEY*|*ACCESS_KEY*|*AUTH_KEY*) return 0 ;;
  esac
  return 1
}

# Variables que un echo o printf dejaría a la vista: $NAME, ${NAME}, $env:NAME.
revisar_variables() {
  for token in $(printf '%s' "$1" | tr -d '{}' | tr -c 'A-Za-z0-9_$:' ' '); do
    case "$token" in
      \$*)
        nombre=${token#\$}
        nombre=${nombre#[eE][nN][vV]:}
        if [ -n "$nombre" ] && es_variable_sensible "$nombre"; then
          bloquear "el comando muestra la variable sensible «$nombre»"
        fi
        ;;
    esac
  done
  return 0
}

# Analiza las palabras de un buscador (grep, rg, ag…): $1 = grep o rg; el resto, sus palabras.
# Bloquea si recorre la raíz (o no recibe carpeta) de una forma que llegaría a los secretos.
revisar_buscador() {
  tipo=$1
  shift
  recursivo=0; amplio=0; filtro=0; patron_en_opcion=0; patron_visto=0
  operandos=0; raiz=0; salta=0; evalua_glob=0
  for w in "$@"; do
    if [ "$evalua_glob" = 1 ]; then
      evalua_glob=0
      case "$w" in '!'*) ;; *) filtro=1 ;; esac
      continue
    fi
    if [ "$salta" = 1 ]; then salta=0; continue; fi
    case "$w" in
      --recursive|--dereference-recursive) recursivo=1 ;;
      --include|--include-dir) filtro=1; salta=1 ;;
      --regexp|--file) patron_en_opcion=1; salta=1 ;;
      --glob|--iglob) evalua_glob=1 ;;
      --type|--type-not) filtro=1; salta=1 ;;
      --exclude|--exclude-dir|--exclude-from|--max-count|--context|--after-context|--before-context|--directories|--devices|--threads|--max-filesize|--replace|--ignore-file|--sort|--sortr|--color|--colors|--encoding) salta=1 ;;
      --hidden|--unrestricted|--no-ignore|--no-ignore-vcs|--no-ignore-dot|--no-ignore-parent|--no-ignore-global|--no-ignore-exclude|--search-hidden) amplio=1 ;;
      -.) amplio=1 ;;
      --*) ;;
      -*)
        grupo=${w#-}
        case "$tipo" in
          grep)
            case "$grupo" in *[rR]*) recursivo=1 ;; esac
            case "$grupo" in *[ef]) patron_en_opcion=1; salta=1 ;; *[ABCmdD]) salta=1 ;; esac
            ;;
          *)
            case "$grupo" in *u*) amplio=1 ;; esac
            case "$grupo" in *e|*f) patron_en_opcion=1; salta=1 ;; *[ABCmMjrE]) salta=1 ;; *g) evalua_glob=1 ;; *t) filtro=1; salta=1 ;; *T) salta=1 ;; esac
            ;;
        esac
        ;;
      *)
        if [ "$patron_en_opcion" = 0 ] && [ "$patron_visto" = 0 ]; then
          patron_visto=1
        else
          operandos=$((operandos + 1))
          if es_raiz "$w"; then raiz=1; fi
        fi
        ;;
    esac
  done
  if [ "$filtro" = 1 ]; then return 0; fi
  if [ "$tipo" = grep ]; then
    if [ "$recursivo" = 1 ] && { [ "$raiz" = 1 ] || [ "$operandos" = 0 ]; }; then
      bloquear_amplio "grep recursivo sobre toda la raíz"
    fi
  elif [ "$amplio" = 1 ] && { [ "$raiz" = 1 ] || [ "$operandos" = 0 ]; }; then
    bloquear_amplio "la búsqueda incluye archivos ocultos o ignorados de toda la raíz"
  fi
  return 0
}

# find: bloquea -exec/xargs con un lector sobre la raíz, salvo que filtre por nombre.
revisar_find() {
  raiz=0; filtro=0; lector=0; siguiente_es_comando=0
  for w in "$@"; do
    if [ "$siguiente_es_comando" = 1 ]; then
      siguiente_es_comando=0
      case "$w" in
        cat|grep|egrep|fgrep|head|tail|less|more|strings|sed|awk|cp|mv|tar|zip|base64|xxd|od|rg|sh|bash) lector=1 ;;
      esac
      continue
    fi
    case "$w" in
      -exec|-execdir|-ok|-okdir) siguiente_es_comando=1 ;;
      -name|-iname|-path|-ipath|-regex|-iregex|-wholename) filtro=1 ;;
      *) if es_raiz "$w"; then raiz=1; fi ;;
    esac
  done
  if [ "$filtro" = 0 ] && [ "$raiz" = 1 ]; then
    if [ "$lector" = 1 ] || [ "$hay_xargs_lector" = 1 ]; then
      bloquear_amplio "find sobre toda la raíz que lee los archivos que encuentra"
    fi
  fi
  return 0
}

# cp, rsync, tar, zip…: bloquea si la raíz entera es la fuente de la copia o del archivo.
# En cp y rsync la última palabra es el destino (copiar algo a «.» es inofensivo); en tar y
# zip cualquier raíz es una fuente.
revisar_copia() {
  tipo=$1
  shift
  total=0; primera_raiz=0; crea=0; salta=0; primero=1
  for w in "$@"; do
    if [ "$salta" = 1 ]; then salta=0; continue; fi
    case "$w" in
      -C|--directory) salta=1; continue ;;
      --create) crea=1; continue ;;
      -*)
        if [ "$tipo" = tar ]; then
          case "${w#-}" in *[!a-zA-Z]*) ;; *c*) crea=1 ;; esac
        fi
        continue
        ;;
    esac
    if [ "$tipo" = tar ] && [ "$primero" = 1 ]; then
      primero=0
      case "$w" in
        *[!a-zA-Z]*) ;;
        *c*) crea=1; continue ;;
        *) continue ;;
      esac
    fi
    primero=0
    total=$((total + 1))
    if [ "$primera_raiz" = 0 ] && es_raiz "$w"; then primera_raiz=$total; fi
  done
  [ "$primera_raiz" -gt 0 ] || return 0
  case "$tipo" in
    cp)
      if [ "$primera_raiz" -lt "$total" ]; then bloquear_amplio "copia de toda la raíz del proyecto"; fi
      ;;
    tar)
      if [ "$crea" = 1 ]; then bloquear_amplio "archivado de toda la raíz del proyecto"; fi
      ;;
    zip) bloquear_amplio "archivado de toda la raíz del proyecto" ;;
  esac
  return 0
}

# Revisa un segmento del comando (lo que va entre ; | & ` o paréntesis).
revisar_segmento() {
  segmento=$(printf '%s' "$1" | sed -E 's/[[:space:]]+$//' |
    sed -E 's/^[[:space:]]*(([A-Za-z_][A-Za-z0-9_]*=[^[:space:]]*|sudo|command|exec|nohup|time|nice|xargs)[[:space:]]+)+//')
  bruto=$segmento
  palabras=$(printf '%s' "$segmento" | tr -d '{}' | tr "\"'=<>,@:\`" '         ')
  set -- $palabras
  [ "$#" -gt 0 ] || return 0
  cmd=$(printf '%s' "$1" | tr 'A-Z' 'a-z')
  cmd=${cmd##*/}
  shift

  case "$cmd" in
    grep|egrep|fgrep|zgrep|rgrep) revisar_buscador grep "$@" ;;
    rg|ag|ugrep|ug) revisar_buscador rg "$@" ;;
    find) revisar_find "$@" ;;
    cp|rsync|scp|ditto|xcopy|robocopy) revisar_copia cp "$@" ;;
    copy-item|copy) ps_modo=1; revisar_copia cp "$@"; ps_modo=0 ;;
    tar|bsdtar) revisar_copia tar "$@" ;;
    zip|7z|7za|7zr|rar) revisar_copia zip "$@" ;;
    compress-archive) ps_modo=1; revisar_copia zip "$@"; ps_modo=0 ;;
    echo|printf|print|write-host|write-output) revisar_variables "$bruto" ;;
    printenv)
      if [ "$#" = 0 ]; then bloquear "printenv sin argumentos vuelca todas las variables de entorno"; fi
      for nombre in "$@"; do
        case "$nombre" in -*) continue ;; esac
        if es_variable_sensible "$nombre"; then bloquear "printenv muestra la variable sensible «$nombre»"; fi
      done
      ;;
    env)
      solo_opciones=1
      for w in "$@"; do case "$w" in -*) ;; *) solo_opciones=0 ;; esac; done
      if [ "$solo_opciones" = 1 ]; then bloquear "env sin comando vuelca todas las variables de entorno"; fi
      # env VAR=1 comando …: se revisa el comando que ejecuta
      revisar_segmento "$(printf '%s' "$bruto" | sed -E 's/^[[:space:]]*[^[:space:]]*env[[:space:]]+(-[^[:space:]]+[[:space:]]+)*//')"
      ;;
    export|declare|typeset)
      solo_opciones=1
      for w in "$@"; do case "$w" in -*) ;; *) solo_opciones=0 ;; esac; done
      if [ "$solo_opciones" = 1 ]; then bloquear "$cmd sin nombres vuelca todas las variables del entorno"; fi
      ;;
    set)
      if [ "$#" = 0 ]; then bloquear "set sin argumentos vuelca todas las variables del entorno"; fi
      ;;
    get-childitem|gci|dir|ls|get-item|gi)
      min_seg=$(printf '%s' "$bruto" | tr 'A-Z' 'a-z')
      for w in $min_seg; do
        case "$w" in
          env:|env:\*) bloquear "«$w» vuelca todas las variables de entorno" ;;
          env:?*)
            if es_variable_sensible "${w#env:}"; then bloquear "el comando muestra la variable sensible «${w#env:}»"; fi
            ;;
        esac
      done
      recurse=0; filtrado=0; ops=0; hay_raiz=0
      for w in "$@"; do
        opcion=$(printf '%s' "$w" | tr 'A-Z' 'a-z')
        case "$opcion" in
          -recurse|-r) recurse=1 ;;
          -include|-filter|-exclude) filtrado=1 ;;
          -*) ;;
          *) ops=$((ops + 1)); if es_raiz "$w"; then hay_raiz=1; fi ;;
        esac
      done
      if [ "$recurse" = 1 ] && [ "$filtrado" = 0 ] && { [ "$ops" = 0 ] || [ "$hay_raiz" = 1 ]; }; then
        ps_recursivo=1
      fi
      ;;
  esac
  return 0
}

# Revisa un comando de Bash o PowerShell completo.
revisar_comando() {
  revisar_palabras "$1"
  minusculas=$(printf '%s' "$1" | tr 'A-Z' 'a-z')
  case "$minusculas" in
    *getenvironmentvariables*) bloquear "[Environment]::GetEnvironmentVariables vuelca todas las variables de entorno" ;;
  esac
  hay_xargs_lector=0
  case "$minusculas" in
    *xargs*" cat"*|*xargs*" grep"*|*xargs*" head"*|*xargs*" tail"*|*xargs*" less"*|*xargs*" more"*|*xargs*" strings"*|*xargs*" sed"*|*xargs*" awk"*|*xargs*" tar"*|*xargs*" zip"*|*xargs*" base64"*) hay_xargs_lector=1 ;;
  esac
  ps_recursivo=0
  ps_modo=0
  ifs_original=$IFS
  IFS='
'
  segmentos=$(printf '%s' "$1" | tr ';|&`()' '\n\n\n\n\n\n')
  for segmento in $segmentos; do
    IFS=$ifs_original
    revisar_segmento "$segmento"
    IFS='
'
  done
  IFS=$ifs_original
  if [ "$ps_recursivo" = 1 ]; then
    case " $minusculas " in
      *" select-string "*|*" sls "*|*" get-content "*|*" compress-archive "*|*" copy-item "*)
        bloquear_amplio "Get-ChildItem -Recurse sobre toda la raíz leyendo o copiando lo que encuentra"
        ;;
    esac
  fi
  return 0
}

principal() {
  set -e
  set -f
  entrada=$(cat | tr '\r\n\t' '   ')
  herramienta=$(campo tool_name)
  case "$herramienta" in
    Read|Edit|Write|MultiEdit|NotebookEdit)
      revisar_ruta "$(campo file_path)"
      revisar_ruta "$(campo notebook_path)"
      ;;
    Grep|Glob)
      revisar_palabras "$(campo path) $(campo glob)"
      if [ "$herramienta" = "Glob" ]; then revisar_palabras "$(campo pattern)"; fi
      ;;
    Bash|PowerShell)
      revisar_comando "$(campo command)"
      ;;
  esac
  exit 0
}

( principal )
estado=$?
case "$estado" in
  0|2) exit "$estado" ;;
  *)
    printf '%s\n' "Bloqueado por proteger-secretos.sh: el hook falló de forma inesperada (código $estado) y, por seguridad, bloqueó la acción. Avísale al desarrollador." >&2
    exit 2
    ;;
esac
