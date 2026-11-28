# mise — gestione runtime (sostituisce Volta)

Config comune ad Arch (KDE) e Artix (Sway).

## File

| Repo | Destinazione (symlink) |
|------|------------------------|
| `mise/config.toml` | `~/.config/mise/config.toml` |

```sh
sudo pacman -S mise        # Arch: extra · Artix: repo Arch [extra] abilitato
mkdir -p ~/.config/mise
ln -sfn ~/dotfiles/mise/config.toml ~/.config/mise/config.toml
mise install
```

## Attivazione shell

- **zsh interattiva** (`.zshrc`, in fondo): `eval "$(mise activate zsh)"` —
  cambia versione entrando nelle directory dei progetti.
- **login / sessione grafica** (`.profile`, in testa): shims in
  `~/.local/share/mise/shims` nel `PATH`, così anche app avviate da sway/KDE
  (es. editor, LSP) trovano `node`. È in testa perché `.profile` fa `exec sway`
  prima del resto: tutto ciò che sta dopo il blocco sway non arriva alla sessione.

Il plugin oh-my-zsh `volta` è stato rimosso da `plugins=(...)`.

## Versioni per progetto

mise legge `mise.toml`, `.tool-versions`, `.nvmrc`, `.node-version` e il campo
`packageManager` di `package.json` (yarn/pnpm, abilitato in
`idiomatic_version_file_enable_tools`). **Non** legge il campo `"volta"` di
`package.json`: nei progetti che lo usano serve un `.node-version`
(o `mise.toml`) con la stessa versione, es.:

```sh
echo 20.18.0 > .node-version
```

## CLI globali

Nessuna CLI npm globale di default (vercel e shopify rimossi: si usano per
progetto con `npx`/`pnpm dlx`). Se serve, al posto di `volta install <pkg>`:

```sh
mise use -g npm:<pacchetto>   # aggiorna mise/config.toml
```

## Pulizia Volta

`~/.volta` rimosso il 2026-11-28 su Artix. Sull'altra macchina: `rm -rf ~/.volta`.
