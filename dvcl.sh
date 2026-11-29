#!/usr/bin/env bash
# ══════════════════════════════════════════════════════════
#   DVCL PERSONALIZAÇÃO — deixe o Termux com a sua cara
#   Nome em letras grandes, cores, molduras, prompt e símbolo
#   por DOCTOR VALEYARD
#   https://github.com/DOCTOR-VALEYARD/Personaliza-o.js
# ══════════════════════════════════════════════════════════

VERSAO="1.0.0"
REPO="https://github.com/DOCTOR-VALEYARD/Personaliza-o.js"
export LANG="${LANG:-en_US.UTF-8}"
PREFIX="${PREFIX:-/data/data/com.termux/files/usr}"
DIR="$HOME/.dvcl"
BASHRC="$HOME/.bashrc"
BPROFILE="$HOME/.bash_profile"
MARCA_INI="# >>> DVCL PERSONALIZACAO >>>"
MARCA_FIM="# <<< DVCL PERSONALIZACAO <<<"
ORIGEM="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# ══════════════ LISTAS (modelos, cores, símbolos) ══════════════

# fonte|nome em português
FONTES=(
  "standard|Padrão"           "slant|Inclinada"          "small|Pequena"
  "smslant|Pequena inclinada" "big|Grande"               "shadow|Sombra"
  "smshadow|Sombra pequena"   "banner|Banner"            "block|Bloco"
  "bubble|Bolhas"             "digital|Digital"          "lean|Fina"
  "mini|Mini"                 "script|Cursiva"           "smscript|Cursiva pequena"
  "future|Futurista"          "pagga|Pagga"              "smblock|Bloco suave"
  "mono9|Mono 9"              "smmono9|Mono 9 pequena"   "mono12|Mono 12"
  "smmono12|Mono 12 pequena"  "emboss|Relevo"            "emboss2|Relevo 2"
  "circle|Círculos"           "letter|Letras"            "wideterm|Larga"
  "ascii9|ASCII 9"            "bigascii9|ASCII 9 grande" "smbraille|Braille"
)

# moldura|nome
MOLDURAS=(
  "nenhuma|Sem moldura"        "simples|Caixa simples"     "dupla|Caixa dupla"
  "arredondada|Cantos redondos" "grossa|Caixa grossa"       "linhas|Linha em cima e embaixo"
  "pontilhada|Pontilhada"      "blocos|Blocos"             "sombra|Bloco cheio"
  "ascii|Hacker (ASCII)"       "asteriscos|Asteriscos"
)

# nome|códigos (degradê)
PALETAS=(
  "Arco-íris|196 208 226 46 51 33 129"   "Fogo|196 202 208 214 220 226"
  "Oceano|17 19 21 27 33 39 45 51"       "Neon|201 165 129 93 57 51"
  "Matrix|22 28 34 40 46 82"             "Gótico roxo|53 54 55 56 57 93 129 135"
  "Gelo|255 195 159 123 87 51"           "Sangue|52 88 124 160 196"
  "Ouro|130 136 172 178 214 220 226"     "Pôr do sol|201 199 197 203 209 215 221"
  "Tóxico|118 154 190 226 220"           "Galáxia|17 54 91 128 165 201"
  "Rosa chiclete|218 212 206 200 199"    "Aurora|46 48 50 51 45 39 99 135"
)

# nome|código (cor única)
CORES=(
  "Vermelho|196" "Laranja|208" "Amarelo|226" "Verde|46" "Verde-limão|118"
  "Ciano|51" "Azul|33" "Azul-bebê|117" "Roxo|129" "Lilás|141" "Rosa|205"
  "Magenta|201" "Dourado|220" "Vinho|88" "Branco|255" "Cinza|245" "Cinza escuro|238"
)

SIMBOLOS=( "❯" "➤" "➜" "»" "λ" "⚡" "☠" "★" "♛" "✦" "♆" "⚔" "♠" "♥" "∞" "Ψ" "~>" "#" ">" "\$" )

ESTILOS=(
  "Clássico" "Hacker em 2 linhas" "Colchetes" "Seta" "Com hora"
  "Elegante em 2 linhas" "Minimalista" "Caixa dupla" "Moderno" "Barras"
)

