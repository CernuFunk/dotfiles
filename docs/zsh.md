# zsh / oh-my-zsh

Config comune ad Arch (KDE) e Artix (Sway).

## File

| Repo | Destinazione (symlink) |
|------|------------------------|
| `.zshrc` | `~/.zshrc` |
| `.profile` | `~/.profile` e `~/.zprofile` |
| `oh-my-zsh/custom/alias.zsh` | `~/.oh-my-zsh/custom/alias.zsh` |
| `oh-my-zsh/custom/.zshenv` | `~/.oh-my-zsh/custom/.zshenv` |

```sh
ln -s dotfiles/.zshrc ~/.zshrc
```

## Note

- `.zshrc` carica oh-my-zsh (tema `fwalch`), poi `custom/.zshenv`
  (PATH, RVM, pyenv, `.secrets`) e in fondo `mise activate zsh` (vedi `mise.md`).
- `oh-my-zsh/custom/.zshenv` non finisce in `.zsh`, quindi oh-my-zsh non lo carica
  da solo: è `.zshrc` a fare `source` esplicito.
- `/opt/rocm/bin` nel `PATH` serve solo dove è installato ROCm; altrove è innocuo.
