#!/bin/sh
# versión: 1
# proteger-documentos.sh · Hook PreToolUse de Claude Code.
#
# Impide que el agente edite, borre, mueva o renombre los documentos protegidos: los que
# lista la sección «Protegidos» de .claude/hooks/documentos-permitidos.md (AGENTS.md,
# DESIGN.md, README.md, _planificacion/README.md, _planificacion/plantillas/, .claude/,
# reglas-de-negocio.md…). Es la segunda capa: la primera es el `deny` de edición de
# settings.json, que solo cubre las herramientas de archivos de Claude Code.
#
# - Revisa la herramienta de escritura y los comandos de Bash o PowerShell que escriben,
#   borran, mueven o renombran archivos (redirecciones, tee, sed -i, rm, mv, cp, touch,
#   Remove-Item, Set-Content, git rm…). Sigue los `cd` simples para resolver rutas relativas.
# - No distingue mayúsculas de minúsculas: en macOS y Windows `agents.md` es el mismo archivo.
# - Escrito en shell POSIX, sin dependencias. Falla cerrado: si algo inesperado ocurre,
#   bloquea la acción. Si falta la lista, usa la lista de respaldo de este archivo.
# - Código 2 = bloquear (el mensaje de stderr le llega al agente). Código 0 = sin objeción.
#
# Límite: no ve qué archivos escribe por dentro un programa en ejecución (un script de Python
# o de Node guardado en un archivo, un servidor de desarrollo). Eso lo cubren las reglas de
# AGENTS.md, el sandbox del sistema si el desarrollador lo activa, y la revisión de `git diff`.

LISTA_REL=".claude/hooks/documentos-permitidos.md"

# Respaldo si la lista no existe o su sección «Protegidos» está vacía.
RESPALDO="AGENTS.md DESIGN.md README.md CLAUDE.md CLAUDE.local.md _planificacion/README.md _planificacion/plantillas/ _planificacion/00_producto/reglas-de-negocio.md .claude/"

bloquear() {
  printf '%s\n' "Bloqueado por proteger-documentos.sh: $1. Los documentos protegidos no los edita, elimina, mueve ni renombra ningún agente (AGENTS.md, sección «Documentos protegidos»). Si crees que debe cambiar, registra la propuesta en _planificacion/00_producto/propuestas-documentos-protegidos.md (una regla de negocio nueva va sin número de ID); el desarrollador la aplica." >&2
  exit 2
}

campo() {
  printf '%s' "$entrada" |
    sed -n -E "s/.*\"$1\"[[:space:]]*:[[:space:]]*\"(([^\"\\\\]|\\\\.)*)\".*/\\1/p" |
    sed -e 's/\\"/"/g' -e 's#\\/#/#g' -e 's#\\\\#/#g'
}

minusculas() {
  printf '%s' "$1" | tr 'A-Z' 'a-z'
}

# Ruta con «/» y la unidad de Windows en forma /c/…
normalizar() {
  r=$(printf '%s' "$1" | tr '\\' '/')
  case "$r" in
    [A-Za-z]:/*)
      unidad=$(printf '%s' "$r" | cut -c1 | tr 'A-Z' 'a-z')
      r="/$unidad/$(printf '%s' "$r" | cut -c4-)"
      ;;
  esac
  printf '%s' "$r"
}

# Resuelve «.», «..» y barras repetidas de una ruta absoluta.
colapsar() {
  salida=""
  viejo=$IFS
  IFS=/
  set -- $1
  IFS=$viejo
  for seg in "$@"; do
    case "$seg" in
      ""|.) ;;
      ..) salida=${salida%/*} ;;
      *) salida="$salida/$seg" ;;
    esac
  done
  printf '%s' "${salida:-/}"
}

# Elementos de lista («- `ruta`») de una sección «## …» de la lista.
elementos() {
  awk -v sec="$1" '
    /^## / { dentro = (index($0, "## " sec) == 1); next }
    dentro && /^- `/ { l = $0; sub(/^- `/, "", l); sub(/`.*/, "", l); print l }
  ' "$lista"
}