# tema|fonte|modo|cores|moldura|estilo|símbolo|cor nome|cor pasta|cor símbolo|cor detalhe
TEMAS=(
  "Hacker Matrix|smslant|vertical|22 28 34 40 46 82|ascii|2|❯|46|40|82|28"
  "Fogo do Inferno|shadow|horizontal|196 202 208 214 220 226|grossa|3|➤|202|214|196|208"
  "Oceano Profundo|slant|horizontal|17 19 21 27 33 39 45 51|arredondada|6|➜|51|39|45|27"
  "Neon Cyber|future|horizontal|201 165 129 93 57 51|dupla|8|⚡|201|51|226|93"
  "Gótico Roxo|script|vertical|53 54 55 56 57 93 129 135|blocos|6|♆|129|135|93|55"
  "Sangue|smblock|vertical|52 88 124 160 196|grossa|3|☠|196|160|124|88"
  "Gelo Polar|lean|horizontal|255 195 159 123 87 51|simples|1|❯|195|123|51|159"
  "Ouro Real|big|vertical|130 136 172 178 214 220 226|dupla|4|♛|220|214|226|136"
  "Arco-íris|standard|horizontal|196 208 226 46 51 33 129|arredondada|1|❯|46|51|201|245"
  "Galáxia|smmono9|horizontal|17 54 91 128 165 201|linhas|9|✦|165|51|201|91"
  "Minimalista|small|solido|255|nenhuma|7|λ|255|245|51|240"
  "Tóxico|smshadow|horizontal|118 154 190 226 220|pontilhada|2|»|118|190|226|64"
  "Pôr do Sol|slant|horizontal|201 199 197 203 209 215 221|arredondada|3|➤|209|215|199|203"
  "Rosa Chiclete|bubble|horizontal|218 212 206 200 199|asteriscos|5|♥|205|218|200|211"
  "Terminal Clássico|standard|solido|46|nenhuma|1|\$|46|33|255|245"
  "Aurora Boreal|smslant|horizontal|46 48 50 51 45 39 99 135|dupla|8|★|48|99|51|39"
  "Pagga Brutal|pagga|vertical|255 250 245 240|sombra|10|⚔|255|245|196|240"
  "Mono Elegante|mono12|horizontal|51 45 39 33 27|nenhuma|6|∞|51|117|201|240"
)

# comando|pacote
DEPS=( "figlet|figlet" "toilet|toilet" "gawk|gawk" "tput|ncurses-utils" "git|git" "unzip|unzip" )

# ══════════════ VISUAL DO MENU ══════════════

R=$'\e[0m'
cor() { printf '\e[1;38;5;%sm' "$1"; }
C_TIT=$(cor 201); C_BOR=$(cor 93); C_NUM=$(cor 51); C_TXT=$(cor 255)
C_OK=$(cor 46);   C_ERR=$(cor 196); C_AVS=$(cor 226); C_CIN=$(cor 245)

largura_menu() {
  local w; w=$(tput cols 2>/dev/null)
  [[ "$w" =~ ^[0-9]+$ ]] && ((w > 0)) || w=${COLUMNS:-50}
  ((w > 56)) && w=56; ((w < 30)) && w=30
  echo "$w"
}

borda() { # topo | meio | base
  local w s; w=$(largura_menu); printf -v s '%*s' $((w - 2)) ''; s=${s// /═}
  case "$1" in
    topo) printf '%s╔%s╗%s\n' "$C_BOR" "$s" "$R" ;;
    meio) printf '%s╠%s╣%s\n' "$C_BOR" "$s" "$R" ;;
    *)    printf '%s╚%s╝%s\n' "$C_BOR" "$s" "$R" ;;
  esac
}

