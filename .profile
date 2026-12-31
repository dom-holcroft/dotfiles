. "$HOME/.cargo/env"

export PATH=$PATH:/usr/local/go/bin
export PKG_CONFIG_PATH=/usr/local/lib/pkgconfig:$PKG_CONFIG_PATH
export PKG_CONFIG_PATH=/usr/local/lib64/pkgconfig:$PKG_CONFIG_PATH
export PKG_CONFIG_PATH=/usr/local/share/pkgconfig:$PKG_CONFIG_PATH
export LD_LIBRARY_PATH=/usr/local/lib/:$LD_LIBRARY_PATH
export LD_LIBRARY_PATH=/usr/local/lib64/:$LD_LIBRARY_PATH

[ -f "/home/dominic/.ghcup/env" ] && . "/home/dominic/.ghcup/env" # ghcup-env
. "$HOME/.local/bin/env"


# Added by Antigravity CLI installer
export PATH="/home/dominic/.local/bin:$PATH"
