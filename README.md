# dotfiles

## 🚀 One-line Installation

Simply clone and run the install script:

```bash
git clone https://github.com/yarikama/dotfiles.git ~/dotfiles && cd ~/dotfiles && ./install.sh
```

It installs the tools with Homebrew (macOS) or apt (Linux), moves any existing
config files aside as `*.pre-dotfiles`, and links each package into `$HOME`
with GNU Stow.

## Packages

| Package | Links to | What it is |
|---|---|---|
| `zsh` | `~/.zshrc`, `~/.zshenv`, `~/.p10k.zsh` | zinit, Powerlevel10k, fzf-tab, zoxide |
| `tmux` | `~/.tmux.conf` | `C-a` prefix, vi copy mode, sessions saved and restored (see below) |
| `nvim` | `~/.config/nvim` | LazyVim |
| `ghostty` | `~/.config/ghostty/config` | Terminal: font, theme, transparency |
| `lazygit` | `~/.config/lazygit/config.yml` | Git TUI colours, delta as its diff pager |
| `git` | `~/.config/git/config` | delta for `git diff` / `show` / `log -p`; identity stays in `~/.gitconfig` |

## tmux keys

The prefix is `C-a`. Status line on top shows the session and windows on the
left and battery (on machines that have one), CPU and time on the right.

- The session pill and the current window turn red while tmux waits for the key after the prefix,
  and the session pill turns yellow in copy mode.
- A background window's name turns cyan when it has new output and red when
  it rings the bell.
- Windows name themselves after the folder in a shell, `✻ folder` while Claude
  Code runs, and the program otherwise. A window renamed with `Prefix ,` keeps its name.
- With more than one pane, each pane's border shows its number, program and
  directory, and text in the panes you're not in is dimmed.

| Keys | Does |
|---|---|
| `Prefix` + `h` `j` `k` `l` | Move between panes |
| `Prefix` + `H` `J` `K` `L` | Resize the pane (hold to repeat) |
| `Prefix` + `\|` / `-` | Split side by side / top and bottom, in the same directory |
| `Prefix` + `c` | New window in the same directory |
| `Prefix` + `g` / `t` | Floating lazygit / shell in the current directory |
| `Prefix` + `[`, then `v` / `C-v`, `y` | Copy mode: select / block select, copy to the system clipboard |
| `Prefix` + `C-s` / `C-r` | Save / restore sessions (also saved every 15 minutes and restored when tmux starts) |
| `Prefix` + `r` | Reload the config |
| `Prefix` + `Space` | Menu of actions (which-key): windows, panes, sessions, lazygit, and more |
| `Prefix` + `?` / `/` | List every key with its description / describe the next key pressed |

Copying works over SSH too: tmux sends the text to Ghostty with OSC 52.

Ghostty's first window attaches to the most recent tmux session, or starts
tmux (restoring the last saved sessions) when it isn't running.

## Theme: Monokai Pro everywhere

| Where | How it matches |
|---|---|
| Ghostty | `theme = Monokai Pro`, background opacity 0.88 with blur |
| tmux | Hand-written status line in Monokai Pro hex colours, transparent background |
| Neovim | `monokai-pro.nvim` with a transparent background, so Ghostty's opacity still shows |
| Prompt (p10k) | Colours use ANSI palette slots, so they follow the terminal theme |
| Completion / `ls` | `vivid generate ansi` for `LS_COLORS`, which also uses palette slots |
| fzf / fzf-tab | `FZF_DEFAULT_OPTS` colours |
| lazygit | Theme colours in `config.yml` |
| delta (git diffs) | Monokai Extended syntax theme, Monokai Pro hex colours for files, hunks and line numbers |

To change theme later, change Ghostty's `theme`. The prompt and completion colours
follow it automatically; tmux, Neovim, fzf and lazygit carry their own colours.

## Platforms

- **macOS**: everything, including Ghostty and the JetBrains Mono Nerd Font.
- **Linux**: the same shell, tmux, Neovim and lazygit setup. Ghostty and fonts
  are not installed, because on a server the terminal runs on the machine you
  connect from. Options that only exist on macOS (titlebar style, P3 colour,
  blur) are ignored by Ghostty on Linux.
- **SSH**: Ghostty installs its terminfo on remote hosts on first connect, so
  tmux and Neovim work over SSH. The tmux battery segment only appears on
  machines that have a battery.

## After installing

1. Restart the terminal, or run `source ~/.zshrc`.
2. Open tmux and press `Prefix + I` to install the tmux plugins.
3. Open nvim; LazyVim installs the rest on first start.
4. Quit Ghostty fully (`Cmd + Q`) and reopen it so transparency and the titlebar
   style take effect.
