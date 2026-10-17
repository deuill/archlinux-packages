# Disable greeting text.
set fish_greeting

# Enable Vi keybindings.
set fish_key_bindings fish_vi_key_bindings

# Include local configuration.
if [ -e $HOME/.config/fish/config.local ]
    source $HOME/.config/fish/config.local
end

# Set default theme.
source $HOME/.config/fish/themes/deuill-mono.fish

# Custom function definitions.
source $HOME/.config/fish/functions/*.fish

# Defaults for GPG.
set -e SSH_AGENT_PID
set -x SSH_AUTH_SOCK $XDG_RUNTIME_DIR/gnupg/S.gpg-agent.ssh
set -x GPG_TTY (tty)

gpg-connect-agent updatestartuptty /bye >/dev/null
