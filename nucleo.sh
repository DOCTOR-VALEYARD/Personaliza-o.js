#!/usr/bin/env bash
# ══════════════════════════════════════════════════════════
#   DVCL PERSONALIZAÇÃO — NÚCLEO
#   Desenha o nome em letras grandes, as informações e monta
#   o prompt. É carregado pelo ~/.bashrc toda vez que o
#   Termux abre. Para mudar as escolhas use o comando:  dvcl
#   por DOCTOR VALEYARD
# ══════════════════════════════════════════════════════════

DVCL_DIR="$HOME/.dvcl"
DVCL_CFG="$DVCL_DIR/config"
DVCL_FONTES="${PREFIX:-/data/data/com.termux/files/usr}/share/figlet"

# ---------- escolhas padrão ----------
dvcl_padrao() {
  DV_NOME="DVCL"
  DV_TEMA="Arco-íris"
  DV_FONTE="standard"
  DV_MODO_COR="horizontal"          # solido | horizontal | vertical
  DV_PALETA_NOME="Arco-íris"
  DV_PALETA_CORES="196 208 226 46 51 33 129"
  DV_MOLDURA="arredondada"
  DV_FRASE="Bem-vindo ao seu Termux"
  DV_MOSTRAR_DATA=1
  DV_MOSTRAR_SISTEMA=1
  DV_PROMPT_ESTILO=1
  DV_SIMBOLO="❯"
  DV_COR_NOME=46
  DV_COR_PASTA=51
  DV_COR_SIMBOLO=201
  DV_COR_DETALHE=245
  DV_COR_INFO=255
}

DVCL_VARS="DV_NOME DV_TEMA DV_FONTE DV_MODO_COR DV_PALETA_NOME DV_PALETA_CORES DV_MOLDURA DV_FRASE DV_MOSTRAR_DATA DV_MOSTRAR_SISTEMA DV_PROMPT_ESTILO DV_SIMBOLO DV_COR_NOME DV_COR_PASTA DV_COR_SIMBOLO DV_COR_DETALHE DV_COR_INFO"

dvcl_carregar() { dvcl_padrao; [ -f "$DVCL_CFG" ] && . "$DVCL_CFG"; }

dvcl_salvar() {
  mkdir -p "$DVCL_DIR"
  local v
  {
    echo "# DVCL PERSONALIZAÇÃO — suas escolhas (use o comando dvcl para mudar)"
    for v in $DVCL_VARS; do printf '%s=%q\n' "$v" "${!v}"; done
  } > "$DVCL_CFG"
}

# ---------- largura da tela ----------
dvcl_largura() {
  local w
  w=$(tput cols 2>/dev/null)
  [[ "$w" =~ ^[0-9]+$ ]] && ((w > 0)) || w=${COLUMNS:-50}
  echo "$w"
}

# ---------- molduras: canto;topo;canto;lado;lado;canto;base;canto ----------
dvcl_moldura() {
  case "$1" in
    simples)     echo "┌;─;┐;│;│;└;─;┘" ;;
    dupla)       echo "╔;═;╗;║;║;╚;═;╝" ;;
    arredondada) echo "╭;─;╮;│;│;╰;─;╯" ;;
    grossa)      echo "┏;━;┓;┃;┃;┗;━;┛" ;;
    linhas)      echo ";━;;;;;━;" ;;
    pontilhada)  echo "┌;┄;┐;┆;┆;└;┄;┘" ;;
    blocos)      echo "▛;▀;▜;▌;▐;▙;▄;▟" ;;
    ascii)       echo "+;-;+;|;|;+;-;+" ;;
    asteriscos)  echo "*;*;*;*;*;*;*;*" ;;
    sombra)      echo "█;▀;█;█;█;█;▄;█" ;;
    *)           echo "" ;;
  esac
}

dvcl_fonte_existe() { [ -f "$DVCL_FONTES/$1.flf" ] || [ -f "$DVCL_FONTES/$1.tlf" ]; }

