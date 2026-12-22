# Nord theme (https://www.nordtheme.com): set in the terminal emulator, whose colours vim picks up
echo "❄️  If you'd like to install Nord theme on your terminal emulator: https://www.nordtheme.com/ports"

# Download & install vimwiki plugin
# TODO: Add better package updating in this script
VIMWIKI_DIR=~/.vim/pack/plugins/start/vimwiki
if [ ! -d "$VIMWIKI_DIR" ]; then
    echo "Installing vimwiki to {$VIMWIKI_DIR}..."
    git clone https://github.com/vimwiki/vimwiki.git $VIMWIKI_DIR
fi

# Download & install tpm (tmux plugin manager)
# TODO: Add better package updating in this script
TPM_DIR=~/.tmux/plugins/tpm
if [ ! -d "$TPM_DIR" ]; then
    echo "Installing tpm to {$TPM_DIR}..."
    git clone https://github.com/tmux-plugins/tpm $TPM_DIR
fi
