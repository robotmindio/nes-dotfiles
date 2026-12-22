# Nes dotfiles

Portable Zsh aliases and functions, a plain-text Starship theme, and shared Git
and Emacs defaults for the NexOS Nes flavors. The bundle also includes optional
OpenSSH keepalive settings, a Leiningen user profile, and an Emacs user service.

Run `./install` from a permanent checkout. It links the bundle into
`${XDG_CONFIG_HOME:-$HOME/.config}/nes-dotfiles`.

Add this line to `~/.zshrc` for shell history, navigation and development
shortcuts, and integration with fzf, direnv, zoxide, and Starship. Starship uses
the bundled theme when the account has no theme of its own.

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

To use the optional SSH defaults, include the bundle's `ssh/config` from
`~/.ssh/config` after your host-specific entries. To use the Leiningen profile,
copy or merge `lein/profiles.clj` into `~/.lein/profiles.clj`.

To run the Emacs daemon on login, enable the optional user unit with
`systemctl --user enable --now "$nes_dotfiles/systemd/emacs.service"`.

## Coding agents

[`AGENTS.md`](AGENTS.md) is the shared working guide. Copy it into a repository
or into the active Codex configuration directory, which defaults to
`~/.codex`. For a Claude Code repository, put `CLAUDE.md` next to `AGENTS.md`
to import the same rules. For Claude Code user guidance, use the contents of
`AGENTS.md` in `~/.claude/CLAUDE.md`.
