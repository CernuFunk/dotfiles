# mise: shims per shell non interattive e per la sessione grafica
# (le shell zsh interattive usano `mise activate` in ~/.zshrc)
export PATH="$HOME/.local/share/mise/shims:$PATH"

# Script per far partire sway alla login

if [ -z $DISPLAY ] && [ "$(tty)" = "/dev/tty1" ]; then
    export _JAVA_AWT_WM_NONREPARENTING=1
    # Necessari a xdg-desktop-portal per scegliere sway-portals.conf (backend wlr)
    export XDG_CURRENT_DESKTOP=sway
    export XDG_SESSION_TYPE=wayland
    # Il dbus-daemon di sessione è avviato a parte (OpenRC) ma l'indirizzo non
    # viene esportato: senza, Brave/Chromium non trova mako e disegna le
    # notifiche in finestre proprie che sway mette in tiling.
    [ -S "$XDG_RUNTIME_DIR/bus" ] && export DBUS_SESSION_BUS_ADDRESS="unix:path=$XDG_RUNTIME_DIR/bus"
    # Log su file mantenuto; rimosso -d (debug) introdotto per un vecchio
    # problema di tastiera. Se si ripresenta, rimettere: exec sway -d
    exec sway >sway.log 2>&1
fi

# Add RVM to PATH for scripting. Make sure this is the last PATH variable change.
export PATH="$PATH:$HOME/.rvm/bin"

[[ -s "$HOME/.rvm/scripts/rvm" ]] && source "$HOME/.rvm/scripts/rvm" # Load RVM into a shell session *as a function*

export PYENV_ROOT="$HOME/.pyenv"
export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init -)"
