# Nes dotfiles

Portable Zsh aliases, a plain-text Starship theme, and shared Git and Emacs
defaults for the NexOS Nes flavors.

Run `./install` from a permanent checkout. It links the bundle into
`${XDG_CONFIG_HOME:-$HOME/.config}/nes-dotfiles`.

Add this line to `~/.zshrc` to load the aliases and initialize fzf, direnv,
zoxide, and Starship when available. Starship uses the bundled theme when the
account has no theme of its own.

```zsh
source "${XDG_CONFIG_HOME:-$HOME/.config}/nes-dotfiles/zsh/init.zsh"
```

To use the Git defaults and ignore patterns, add the include and choose the
ignore file as your global default.

```sh
nes_dotfiles="${XDG_CONFIG_HOME:-$HOME/.config}/nes-dotfiles"
git config --global --add include.path "$nes_dotfiles/git/config"
git config --global core.excludesFile "$nes_dotfiles/git/ignore"
```

To use the Emacs defaults, add this to your Emacs init file.

```elisp
(load (expand-file-name "nes-dotfiles/emacs/defaults.el"
                        (or (getenv "XDG_CONFIG_HOME") "~/.config")))
```