# Ruta absoluta en minúsculas de $1, relativa a la carpeta actual $2 (o «?» si se ignora).
absoluta() {
  p=$(normalizar "$1")
  case "$p" in
    /*) a=$(colapsar "$p") ;;
    *) a=$(colapsar "$2/$p") ;;
  esac
  minusculas "$a"
}

# ¿La ruta absoluta $1 (ya en minúsculas) está protegida? $2 = destruir incluye a las
# carpetas que contienen un archivo protegido (borrar o mover «_planificacion» o «.»).
protegida() {
  abs=$1
  case "$abs" in
    "$raiz") rel="." ;;
    "$raiz"/*) rel=${abs#"$raiz"/} ;;
    *) return 1 ;;
  esac
  for e in $entradas; do
    case "$e" in
      */)
        d=${e%/}
        case "$rel" in "$d"|"$d"/*) return 0 ;; esac
        ;;
      *)
        [ "$rel" = "$e" ] && return 0
        ;;
    esac
    if [ "$2" = destruir ]; then
      [ "$rel" = "." ] && return 0
      case "${e%/}" in "$rel"/*) return 0 ;; esac
    fi
  done
  return 1
}

# ¿Una palabra con comodines (*, ?, [) calza con algún protegido?
protegida_comodin() {
  patron=$1
  case "$patron" in
    "$raiz"/*) patron=${patron#"$raiz"/} ;;
    "$raiz") patron="." ;;
    /*) return 1 ;;
  esac
  for e in $entradas; do
    d=${e%/}
    # shellcheck disable=SC2254
    case "$d" in $patron) return 0 ;; esac
    # shellcheck disable=SC2254
    case "$d/x" in $patron) return 0 ;; esac
  done
  return 1
}

# Compara por nombre cuando no se sabe en qué carpeta corre el comando (un `cd` con una
# variable, por ejemplo): bloquea si el nombre coincide con el de un archivo protegido.
protegida_por_nombre() {
  n=${1##*/}
  for e in $entradas; do
    case "$e" in
      */) ;;
      *) [ "${e##*/}" = "$n" ] && return 0 ;;
    esac
  done
  return 1
}

# Revisa una palabra de un comando. $1 palabra, $2 modo (escribir|destruir).
revisar_palabra() {
  w=$1
  [ -n "$w" ] || return 0
  case "$w" in
    --*=*|-*=*) w=${w#*=} ;;
    -*) return 0 ;;
  esac
  case "$w" in *=*) w=${w#*=} ;; esac
  [ -n "$w" ] || return 0
  w=$(normalizar "$w")
  case "$w" in
    *\**|*\?*|*\[*)
      if [ "$cwd" = "?" ]; then
        protegida_comodin "$(minusculas "$w")" && bloquear "«$w» puede alcanzar un documento protegido"
        return 0
      fi
      completa=$(absoluta "$w" "$cwd")
      relc=$completa
      case "$completa" in "$raiz"/*) relc=${completa#"$raiz"/} ;; "$raiz") relc="." ;; *) return 0 ;; esac
      protegida_comodin "$relc" && bloquear "«$1» puede alcanzar un documento protegido"
      return 0
      ;;
  esac
  if [ "$cwd" = "?" ]; then
    case "$w" in
      /*) ;;
      *) protegida_por_nombre "$(minusculas "$w")" && bloquear "«$1» coincide con un documento protegido"; return 0 ;;
    esac
  fi
  protegida "$(absoluta "$w" "$cwd")" "$2" && bloquear "«$1» es un documento protegido"
  return 0
}

revisar_ruta_herramienta() {
  [ -n "$1" ] || return 0
  protegida "$(absoluta "$1" "$raiz")" destruir && bloquear "«$1» es un documento protegido"
  return 0
}

# Revisa los argumentos (palabras no vacías) con el modo dado.
revisar_todas() {
  modo=$1
  shift
  for p in "$@"; do revisar_palabra "$p" "$modo"; done
}

# Último argumento que no es una opción.
ultima_palabra() {
  u=""
  for p in "$@"; do
    case "$p" in -*) ;; *) u=$p ;; esac
  done
  printf '%s' "$u"
}

# Revisión del texto completo del comando, antes de separarlo: un intérprete con código
# en línea (python -c, node -e, powershell -Command…) que escribe o borra un protegido.
crudo() {
  linea=$(minusculas "$1")
  inline=no
  case "$linea" in
    *python*|*node*|*deno*|*bun*|*php*|*ruby*|*perl*|*pwsh*|*powershell*)
      case "$linea" in
        *" -c "*|*" -e "*|*" -pe "*|*" -p "*|*--eval*|*" -command"*) inline=si ;;
      esac
      ;;
  esac
  case "$linea" in
    *writealltext*|*writealllines*|*writeallbytes*|*appendalltext*|*appendalllines*|*[.]delete*) inline=si ;;
  esac
  [ "$inline" = si ] || return 0
  case "$linea" in
    *open*|*write*|*unlink*|*remove*|*rename*|*rmtree*|*truncate*|*append*|*copy*|*move*|*put_contents*|*replace*|*delete*)
      for e in $entradas; do
        n=${e%/}
        case "$linea" in *"$n"*) bloquear "un comando con código en línea escribe o borra «$n»" ;; esac
      done
      ;;
  esac
  return 0
}

# Un segmento es un comando simple. $1 = texto del segmento.
segmento() {
  set -- $1
  [ $# -gt 0 ] || return 0

  # Redirecciones: la palabra que sigue a «>» es un archivo que se escribe.
  previo=""
  for p in "$@"; do
    [ "$previo" = ">" ] && revisar_palabra "$p" escribir
    previo=$p
  done

  # Prefijos que no cambian el comando.
  while [ $# -gt 0 ]; do
    case "$1" in
      sudo|env|command|time|nohup|xargs|exec|builtin|nice|*=*) shift ;;
      *) break ;;
    esac
  done
  [ $# -gt 0 ] || return 0
  verbo=$(minusculas "${1##*/}")
  shift

  case "$verbo" in
    cd|pushd|chdir|set-location|sl)
      destino=""
      for p in "$@"; do
        case "$p" in -*) ;; *) destino=$p; break ;; esac
      done
      case "$destino" in
        ""|"-"|"~"*|*\$*) cwd="?" ;;
        *) cwd=$(absoluta "$destino" "$cwd") ;;
      esac
      ;;
    rm|rmdir|unlink|shred|mv|move|move-item|mi|remove-item|ri|del|erase|rd|rename-item|rni|ren)
      revisar_todas destruir "$@"
      ;;
    touch|truncate|tee|ln|chmod|chown|chgrp|install|patch|dd|set-content|sc|add-content|ac|out-file|clear-content|clc|new-item|ni|set-itemproperty|attrib|icacls|takeown)
      revisar_todas escribir "$@"
      ;;
    cp|copy|copy-item|cpi|rsync)
      revisar_palabra "$(ultima_palabra "$@")" escribir
      siguiente=""
      for p in "$@"; do
        case "$siguiente" in t) revisar_palabra "$p" escribir ;; esac
        case "$p" in -t|--target-directory|-destination|-dest) siguiente=t ;; *) siguiente="" ;; esac
      done
      ;;
    sed|perl|awk|gawk|ruby)
      en_sitio=no
      for p in "$@"; do
        case "$p" in
          --in-place*|inplace) en_sitio=si ;;
          --*) ;;
          -i*|-[!-]*i*) en_sitio=si ;;
        esac
      done
      [ "$en_sitio" = si ] && revisar_todas escribir "$@"
      ;;
    curl|wget|invoke-webrequest|iwr|invoke-restmethod|irm)
      revisar_todas escribir "$@"
      ;;
    git)
      sub=""
      for p in "$@"; do
        case "$p" in -*) ;; *) sub=$p; break ;; esac
      done
      case "$sub" in
        rm|mv|clean) revisar_todas destruir "$@" ;;
        checkout|restore|apply|am|switch) revisar_todas escribir "$@" ;;
      esac
      ;;
    find)
      for p in "$@"; do
        case "$p" in -delete|-exec|-execdir|-ok) revisar_todas destruir "$@"; break ;; esac
      done
      ;;
    bash|sh|zsh|dash|ksh|pwsh|powershell|cmd)
      resto=""
      toma=no
      for p in "$@"; do
        if [ "$toma" = si ]; then resto="$resto $p"; continue; fi
        case "$(minusculas "$p")" in -c|-command|-c*|/c|/k) toma=si ;; esac
      done
      [ -n "$resto" ] && segmentos "$resto"
      ;;
  esac

  return 0
}