# ---------- texto em letras grandes (sem cor) ----------
dvcl_texto() { # $1 fonte  $2 largura  $3 texto
  local f="$1"
  dvcl_fonte_existe "$f" || f="standard"
  if [ -f "$DVCL_FONTES/$f.tlf" ] && command -v toilet >/dev/null 2>&1; then
    toilet -d "$DVCL_FONTES" -f "$f" -w "$2" "$3" 2>/dev/null
  elif [ -f "$DVCL_FONTES/$f.flf" ] && command -v figlet >/dev/null 2>&1; then
    figlet -d "$DVCL_FONTES" -f "$f" -w "$2" "$3" 2>/dev/null
  elif command -v figlet >/dev/null 2>&1; then
    figlet -w "$2" "$3" 2>/dev/null
  else
    echo "$3"
  fi
}

# ---------- pintura: moldura + degradê + centralizar ----------
DVCL_AWK='
function rep(c, n,   s, i) { s = ""; for (i = 0; i < n; i++) s = s c; return s }
function pad(x, m) { return x sprintf("%*s", m - length(x), "") }
BEGIN { n = split(pal, P, " "); if (n < 1) { P[1] = 255; n = 1 } }
{ sub(/[ \t\r]+$/, ""); L[++t] = $0 }
END {
  s = 1; while (s <= t && L[s] ~ /^[ \t]*$/) s++
  e = t; while (e >= s && L[e] ~ /^[ \t]*$/) e--
  if (s > e) exit
  mi = 99999
  for (i = s; i <= e; i++) { if (L[i] ~ /^[ \t]*$/) continue; match(L[i], /^ */); if (RLENGTH < mi) mi = RLENGTH }
  if (mi == 99999) mi = 0
  mx = 0
  for (i = s; i <= e; i++) { L[i] = substr(L[i], mi + 1); if (length(L[i]) > mx) mx = length(L[i]) }
  k = 0
  if (mf == "") {
    for (i = s; i <= e; i++) O[++k] = pad(L[i], mx)
  } else {
    split(mf, F, ";")
    O[++k] = F[1] rep(F[2], mx + 2) F[3]
    for (i = s; i <= e; i++) O[++k] = F[4] " " pad(L[i], mx) " " F[5]
    O[++k] = F[6] rep(F[7], mx + 2) F[8]
  }
  W = 0; for (r = 1; r <= k; r++) if (length(O[r]) > W) W = length(O[r])
  pd = int((cols - W) / 2); if (pd < 0) pd = 0
  sp = sprintf("%*s", pd, "")
  for (r = 1; r <= k; r++) {
    lin = O[r]; out = sp; ult = -1; tam = length(lin)
    for (j = 1; j <= tam; j++) {
      if (modo == "solido") idx = 1
      else if (modo == "vertical") idx = int((r - 1) * n / k) + 1
      else idx = int((j - 1) * n / W) + 1
      if (idx > n) idx = n
      if (idx != ult) { out = out "\033[1;38;5;" P[idx] "m"; ult = idx }
      out = out substr(lin, j, 1)
    }
    printf "%s\033[0m\n", out
  }
}'

dvcl_awk() { command -v gawk 2>/dev/null || command -v awk; }

dvcl_desenhar() { # $1 fonte  $2 moldura  [$3 texto]
  local w mf tw
  w=$(dvcl_largura)
  mf=$(dvcl_moldura "$2")
  tw=$w; [ -n "$mf" ] && tw=$((w - 5))
  ((tw < 10)) && tw=10
  dvcl_texto "$1" "$tw" "${3:-$DV_NOME}" |
    "$(dvcl_awk)" -v pal="$DV_PALETA_CORES" -v modo="$DV_MODO_COR" -v mf="$mf" -v cols="$w" "$DVCL_AWK"
}

dvcl_banner() { dvcl_desenhar "$DV_FONTE" "$DV_MOLDURA"; }

