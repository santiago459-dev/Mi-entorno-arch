#
# ~/.bash_profile
#
# Inicia gnome-keyring para manejar contraseñas (login/secrets/ssh)

eval $(gnome-keyring-daemon --start --components=secrets,pkcs11,ssh,gpg)
export SSH_AUTH_SOCK

# Rutas donde el sistema busca ejecutables (Neovim LSP usa esto)

export PATH="$HOME/.local/share/nvim/mason/bin:$HOME/.local/bin:/usr/local/bin:/usr/bin:/bin" 

# Navegador por defecto Hace que Brave use gnome-keyring para contraseñas

export BROWSER="brave"      
export BRAVE_PASSWORD_STORE="gnome" 


[[ -f ~/.bashrc ]] && . ~/.bashrc
. "$HOME/.cargo/env"

echo "false" > /tmp/.sddm_active