# Varios comandos: separa por ;, &&, ||, |, & y saltos de línea; sigue los `cd` en orden.
segmentos() {
  lista_seg=$(printf '%s' "$1" |
    sed -e 's/\\n/;/g' -e 's/\\r/ /g' -e 's/\\t/ /g' \
        -e 's/&&/;/g' -e 's/||/;/g' -e 's/|/;/g' -e 's/&/;/g' \
        -e 's/[`(){}]/;/g' -e 's/\$/;$/g' \
        -e "s/[\"']/ /g" -e 's/>/ > /g' -e 's/</ < /g' |
    tr '\n' ';')
  IFS_BASE=$IFS
  IFS=';'
  for seg in $lista_seg; do
    IFS=$IFS_BASE
    segmento "$seg"
    IFS=';'
  done
  IFS=$IFS_BASE
}

principal() {
  set -e
  set -f
  entrada=$(cat | tr '\r\n\t' '   ')
  herramienta=$(campo tool_name)
  raiz=$(minusculas "$(colapsar "$(normalizar "${CLAUDE_PROJECT_DIR:-$(pwd)}")")")
  lista="$raiz/$LISTA_REL"
  lista_real="${CLAUDE_PROJECT_DIR:-$(pwd)}/$LISTA_REL"
  entradas=""
  if [ -f "$lista_real" ]; then
    lista=$lista_real
    entradas=$(elementos "Protegidos" | tr 'A-Z' 'a-z' | tr '\\' '/')
  fi
  [ -n "$entradas" ] || entradas=$(printf '%s' "$RESPALDO" | tr 'A-Z' 'a-z')
  cwd=$raiz

  case "$herramienta" in
    Write|Edit|MultiEdit|NotebookEdit)
      revisar_ruta_herramienta "$(campo file_path)"
      revisar_ruta_herramienta "$(campo notebook_path)"
      ;;
    Bash|PowerShell)
      comando=$(campo command)
      crudo "$comando"
      segmentos "$comando"
      ;;
  esac
  exit 0
}

( principal )
estado=$?
case "$estado" in
  0|2) exit "$estado" ;;
  *)
    printf '%s\n' "Bloqueado por proteger-documentos.sh: el hook falló de forma inesperada (código $estado) y, por seguridad, bloqueó la acción. Avísale al desarrollador." >&2
    exit 2
    ;;
esac