caixa() { # $1 texto  $2 cor  $3 c=centro e=esquerda
  local w t esp l r; w=$(largura_menu); t="$1"
  ((${#t} > w - 4)) && t="${t:0:$((w - 4))}"
  esp=$((w - 2 - ${#t}))
  if [ "${3:-c}" = e ]; then l=1; r=$((esp - 1)); else l=$((esp / 2)); r=$((esp - l)); fi
  printf '%s║%s%*s%s%s%s%*s%s║%s\n' "$C_BOR" "$R" "$l" '' "${2:-$C_TXT}" "$t" "$R" "$r" '' "$C_BOR" "$R"
}

secao() {
  local w t s; w=$(largura_menu); t=" $1 "
  local resto=$((w - ${#t} - 2)); ((resto < 2)) && resto=2
  printf -v s '%*s' "$resto" ''; s=${s// /─}
  printf '\n%s──%s%s%s%s%s\n' "$C_BOR" "$C_AVS" "$t" "$C_BOR" "$s" "$R"
}

item()  { printf '  %s[%s]%s %s%s%s\n' "$C_NUM" "$1" "$R" "$C_TXT" "$2" "$R"; }
ok()    { printf '  %s✔%s %s\n' "$C_OK" "$R" "$*"; }
erro()  { printf '  %s✘%s %s\n' "$C_ERR" "$R" "$*"; }
aviso() { printf '  %s➤%s %s\n' "$C_AVS" "$R" "$*"; }
pausa() { echo; printf '  %sAperte ENTER para continuar...%s' "$C_CIN" "$R"; read -r _; }

ler() { # pergunta → resposta em RESP
  echo; printf '  %s➤%s %s%s%s ' "$C_NUM" "$R" "$C_TXT" "$1" "$R"
  read -re RESP
  RESP="${RESP#"${RESP%%[![:space:]]*}"}"; RESP="${RESP%"${RESP##*[![:space:]]}"}"
  [[ "$RESP" =~ ^[0-9]+$ ]] && RESP=$((10#$RESP))
}

sim_nao() { ler "$1 (s/n):"; [[ "$RESP" =~ ^[sS] ]]; }

amostra() { # blocos coloridos de uma lista de códigos
  local c o=""
  for c in $1; do o+=$(printf '\e[38;5;%sm██' "$c"); done
  printf '%s%s' "$o" "$R"
}

cabecalho() {
  clear
  if command -v figlet >/dev/null 2>&1; then
    local DV_PALETA_CORES="201 165 129 93 57 51" DV_MODO_COR="horizontal"
    dvcl_desenhar "smslant" "nenhuma" "DVCL" 2>/dev/null
  fi
  borda topo
  caixa "D V C L   P E R S O N A L I Z A Ç Ã O" "$C_TIT"
  caixa "Deixe o seu Termux com a sua cara" "$(cor 51)"
  caixa "por DOCTOR VALEYARD  •  v$VERSAO" "$C_CIN"
  borda base
}

nome_de() { # $1 chave  $2.. lista "chave|nome"
  local k="$1" x; shift
  for x in "$@"; do [ "${x%%|*}" = "$k" ] && { echo "${x#*|}"; return; }; done
  echo "$k"
}

status() {
  echo
  borda topo
  caixa "SUAS ESCOLHAS ATUAIS" "$C_AVS"
  borda meio
  caixa "Nome .....: $DV_NOME" "$C_TXT" e
  caixa "Tema .....: $DV_TEMA" "$C_TXT" e
  caixa "Letra ....: $(nome_de "$DV_FONTE" "${FONTES[@]}")" "$C_TXT" e
  caixa "Cores ....: $DV_PALETA_NOME" "$C_TXT" e
  caixa "Moldura ..: $(nome_de "$DV_MOLDURA" "${MOLDURAS[@]}")" "$C_TXT" e
  caixa "Prompt ...: ${ESTILOS[$((DV_PROMPT_ESTILO - 1))]}" "$C_TXT" e
  caixa "Símbolo ..: $DV_SIMBOLO" "$C_TXT" e
  borda base
}

mostrar_prompt() { # mostra o prompt como vai ficar
  dvcl_ps1
  printf '%s%sls%s\n' "${PS1@P}" "$C_TXT" "$R"
}

# ══════════════ INSTALAÇÃO E PACOTES ══════════════

instalar_pacote() {
  apt-get install -y "$1" </dev/null >/dev/null 2>&1 || pkg install -y "$1" </dev/null >/dev/null 2>&1
}

verificar_deps() { # completo = atualiza tudo | rapido = só o que falta
  local d cmd pk qtd falta=0
  if [ "$1" = completo ]; then
    secao "ATUALIZANDO O TERMUX"
    aviso "Atualizando a lista de pacotes..."
    printf '%s' "$C_CIN"
    apt-get update -y </dev/null || pkg update -y </dev/null
    printf '%s' "$R"
    qtd=$(apt list --upgradable 2>/dev/null | grep -c '/')
    if [ "${qtd:-0}" -gt 0 ]; then
      aviso "$qtd pacote(s) desatualizado(s). Atualizando tudo..."
      printf '%s' "$C_CIN"
      DEBIAN_FRONTEND=noninteractive apt-get -y \
        -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" full-upgrade </dev/null
      printf '%s' "$R"
      ok "Termux atualizado"
    else
      ok "Todos os pacotes já estão na última versão"
    fi
    secao "VERIFICANDO O QUE PRECISA"
  fi
  for d in "${DEPS[@]}"; do
    cmd=${d%%|*}; pk=${d##*|}
    if command -v "$cmd" >/dev/null 2>&1; then
      [ "$1" = completo ] && ok "$pk  já instalado"
    else
      falta=1
      aviso "Faltando $pk — baixando agora..."
      if instalar_pacote "$pk" && command -v "$cmd" >/dev/null 2>&1; then ok "$pk  instalado"
      else erro "Não consegui instalar $pk (confira sua internet)"; fi
    fi
  done
  # fontes do toilet sumidas? reinstala
  if command -v toilet >/dev/null 2>&1 && [ ! -f "$PREFIX/share/figlet/future.tlf" ]; then
    aviso "Reinstalando as fontes extras..."
    apt-get install --reinstall -y toilet </dev/null >/dev/null 2>&1
  fi
  [ "$1" = completo ] && ok "Tudo pronto: nada faltando"
  return $falta
}

instalar_arquivos() {
  mkdir -p "$DIR"
  if [ "$ORIGEM" != "$DIR" ] && [ -f "$ORIGEM/nucleo.sh" ]; then
    cp -f "$ORIGEM/dvcl.sh" "$ORIGEM/nucleo.sh" "$DIR/" 2>/dev/null
  fi
  chmod +x "$DIR/dvcl.sh" "$DIR/nucleo.sh" 2>/dev/null
  if [ -d "$PREFIX/bin" ]; then
    printf '#!%s/bin/bash\nexec bash "$HOME/.dvcl/dvcl.sh" "$@"\n' "$PREFIX" > "$PREFIX/bin/dvcl"
    chmod +x "$PREFIX/bin/dvcl"
  fi
}

instalar_bloco() {
  touch "$BASHRC"
  if ! grep -qF "$MARCA_INI" "$BASHRC"; then
    printf '\n%s\n[ -f "$HOME/.dvcl/nucleo.sh" ] && . "$HOME/.dvcl/nucleo.sh" && dvcl_iniciar\n%s\n' \
      "$MARCA_INI" "$MARCA_FIM" >> "$BASHRC"
  fi
  # garante que o login do Termux leia o .bashrc
  if [ -f "$BPROFILE" ]; then
    grep -q 'bashrc' "$BPROFILE" || printf '\n%s\n[ -f "$HOME/.bashrc" ] && . "$HOME/.bashrc"\n%s\n' \
      "$MARCA_INI" "$MARCA_FIM" >> "$BPROFILE"
  else
    printf '%s\n[ -f "$HOME/.profile" ] && . "$HOME/.profile"\n[ -f "$HOME/.bashrc" ] && . "$HOME/.bashrc"\n%s\n' \
      "$MARCA_INI" "$MARCA_FIM" > "$BPROFILE"
    touch "$DIR/.bp_nosso"
  fi
  # esconde o texto padrão "Welcome to Termux"
  if [ ! -f "$HOME/.hushlogin" ]; then touch "$HOME/.hushlogin"; touch "$DIR/.hush_nosso"; fi
}

tirar_bloco() {
  local f
  for f in "$BASHRC" "$BPROFILE"; do
    [ -f "$f" ] && sed -i "/^$MARCA_INI\$/,/^$MARCA_FIM\$/d" "$f"
  done
  [ -f "$DIR/.bp_nosso" ] && { [ -s "$BPROFILE" ] || rm -f "$BPROFILE"; rm -f "$DIR/.bp_nosso"; }
  [ -f "$DIR/.hush_nosso" ] && rm -f "$HOME/.hushlogin" "$DIR/.hush_nosso"
}

permissoes() {
  if [ ! -d "$HOME/storage" ] && command -v termux-setup-storage >/dev/null 2>&1; then
    aviso "Vai aparecer uma janela: toque em ${C_OK}PERMITIR${R}"
    termux-setup-storage
    sleep 4
  fi
  ok "Permissão de armazenamento liberada"
}

checar_shell() {
  local s; s=$(basename "${SHELL:-bash}")
  if [ "$s" != "bash" ]; then
    aviso "Seu Termux está usando $s. O DVCL funciona no bash."
    if sim_nao "Trocar para bash agora?"; then chsh -s bash && ok "Agora o Termux abre no bash"; fi
  fi
}

# ══════════════ ESCOLHER CORES ══════════════

tabela_256() {
  local i
  echo
  for i in $(seq 0 255); do
    printf '\e[48;5;%sm\e[38;5;%sm %3s %s' "$i" $(( (i == 0 || (i >= 16 && i <= 21) || (i >= 52 && i <= 57) || (i >= 232 && i <= 243)) ? 255 : 0 )) "$i" "$R"
    (( (i + 1) % 6 == 0 )) && echo
  done
  echo
}

escolher_cor() { # $1 título → ESCOLHA (código) e ESCOLHA_NOME
  local i x
  while true; do
    cabecalho; secao "$1"
    for i in "${!CORES[@]}"; do
      x="${CORES[$i]}"
      printf '  %s[%02d]%s %s ███ %s%s%s\n' "$C_NUM" $((i + 1)) "$R" "$(printf '\e[38;5;%sm' "${x#*|}")" "$C_TXT" "${x%%|*}" "$R"
    done
    item T "Ver tabela com as 256 cores"
    item D "Digitar o número da cor (0 a 255)"
    item 0 "Voltar"
    ler "Escolha a cor:"
    case "$RESP" in
      0) return 1 ;;
      T|t) tabela_256; pausa ;;
      D|d)
        ler "Número da cor (0 a 255):"
        if [[ "$RESP" =~ ^[0-9]+$ ]] && ((RESP <= 255)); then ESCOLHA=$RESP; ESCOLHA_NOME="Cor $RESP"; return 0; fi
        erro "Número inválido"; pausa ;;
      *)
        if [[ "$RESP" =~ ^[0-9]+$ ]] && ((RESP >= 1 && RESP <= ${#CORES[@]})); then
          x="${CORES[$((RESP - 1))]}"; ESCOLHA="${x#*|}"; ESCOLHA_NOME="${x%%|*}"; return 0
        fi
        erro "Opção inválida"; pausa ;;
    esac
  done
}

escolher_paleta() { # → ESCOLHA (códigos) e ESCOLHA_NOME
  local i x
  while true; do
    cabecalho; secao "ESCOLHA O DEGRADÊ"
    for i in "${!PALETAS[@]}"; do
      x="${PALETAS[$i]}"
      printf '  %s[%02d]%s %s %s%s%s\n' "$C_NUM" $((i + 1)) "$R" "$(amostra "${x#*|}")" "$C_TXT" "${x%%|*}" "$R"
    done
    item M "Montar o meu próprio degradê"
    item 0 "Voltar"
    ler "Escolha o degradê:"
    case "$RESP" in
      0) return 1 ;;
      M|m)
        aviso "Digite os números das cores separados por espaço"
        aviso "Exemplo: 196 208 226 46   (veja a tabela no menu de cor única)"
        ler "Cores:"
        if [[ "$RESP" =~ ^[0-9\ ]+$ ]]; then ESCOLHA="$RESP"; ESCOLHA_NOME="Meu degradê"; return 0; fi
        erro "Use só números e espaços"; pausa ;;
      *)
        if [[ "$RESP" =~ ^[0-9]+$ ]] && ((RESP >= 1 && RESP <= ${#PALETAS[@]})); then
          x="${PALETAS[$((RESP - 1))]}"; ESCOLHA="${x#*|}"; ESCOLHA_NOME="${x%%|*}"; return 0
        fi
        erro "Opção inválida"; pausa ;;
    esac
  done
}

# ══════════════ MENUS ══════════════

mudar_nome() {
  cabecalho; secao "MUDAR MEU NOME"
  aviso "Nome atual: ${C_OK}$DV_NOME${R}"
  aviso "Dica: nomes curtos ficam maiores e mais bonitos"
  ler "Digite o seu nome (até 20 letras):"
  local n="$RESP"
  n="${n//[\\\`\$]/}"; n="${n:0:20}"
  if [ -z "$n" ]; then erro "Nome vazio, nada foi mudado"; pausa; return; fi
  DV_NOME="$n"; dvcl_salvar
  echo; dvcl_banner; ok "Nome salvo: $DV_NOME"; pausa
}

usar_tema() { # $1 índice
  local nome fonte modo pal mold est simb cn cp cs ct
  IFS='|' read -r nome fonte modo pal mold est simb cn cp cs ct <<< "${TEMAS[$1]}"
  DV_TEMA="$nome"; DV_FONTE="$fonte"; DV_MODO_COR="$modo"; DV_PALETA_CORES="$pal"
  DV_PALETA_NOME="$nome"; DV_MOLDURA="$mold"; DV_PROMPT_ESTILO="$est"; DV_SIMBOLO="$simb"
  DV_COR_NOME="$cn"; DV_COR_PASTA="$cp"; DV_COR_SIMBOLO="$cs"; DV_COR_DETALHE="$ct"
}

galeria_temas() {
  local i
  cabecalho; secao "GALERIA DE TEMAS"
  aviso "Role a tela para cima para ver todos"
  for i in "${!TEMAS[@]}"; do
    usar_tema "$i"
    printf '\n  %s[%02d] %s%s\n' "$C_AVS" $((i + 1)) "$DV_TEMA" "$R"
    dvcl_banner
    mostrar_prompt
  done
  dvcl_carregar
}

menu_temas() {
  local i
  while true; do
    cabecalho; secao "MODELOS PRONTOS (TEMAS)"
    aviso "Cada tema muda letra, cores, moldura e prompt"
    echo
    for i in "${!TEMAS[@]}"; do item "$(printf '%02d' $((i + 1)))" "${TEMAS[$i]%%|*}"; done
    item G "Galeria: ver todos com o seu nome"
    item 0 "Voltar"
    ler "Número do tema:"
    case "$RESP" in
      0) return ;;
      G|g) galeria_temas; ler "Número do tema (0 para voltar):"; [ "$RESP" = 0 ] && continue ;;
    esac
    if [[ "$RESP" =~ ^[0-9]+$ ]] && ((RESP >= 1 && RESP <= ${#TEMAS[@]})); then
      usar_tema $((RESP - 1))
      clear; dvcl_banner; dvcl_info; mostrar_prompt
      if sim_nao "Usar o tema $DV_TEMA?"; then dvcl_salvar; ok "Tema aplicado!"; pausa; return
      else dvcl_carregar; fi
    else
      erro "Opção inválida"; pausa
    fi
  done
}

menu_fontes() {
  local i x lista=()
  for x in "${FONTES[@]}"; do dvcl_fonte_existe "${x%%|*}" && lista+=("$x"); done
  if [ ${#lista[@]} -eq 0 ]; then
    erro "Nenhuma letra encontrada. Use a opção 13 para instalar os pacotes."; pausa; return
  fi
  cabecalho; secao "GALERIA DE LETRAS"
  aviso "Seu nome em ${#lista[@]} estilos. Role para cima para ver todos"
  for i in "${!lista[@]}"; do
    printf '\n  %s[%02d] %s%s\n' "$C_AVS" $((i + 1)) "${lista[$i]#*|}" "$R"
    dvcl_desenhar "${lista[$i]%%|*}" "nenhuma"
  done
  echo; item 0 "Voltar"
  ler "Número da letra:"
  [ "$RESP" = 0 ] && return
  if [[ "$RESP" =~ ^[0-9]+$ ]] && ((RESP >= 1 && RESP <= ${#lista[@]})); then
    DV_FONTE="${lista[$((RESP - 1))]%%|*}"; DV_TEMA="Personalizado"; dvcl_salvar
    clear; dvcl_banner; ok "Letra escolhida: ${lista[$((RESP - 1))]#*|}"
  else
    erro "Opção inválida"
  fi
  pausa
}

menu_cores_nome() {
  cabecalho; secao "CORES DO NOME"
  item 1 "Cor única"
  item 2 "Degradê na horizontal  (→)"
  item 3 "Degradê na vertical    (↓)"
  item 0 "Voltar"
  ler "Escolha:"
  case "$RESP" in
    1) escolher_cor "COR DO NOME" || return; DV_MODO_COR="solido" ;;
    2) escolher_paleta || return; DV_MODO_COR="horizontal" ;;
    3) escolher_paleta || return; DV_MODO_COR="vertical" ;;
    *) return ;;
  esac
  DV_PALETA_CORES="$ESCOLHA"; DV_PALETA_NOME="$ESCOLHA_NOME"; DV_TEMA="Personalizado"; dvcl_salvar
  clear; dvcl_banner; ok "Cores salvas: $DV_PALETA_NOME"; pausa
}

menu_moldura() {
  local i x mf F
  cabecalho; secao "MOLDURA DO NOME"
  for i in "${!MOLDURAS[@]}"; do
    x="${MOLDURAS[$i]}"; mf=$(dvcl_moldura "${x%%|*}")
    if [ -n "$mf" ]; then IFS=';' read -ra F <<< "$mf"; mf="${F[0]}${F[1]}${F[1]}${F[1]}${F[2]}"; else mf="     "; fi
    printf '  %s[%02d]%s %s%s%s  %s%s%s\n' "$C_NUM" $((i + 1)) "$R" "$C_TIT" "$mf" "$R" "$C_TXT" "${x#*|}" "$R"
  done
  item 0 "Voltar"
  ler "Escolha a moldura:"
  [ "$RESP" = 0 ] && return
  if [[ "$RESP" =~ ^[0-9]+$ ]] && ((RESP >= 1 && RESP <= ${#MOLDURAS[@]})); then
    x="${MOLDURAS[$((RESP - 1))]}"; DV_MOLDURA="${x%%|*}"; DV_TEMA="Personalizado"; dvcl_salvar
    clear; dvcl_banner; ok "Moldura: ${x#*|}"
  else
    erro "Opção inválida"
  fi
  pausa
}

menu_frase() {
  cabecalho; secao "FRASE DE BOAS-VINDAS"
  aviso "Frase atual: ${C_OK}${DV_FRASE:-(sem frase)}${R}"
  aviso "Deixe vazio e aperte ENTER para tirar a frase"
  ler "Nova frase:"
  DV_FRASE="${RESP//[\`\$]/}"; dvcl_salvar
  echo; dvcl_info; ok "Frase salva"; pausa
}

liga() { [ "$1" = 1 ] && printf '%sLIGADO%s' "$C_OK" "$R" || printf '%sDESLIGADO%s' "$C_ERR" "$R"; }

menu_info() {
  while true; do
    cabecalho; secao "INFORMAÇÕES EMBAIXO DO NOME"
    printf '  %s[1]%s %sData e hora ............%s %s\n' "$C_NUM" "$R" "$C_TXT" "$R" "$(liga "$DV_MOSTRAR_DATA")"
    printf '  %s[2]%s %sAparelho e Android .....%s %s\n' "$C_NUM" "$R" "$C_TXT" "$R" "$(liga "$DV_MOSTRAR_SISTEMA")"
    item 3 "Ver como está"
    item 0 "Voltar"
    ler "Escolha para ligar/desligar:"
    case "$RESP" in
      1) DV_MOSTRAR_DATA=$((1 - DV_MOSTRAR_DATA)); dvcl_salvar ;;
      2) DV_MOSTRAR_SISTEMA=$((1 - DV_MOSTRAR_SISTEMA)); dvcl_salvar ;;
      3) clear; dvcl_info; pausa ;;
      0) return ;;
    esac
  done
}

menu_estilo_prompt() {
  local i antigo="$DV_PROMPT_ESTILO"
  cabecalho; secao "ESTILO DO PROMPT"
  aviso "O seu nome fica no lugar do \$ e na frente a pasta onde você está"
  for i in "${!ESTILOS[@]}"; do
    DV_PROMPT_ESTILO=$((i + 1))
    printf '\n  %s[%02d] %s%s\n' "$C_AVS" $((i + 1)) "${ESTILOS[$i]}" "$R"
    mostrar_prompt
  done
  DV_PROMPT_ESTILO="$antigo"
  echo; item 0 "Voltar"
  ler "Número do estilo:"
  [ "$RESP" = 0 ] && return
  if [[ "$RESP" =~ ^[0-9]+$ ]] && ((RESP >= 1 && RESP <= ${#ESTILOS[@]})); then
    DV_PROMPT_ESTILO=$RESP; DV_TEMA="Personalizado"; dvcl_salvar
    echo; mostrar_prompt; ok "Estilo salvo: ${ESTILOS[$((RESP - 1))]}"
  else
    erro "Opção inválida"
  fi
  pausa
}

menu_simbolo() {
  local i
  cabecalho; secao "SÍMBOLO (NO LUGAR DO \$)"
  aviso "Símbolo atual: ${C_OK}$DV_SIMBOLO${R}"
  echo
  for i in "${!SIMBOLOS[@]}"; do item "$(printf '%02d' $((i + 1)))" "${SIMBOLOS[$i]}"; done
  item D "Digitar o meu símbolo"
  item 0 "Voltar"
  ler "Escolha o símbolo:"
  case "$RESP" in
    0) return ;;
    D|d)
      ler "Seu símbolo (até 4 caracteres):"
      local s="${RESP//[\\\`]/}"; s="${s:0:4}"
      [ -z "$s" ] && { erro "Vazio, nada mudou"; pausa; return; }
      DV_SIMBOLO="$s" ;;
    *)
      if [[ "$RESP" =~ ^[0-9]+$ ]] && ((RESP >= 1 && RESP <= ${#SIMBOLOS[@]})); then
        DV_SIMBOLO="${SIMBOLOS[$((RESP - 1))]}"
      else erro "Opção inválida"; pausa; return; fi ;;
  esac
  DV_TEMA="Personalizado"; dvcl_salvar
  echo; mostrar_prompt; ok "Símbolo salvo: $DV_SIMBOLO"; pausa
}

menu_cores_prompt() {
  local alvo
  while true; do
    cabecalho; secao "CORES DO PROMPT"
    echo; mostrar_prompt
    printf '  %s[1]%s %sCor do nome%s ............ %s███%s\n'     "$C_NUM" "$R" "$C_TXT" "$R" "$(cor "$DV_COR_NOME")" "$R"
    printf '  %s[2]%s %sCor da pasta%s ........... %s███%s\n'    "$C_NUM" "$R" "$C_TXT" "$R" "$(cor "$DV_COR_PASTA")" "$R"
    printf '  %s[3]%s %sCor do símbolo%s ......... %s███%s\n'    "$C_NUM" "$R" "$C_TXT" "$R" "$(cor "$DV_COR_SIMBOLO")" "$R"
    printf '  %s[4]%s %sCor das linhas/colchetes%s %s███%s\n'   "$C_NUM" "$R" "$C_TXT" "$R" "$(cor "$DV_COR_DETALHE")" "$R"
    printf '  %s[5]%s %sCor do texto das infos%s . %s███%s\n'    "$C_NUM" "$R" "$C_TXT" "$R" "$(cor "$DV_COR_INFO")" "$R"
    item 0 "Voltar"
    ler "O que quer pintar?"
    case "$RESP" in
      1) alvo=DV_COR_NOME ;; 2) alvo=DV_COR_PASTA ;; 3) alvo=DV_COR_SIMBOLO ;;
      4) alvo=DV_COR_DETALHE ;; 5) alvo=DV_COR_INFO ;;
      0) return ;; *) continue ;;
    esac
    if escolher_cor "ESCOLHA A COR"; then
      printf -v "$alvo" '%s' "$ESCOLHA"; DV_TEMA="Personalizado"; dvcl_salvar
    fi
  done
}

previa() {
  clear; dvcl_banner; dvcl_info; mostrar_prompt
  echo; aviso "É assim que o seu Termux vai abrir"
}

aplicar() {
  instalar_bloco
  checar_shell
  dvcl_salvar
  clear
  ok "Personalização aplicada!"
  aviso "Para mudar de novo é só digitar: ${C_OK}dvcl${R}"
  sleep 2
  clear
  exec bash
}

restaurar() {
  cabecalho; secao "RESTAURAR"
  item 1 "Voltar o Termux ao original (guarda as suas escolhas)"
  item 2 "Desinstalar tudo (apaga escolhas e o comando dvcl)"
  item 0 "Voltar"
  ler "Escolha:"
  case "$RESP" in
    1) tirar_bloco; ok "Termux voltou ao original"; aviso "Para personalizar de novo: dvcl"; sleep 2; clear; exec bash ;;
    2)
      sim_nao "Tem certeza que quer apagar tudo?" || return
      tirar_bloco; rm -f "$PREFIX/bin/dvcl"; rm -rf "$DIR"
      ok "DVCL Personalização removido"; sleep 2; clear; exec bash ;;
  esac
}

atualizar_script() {
  cabecalho; secao "ATUALIZAR O DVCL PERSONALIZAÇÃO"
  command -v git >/dev/null 2>&1 || instalar_pacote git
  local tmp="$DIR/.atualizacao"
  rm -rf "$tmp"
  aviso "Baixando a versão mais nova..."
  if git clone --depth 1 "$REPO" "$tmp" >/dev/null 2>&1 && [ -f "$tmp/nucleo.sh" ]; then
    cp -f "$tmp/dvcl.sh" "$tmp/nucleo.sh" "$DIR/"
    rm -rf "$tmp"
    ok "Atualizado! Suas escolhas foram mantidas."
    sleep 2
    exec bash "$DIR/dvcl.sh"
  else
    rm -rf "$tmp"; erro "Não consegui baixar. Confira sua internet."; pausa
  fi
}

ajuda() {
  cabecalho; secao "COMANDOS"
  printf '  %sdvcl%s              abre este menu\n' "$C_OK" "$R"
  printf '  %sdvcl --previa%s     mostra como está o Termux\n' "$C_OK" "$R"
  printf '  %sdvcl --aplicar%s    aplica e reabre o Termux\n' "$C_OK" "$R"
  printf '  %sdvcl --temas%s      abre direto os temas\n' "$C_OK" "$R"
  printf '  %sdvcl --nome%s       muda só o nome\n' "$C_OK" "$R"
  printf '  %sdvcl --pacotes%s    verifica e atualiza pacotes\n' "$C_OK" "$R"
  printf '  %sdvcl --atualizar%s  baixa a versão mais nova\n' "$C_OK" "$R"
  printf '  %sdvcl --restaurar%s  volta o Termux ao original\n' "$C_OK" "$R"
  printf '  %sdvcl --ajuda%s      mostra esta lista\n' "$C_OK" "$R"
  secao "DICAS"
  aviso "Tudo que você muda já fica salvo na hora"
  aviso "Nomes curtos ficam maiores na tela"
  aviso "Deitar o celular deixa o nome mais largo"
  aviso "Suas escolhas ficam em ~/.dvcl/config"
  secao "CRÉDITOS"
  aviso "DVCL Personalização por DOCTOR VALEYARD"
  aviso "Canal: whatsapp.com/channel/0029VbEHp6CFHWpymLOJGZ28"
}

menu_principal() {
  while true; do
    cabecalho; status
    secao "SEU NOME NA TELA"
    item 01 "Mudar meu nome"
    item 02 "Modelos prontos (temas completos)"
    item 03 "Estilo da letra (galeria)"
    item 04 "Cores do nome"
    item 05 "Moldura do nome"
    item 06 "Frase de boas-vindas"
    item 07 "Informações (data, hora, aparelho)"
    secao "PROMPT (O LUGAR DO \$)"
    item 08 "Estilo do prompt"
    item 09 "Símbolo (trocar o \$)"
    item 10 "Cores do prompt"
    secao "VER E APLICAR"
    item 11 "Pré-visualizar tudo"
    item 12 "Aplicar e abrir o Termux novo"
    secao "SISTEMA"
    item 13 "Verificar e atualizar pacotes"
    item 14 "Atualizar o DVCL Personalização"
    item 15 "Restaurar o Termux original"
    item 16 "Ajuda e comandos"
    item 00 "Sair (aplica e abre o Termux novo)"
    ler "Escolha uma opção:"
    case "$RESP" in
      1) mudar_nome ;;          2) menu_temas ;;        3) menu_fontes ;;
      4) menu_cores_nome ;;     5) menu_moldura ;;      6) menu_frase ;;
      7) menu_info ;;           8) menu_estilo_prompt ;; 9) menu_simbolo ;;
      10) menu_cores_prompt ;;  11) previa; pausa ;;    12) aplicar ;;
      13) cabecalho; verificar_deps completo; pausa ;;
      14) atualizar_script ;;   15) restaurar ;;        16) ajuda; pausa ;;
      0) aplicar ;;
      *) erro "Opção inválida"; sleep 1 ;;
    esac
  done
}