# ---------- informações embaixo do nome ----------
dvcl_info() {
  local R=$'\e[0m' d i n s w traco mod and
  d=$(printf '\e[1;38;5;%sm' "$DV_COR_DETALHE")
  i=$(printf '\e[38;5;%sm' "$DV_COR_INFO")
  n=$(printf '\e[1;38;5;%sm' "$DV_COR_NOME")
  s=$(printf '\e[1;38;5;%sm' "$DV_COR_SIMBOLO")
  w=$(dvcl_largura); ((w > 60)) && w=60
  printf -v traco '%*s' "$w" ''; traco=${traco// /─}
  echo
  printf '%s%s%s\n' "$d" "$traco" "$R"
  printf ' %s%s%s %sBem-vindo(a),%s %s%s%s\n' "$s" "$DV_SIMBOLO" "$R" "$i" "$R" "$n" "$DV_NOME" "$R"
  [ -n "$DV_FRASE" ] && printf ' %s%s%s %s%s%s\n' "$s" "$DV_SIMBOLO" "$R" "$i" "$DV_FRASE" "$R"
  if [ "$DV_MOSTRAR_DATA" = 1 ]; then
    local dias=(Domingo Segunda-feira Terça-feira Quarta-feira Quinta-feira Sexta-feira Sábado)
    printf ' %s%s%s %s%s, %s  •  %s%s\n' "$s" "$DV_SIMBOLO" "$R" "$i" \
      "${dias[$(date +%w)]}" "$(date +%d/%m/%Y)" "$(date +%H:%M)" "$R"
  fi
  if [ "$DV_MOSTRAR_SISTEMA" = 1 ]; then
    mod=$(getprop ro.product.model 2>/dev/null)
    and=$(getprop ro.build.version.release 2>/dev/null)
    [ -n "$mod" ] && printf ' %s%s%s %s%s  •  Android %s%s\n' "$s" "$DV_SIMBOLO" "$R" "$i" "$mod" "$and" "$R"
  fi
  printf '%s%s%s\n\n' "$d" "$traco" "$R"
}

# ---------- prompt: o lugar do $ ----------
dvcl_ps1() {
  local R='\[\e[0m\]'
  local cn="\[\e[1;38;5;${DV_COR_NOME}m\]"
  local cp="\[\e[1;38;5;${DV_COR_PASTA}m\]"
  local cs="\[\e[1;38;5;${DV_COR_SIMBOLO}m\]"
  local ct="\[\e[38;5;${DV_COR_DETALHE}m\]"
  local nome="${DV_NOME//[\\\`\$]/}"
  local sim="${DV_SIMBOLO//[\\\`]/}"; sim="${sim//\$/\\\$}"
  local N="${cn}${nome}${R}" P="${cp}\w${R}" S="${cs}${sim}${R}"
  case "$DV_PROMPT_ESTILO" in
    2) PS1="${ct}┌──(${R}${N}${ct})-[${R}${P}${ct}]${R}\n${ct}└─${R}${S} " ;;
    3) PS1="${ct}[${R}${N}${ct}]─[${R}${P}${ct}]${R} ${S} " ;;
    4) PS1="${N} ${ct}➜${R} ${P} ${S} " ;;
    5) PS1="${ct}[${R}${cs}\A${R}${ct}]${R} ${N} ${ct}:${R} ${P} ${S} " ;;
    6) PS1="${ct}╭─${R} ${N} ${ct}em${R} ${P}\n${ct}╰─${R}${S} " ;;
    7) PS1="${N}${ct}:${R}${P}${S} " ;;
    8) PS1="${ct}╔═[${R}${N}${ct}]═[${R}${P}${ct}]${R}\n${ct}╚═${R}${S} " ;;
    9) PS1="${ct}⟦${R} ${N} ${ct}⟧${R} ${P}\n ${S} " ;;
    10) PS1="${ct}▌${R}${N}${ct}▐${R} ${P} ${S} " ;;
    *) PS1="${N} ${P} ${S} " ;;
  esac
  PS2="${cs}${sim}${R} "
}

# ---------- chamado pelo ~/.bashrc ----------
dvcl_iniciar() {
  [ -n "$DVCL_INICIADO" ] && return 0
  DVCL_INICIADO=1
  dvcl_carregar
  dvcl_banner
  dvcl_info
  dvcl_ps1
}
