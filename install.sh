#!/usr/bin/env bash
# Sets up dotfiles that should work on any system

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"

# vim
if ! grep -q "source.*dotfiles/.vimrc" ~/.vimrc 2>/dev/null; then
    echo "source $DOTFILES_DIR/.vimrc" >> ~/.vimrc
    echo "Added source for .vimrc"
fi
mkdir -p ~/.vim/swp

# tmux
if ! grep -q "source.*dotfiles/.tmux.conf" ~/.tmux.conf 2>/dev/null; then
    echo "source-file $DOTFILES_DIR/.tmux.conf" >> ~/.tmux.conf
    echo "Added source for .tmux.conf"
fi

# claude code hooks (colour tmux window tabs by Claude session state)
"$DOTFILES_DIR/claude_tmux/setup_claude_hooks.sh"

# aliases
if ! grep -q "source.*dotfiles/aliases.sh" ~/.zshrc 2>/dev/null; then
    echo "source $DOTFILES_DIR/aliases.sh" >> ~/.zshrc
    echo "Added source for aliases.sh to ~/.zshrc"
fi

# git (asks first, as this sets the name and email on your commits)
read -rp "Set global git identity to dltn? [y/N] " answer < /dev/tty
if [[ $answer == [Yy]* ]]; then
    "$DOTFILES_DIR/setup_git_config.sh"
fi