primeira_vez() {
  cabecalho
  echo
  aviso "Primeira vez por aqui! Vou preparar tudo pra você."
  secao "1/4  PERMISSÕES"
  permissoes
  secao "2/4  PACOTES"
  verificar_deps completo
  secao "3/4  INSTALANDO"
  instalar_arquivos
  dvcl_padrao; dvcl_salvar
  instalar_bloco
  ok "Arquivos instalados em ~/.dvcl"
  ok "Comando ${C_OK}dvcl${R} criado (abre este menu quando quiser)"
  secao "4/4  SEU NOME"
  aviso "Agora é só colocar o seu nome e escolher um modelo"
  pausa
  mudar_nome
  menu_temas
}

# ══════════════ INÍCIO ══════════════

[ -d "/data/data/com.termux" ] || aviso "Atenção: este script foi feito para o Termux (Android)."

instalar_arquivos
if ! . "$DIR/nucleo.sh" 2>/dev/null; then
  . "$ORIGEM/nucleo.sh" 2>/dev/null || { erro "Arquivo nucleo.sh não encontrado. Baixe de novo o repositório."; exit 1; }
fi

if [ ! -f "$DVCL_CFG" ]; then
  primeira_vez
else
  dvcl_carregar
  verificar_deps rapido
fi

case "$1" in
  --previa|-p)    previa; exit 0 ;;
  --aplicar|-a)   aplicar ;;
  --temas|-t)     menu_temas; aplicar ;;
  --nome|-n)      mudar_nome; aplicar ;;
  --pacotes|-d)   cabecalho; verificar_deps completo; exit 0 ;;
  --atualizar|-u) atualizar_script ;;
  --restaurar|-r) restaurar; exit 0 ;;
  --ajuda|-h)     ajuda; exit 0 ;;
esac

menu_principal
