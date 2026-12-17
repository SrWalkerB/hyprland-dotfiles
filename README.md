# Meu setup do Hyprland (Arch Linux)

Configuração pessoal do [Hyprland](https://hypr.land) (config nova em **Lua**, Hyprland 0.57+), com visual escuro azul-marinho e ciano, barra em blocos separados, painéis de clique e atalhos parecidos com Windows/GNOME.

## O que tem

- **Barra (waybar)** em blocos arredondados: workspaces, player de música, idioma do teclado, CPU/RAM, rede, volume, data/hora, bandeja escondida atrás de uma setinha, notificações, configurações e botão de desligar
- **Painel de Som** (clique no volume): saída, microfone, volume por app, troca de dispositivo
- **Painel do Sistema** (clique em CPU/RAM): CPU por núcleo, memória, GPU, discos, processos
- **Menu de apps** (rofi) com busca, ícones e descrição, abrindo com animação de subida
- Todos os menus (atalhos, janelas, área de transferência, áudio) no mesmo visual
- **Notificações** (dunst) em cartões arredondados
- Tela de bloqueio (hyprlock), bloqueio automático (hypridle), papel de parede (hyprpaper)
- Histórico da área de transferência com imagens (cliphist)
- Prints de área / tela inteira / com edição (grim + slurp + satty)
- Tema escuro em apps GTK e Qt
- Teclado ABNT2 (br) + us

## Principais atalhos

| Atalho | Ação |
|---|---|
| `SUPER + R` | Menu de apps |
| `SUPER + K` | **Lista com todos os atalhos** |
| `SUPER + Q` | Terminal (kitty) |
| `SUPER + E` | Arquivos (Dolphin) |
| `SUPER + I` | Configurações |
| `SUPER + C` | Fechar janela |
| `SUPER + F` / `SUPER + SHIFT + F` | Maximizar / tela cheia |
| `ALT + TAB` | Janelas abertas |
| `SUPER + V` | Histórico da área de transferência |
| `SUPER + SHIFT + S` | Print de uma área |
| `SUPER + ALT + ←/→` | Workspace anterior / próximo |
| `SUPER + 1..0` | Ir para o workspace |
| `SUPER + L` | Bloquear a tela |
| `SUPER + ESPAÇO` | Trocar layout do teclado (br / us) |

A lista completa fica em [`.config/hypr/keybinds.txt`](.config/hypr/keybinds.txt).

## Instalar numa máquina nova

```bash
git clone https://github.com/SrWalkerB/hyprland-dotfiles.git
cd hyprland-dotfiles
./install.sh          # instala pacotes + copia as configs (faz backup das antigas)
# ./install.sh --no-packages   # só copia as configs
```

Depois saia e entre de novo no Hyprland.

## Atualizar o repositório depois de mudar algo

```bash
cd ~/hyprland-dotfiles
./sync.sh                      # copia as configs atuais da home para cá
git add -A && git commit -m "ajustes" && git push
```

## Estrutura

- `.config/`: configs (hypr, waybar, rofi, wofi, dunst, gtk, qt6ct, portal)
- `.local/bin/`: scripts (painéis, menus, print, etc.)
- `files.txt`: lista do que é salvo/instalado
- `packages.txt`: pacotes do Arch necessários
