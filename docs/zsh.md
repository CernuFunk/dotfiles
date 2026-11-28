# zsh / oh-my-zsh

`.zshrc` è comune ad Arch (KDE) e Artix (Sway); le differenze stanno in
`zsh/<distro>.zsh`.

## File

| Repo | Destinazione (symlink) |
|------|------------------------|
| `.zshrc` | `~/.zshrc` |
| `zsh/artix.zsh`, `zsh/arch.zsh` | (letti da `.zshrc`, nessun symlink) |
| `.profile` | `~/.profile` e `~/.zprofile` |
| `oh-my-zsh/custom/alias.zsh` | `~/.oh-my-zsh/custom/alias.zsh` |
| `oh-my-zsh/custom/.zshenv` | `~/.oh-my-zsh/custom/.zshenv` |

```sh
ln -s dotfiles/.zshrc ~/.zshrc
```

## Config per distro

`.zshrc` legge `ID` da `/etc/os-release` (`arch` o `artix`) e carica
`~/dotfiles/zsh/$ID.zsh`, se esiste, **prima** di oh-my-zsh: lì si possono
aggiungere plugin con `plugins+=(...)`, variabili e `PATH` propri della macchina.

- `zsh/artix.zsh`: ROCm (`/opt/rocm/bin`).
- `zsh/arch.zsh`: ancora da riempire con le differenze del `~/.zshrc` originale di Arch.

Regola: in `.zshrc` va solo ciò che vale su entrambe le macchine.

## Note

- `.zshrc` carica oh-my-zsh (tema `fwalch`), poi `custom/.zshenv`
  (PATH, RVM, pyenv, `.secrets`) e in fondo `mise activate zsh` (vedi `mise.md`).
- `oh-my-zsh/custom/.zshenv` non finisce in `.zsh`, quindi oh-my-zsh non lo carica
  da solo: è `.zshrc` a fare `source` esplicito.
