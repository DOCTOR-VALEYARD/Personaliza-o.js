<div align="center">

```
 ___ __   __ ___  _
|   \\ \ / // __|| |
| |) |\ V /| (__ | |__
|___/  \_/  \___||____|
   P E R S O N A L I Z A Ç Ã O
```

# DVCL PERSONALIZAÇÃO

**Deixe o seu Termux com a sua cara: o seu nome em letras gigantes, cores em degradê, molduras e um prompt só seu.**

![Versão](https://img.shields.io/badge/versão-1.0.0-blueviolet?style=for-the-badge)
![Termux](https://img.shields.io/badge/Termux-Android-black?style=for-the-badge&logo=android)
![Bash](https://img.shields.io/badge/feito%20em-Bash-4EAA25?style=for-the-badge&logo=gnubash&logoColor=white)
![Grátis](https://img.shields.io/badge/preço-grátis-00c853?style=for-the-badge)

por **DOCTOR VALEYARD**

</div>

---

## ⚡ Instalação (copie e cole no Termux)

Um comando só: ele atualiza o Termux, baixa tudo que falta, pede a permissão e já abre o menu.

```bash
pkg update -y && pkg install -y git && cd ~ && rm -rf Personaliza-o.js && git clone https://github.com/DOCTOR-VALEYARD/Personaliza-o.js && cd Personaliza-o.js && bash dvcl.sh
```

Quando aparecer a janela de permissão, toque em **PERMITIR**.

Depois de instalado, é só digitar **`dvcl`** para abrir o menu de novo quando quiser.

---

## ✨ O que ele faz

| Recurso | Detalhes |
|---|---|
| 🅰️ **Seu nome em letras grandes** | Até **30 estilos de letra**, com galeria mostrando o seu nome em cada um |
| 🎨 **Cores** | Cor única (17 cores ou qualquer uma das 256), **14 degradês** prontos ou monte o seu |
| ↔️ **Degradê** | Na horizontal (→) ou na vertical (↓) |
| 🖼️ **Molduras** | **11 molduras**: caixa simples, dupla, redonda, grossa, pontilhada, blocos, hacker e mais |
| 🧩 **Modelos prontos** | **18 temas completos** que mudam tudo de uma vez |
| 💲 **Prompt com o seu nome** | O `$` vira o seu nome, com a **pasta onde você está** na frente |
| 🔣 **Símbolo do prompt** | 20 símbolos (❯ ➤ ➜ λ ⚡ ☠ ★ ♛ ✦ ♆ …) ou digite o seu |
| 🪄 **10 estilos de prompt** | Clássico, hacker em 2 linhas, com hora, caixa dupla, elegante… |
| 🌈 **Cores do prompt** | Cor separada para o nome, a pasta, o símbolo e os detalhes |
| 📅 **Informações** | Boas-vindas, frase sua, dia da semana, data, hora, aparelho e Android |
| 🔄 **Atualiza sozinho** | Verifica o que falta, baixa e atualiza os pacotes desatualizados |
| ♻️ **Restaurar** | Volta o Termux ao original quando quiser |

---

## 🖥️ Como fica

```
╭────────────────────────────────╮
│  ____   ___   ____ _____ ___   │
│ |  _ \ / _ \ / ___|_   _/ _ \  │
│ | | | | | | | |     | || | | | │
│ | |_| | |_| | |___  | || |_| | │
│ |____/ \___/ \____| |_| \___/  │
╰────────────────────────────────╯
──────────────────────────────────
 ❯ Bem-vindo(a), DOCTOR
 ❯ Bem-vindo ao seu Termux
 ❯ Domingo, 29/11/2026  •  14:00
 ❯ Moto G  •  Android 13
──────────────────────────────────

DOCTOR ~/storage/downloads ❯
```

*(no Termux tudo aparece colorido, com o degradê que você escolher)*

---

## 💲 Estilos de prompt

```
 1  Clássico ............  Nome ~/pasta ❯
 2  Hacker 2 linhas .....  ┌──(Nome)-[~/pasta]
                           └─❯
 3  Colchetes ...........  [Nome]─[~/pasta] ❯
 4  Seta ................  Nome ➜ ~/pasta ❯
 5  Com hora ............  [14:00] Nome : ~/pasta ❯
 6  Elegante 2 linhas ...  ╭─ Nome em ~/pasta
                           ╰─❯
 7  Minimalista .........  Nome:~/pasta❯
 8  Caixa dupla .........  ╔═[Nome]═[~/pasta]
                           ╚═❯
 9  Moderno .............  ⟦ Nome ⟧ ~/pasta
                            ❯
10  Barras ..............  ▌Nome▐ ~/pasta ❯
```

---

## 🧩 Temas prontos

| | | |
|---|---|---|
| 💚 Hacker Matrix | 🔥 Fogo do Inferno | 🌊 Oceano Profundo |
| ⚡ Neon Cyber | 🦇 Gótico Roxo | 🩸 Sangue |
| ❄️ Gelo Polar | 👑 Ouro Real | 🌈 Arco-íris |
| 🌌 Galáxia | ⚪ Minimalista | ☢️ Tóxico |
| 🌅 Pôr do Sol | 🍬 Rosa Chiclete | 🖥️ Terminal Clássico |
| 🌠 Aurora Boreal | ⚔️ Pagga Brutal | ♾️ Mono Elegante |

---

## 📋 Menu

```
── SEU NOME NA TELA ──────────────
  [01] Mudar meu nome
  [02] Modelos prontos (temas completos)
  [03] Estilo da letra (galeria)
  [04] Cores do nome
  [05] Moldura do nome
  [06] Frase de boas-vindas
  [07] Informações (data, hora, aparelho)
── PROMPT (O LUGAR DO $) ─────────
  [08] Estilo do prompt
  [09] Símbolo (trocar o $)
  [10] Cores do prompt
── VER E APLICAR ─────────────────
  [11] Pré-visualizar tudo
  [12] Aplicar e abrir o Termux novo
── SISTEMA ───────────────────────
  [13] Verificar e atualizar pacotes
  [14] Atualizar o DVCL Personalização
  [15] Restaurar o Termux original
  [16] Ajuda e comandos
  [00] Sair (aplica e abre o Termux novo)
```

---

## ⌨️ Comandos

| Comando | O que faz |
|---|---|
| `dvcl` | Abre o menu |
| `dvcl --previa` | Mostra como o Termux está |
| `dvcl --aplicar` | Aplica e reabre o Termux |
| `dvcl --temas` | Abre direto os temas |
| `dvcl --nome` | Muda só o nome |
| `dvcl --pacotes` | Verifica e atualiza os pacotes |
| `dvcl --atualizar` | Baixa a versão mais nova (mantém suas escolhas) |
| `dvcl --restaurar` | Volta o Termux ao original |
| `dvcl --ajuda` | Lista de comandos |

---

## 🔄 Atualizar

Já tem instalado? Só digite:

```bash
dvcl --atualizar
```

As suas escolhas continuam salvas.

---

## 📦 O que ele instala sozinho

O script confere cada um. Se faltar, ele baixa. Se estiver desatualizado, ele atualiza.

| Pacote | Para quê |
|---|---|
| `figlet` | Letras grandes |
| `toilet` | Letras extras (futurista, mono, relevo…) |
| `gawk` | Degradê e molduras |
| `ncurses-utils` | Medir o tamanho da tela |
| `git` | Baixar e atualizar o script |
| `unzip` | Arquivos compactados |

---

## ❓ Dúvidas

**O nome ficou quebrado em várias linhas.**
Use um nome mais curto ou uma letra pequena (Pequena, Mini, Sombra pequena). Deitar o celular também ajuda.

**Apareceram quadradinhos no lugar de alguns símbolos.**
A fonte do seu Termux não tem aquele símbolo. Escolha outro no menu **[09]**.

**Quero o Termux original de volta.**
`dvcl --restaurar` → opção 1. As suas escolhas ficam guardadas para quando quiser voltar.

**Meu Termux usa zsh.**
O DVCL funciona no bash. Na hora de aplicar, ele pergunta se você quer trocar.

---

## 📁 Arquivos

```
Personaliza-o.js/
├── dvcl.sh      → menu, instalação e atualização
├── nucleo.sh    → desenha o nome, as informações e o prompt
└── README.md
```

Depois de instalado, tudo fica em `~/.dvcl/` e as suas escolhas em `~/.dvcl/config`.

---

<div align="center">

### Feito por DOCTOR VALEYARD

[![Canal no WhatsApp](https://img.shields.io/badge/Canal-WhatsApp-25D366?style=for-the-badge&logo=whatsapp&logoColor=white)](https://whatsapp.com/channel/0029VbEHp6CFHWpymLOJGZ28)
[![GitHub](https://img.shields.io/badge/GitHub-DOCTOR--VALEYARD-181717?style=for-the-badge&logo=github)](https://github.com/DOCTOR-VALEYARD)

⭐ Gostou? Deixa uma estrela no repositório!

</div>
