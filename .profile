# Script per far partire sway alla login

if [ -z $DISPLAY ] && [ "$(tty)" = "/dev/tty1" ]; then
    export _JAVA_AWT_WM_NONREPARENTING=1
    # Necessari a xdg-desktop-portal per scegliere sway-portals.conf (backend wlr)
    export XDG_CURRENT_DESKTOP=sway
    export XDG_SESSION_TYPE=wayland
    # Log su file mantenuto; rimosso -d (debug) introdotto per un vecchio
    # problema di tastiera. Se si ripresenta, rimettere: exec sway -d
    exec sway >sway.log 2>&1
fi
export VOLTA_HOME="$HOME/.volta"
export PATH="$VOLTA_HOME/bin:$PATH"

# Add RVM to PATH for scripting. Make sure this is the last PATH variable change.
export PATH="$PATH:$HOME/.rvm/bin"

[[ -s "$HOME/.rvm/scripts/rvm" ]] && source "$HOME/.rvm/scripts/rvm" # Load RVM into a shell session *as a function*

export PYENV_ROOT="$HOME/.pyenv"
export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init -)"
