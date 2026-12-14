# Desktop Sway (Artix Linux + OpenRC)

Configurazione valida solo per il sistema Artix. Su Arch il desktop è KDE.

## File

| Repo | Destinazione (symlink) |
|------|------------------------|
| `sway/config` | `~/.config/sway/config` |
| `waybar/config`, `waybar/style.css` | `~/.config/waybar/` |
| `mako/config` | `~/.config/mako/config` |
| `scripts/screenshot-notify` | `~/.local/bin/screenshot-notify` |
| `scripts/mako-dnd` | `~/.local/bin/mako-dnd` |
| `.profile` | `~/.profile` |

## Avvio

`.profile` avvia sway al login su `tty1` (niente display manager), esportando
`XDG_CURRENT_DESKTOP=sway` e `XDG_SESSION_TYPE=wayland`. L'output va in `~/sway.log`
(sovrascritto ad ogni login).

## Pacchetti richiesti

```sh
sudo pacman -S sway waybar mako fuzzel alacritty grim slurp wl-clipboard libnotify \
               swaylock xdg-desktop-portal xdg-desktop-portal-wlr xdg-desktop-portal-gtk \
               polkit-gnome
```

## Autenticazione polkit

- Sway non avvia un agente polkit da solo (KDE invece usa `polkit-kde-agent`).
- `sway/config` lancia `polkit-gnome-authentication-agent-1` all'avvio.
- Senza agente, `pkexec` e gli installer grafici falliscono con errore 127
  ("no polkit authentication agent") invece di chiedere la password.
- Verifica: `pgrep -af polkit-gnome` deve mostrare l'agente in esecuzione.

## Portal e screen sharing

- Il bus di sessione dbus, pipewire e wireplumber girano come servizi utente OpenRC.
- sway esegue `dbus-update-activation-environment` all'avvio per passare
  `WAYLAND_DISPLAY`/`XDG_CURRENT_DESKTOP` ai servizi attivati via dbus.
- `/usr/share/xdg-desktop-portal/sway-portals.conf` (fornito da sway) usa `wlr` per
  ScreenCast/Screenshot e `gtk` per il resto: serve `xdg-desktop-portal-wlr` installato.
- Verifica: condivisione schermo da Chrome/Slack, oppure
  `busctl --user tree org.freedesktop.portal.Desktop`.

## Notifiche (mako) e DBUS_SESSION_BUS_ADDRESS

- Il dbus-daemon di sessione (OpenRC) ascolta su `$XDG_RUNTIME_DIR/bus` ma nessuno
  esporta `DBUS_SESSION_BUS_ADDRESS`: `.profile` lo esporta prima di `exec sway`.
- GLib (`notify-send`, `gdbus`) trova il bus anche senza variabile; Chromium/Brave no:
  senza, disegnano le notifiche in una finestra propria (app_id e titolo vuoti) che
  sway mette in tiling.
- Verifica: `tr '\0' '\n' < /proc/$(pgrep -xo brave)/environ | grep DBUS` e una
  `new Notification("Test")` dalla console di Brave deve comparire in mako.
- Stile di `mako/config` allineato a waybar (petrolio scuro, accenti teal), icone
  Papirus, font Adwaita Sans. Nel `format` i `%` letterali vanno scritti `%%`.
- Modalità `dnd` (`invisible=1`): le notifiche arrivano ma non vengono mostrate.
- `scripts/mako-dnd` fa il toggle e notifica waybar con `RTMIN+8`; il modulo
  `custom/dnd` mostra una campanella barrata gialla solo quando dnd è attivo
  (clic per disattivare).

## Blocco schermo

- Nessun lock automatico per inattività (scelta voluta, niente swayidle).
- `$mod+Escape` blocca manualmente con `swaylock`.

## Scorciatoie aggiunte rispetto al default

- `$mod+d` / `$mod+m` → fuzzel
- `$mod+Shift+s` → screenshot di un'area (salvato in `~/Pictures/Screenshots`, path negli appunti)
- `$mod+Escape` → lock
- `$mod+n` → toggle "non disturbare" di mako (`mako-dnd toggle`)
- `$mod+Shift+n` → chiude tutte le notifiche
