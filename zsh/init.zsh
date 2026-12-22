typeset _nes_zsh_dir=${${(%):-%N}:A:h}
for _nes_zsh_module in git navigation tools development functions; do
  source "$_nes_zsh_dir/$_nes_zsh_module.zsh"
done

HISTFILE=${HISTFILE:-$HOME/.zsh_history}
HISTSIZE=50000
SAVEHIST=50000
setopt HIST_IGNORE_ALL_DUPS HIST_FIND_NO_DUPS SHARE_HISTORY

if command -v fzf >/dev/null && _nes_fzf_init=$(fzf --zsh 2>/dev/null); then
  eval "$_nes_fzf_init"
elif command -v fzf >/dev/null; then
  [[ -r /usr/share/doc/fzf/examples/key-bindings.zsh ]] && source /usr/share/doc/fzf/examples/key-bindings.zsh
  [[ -r /usr/share/doc/fzf/examples/completion.zsh ]] && source /usr/share/doc/fzf/examples/completion.zsh
fi

command -v direnv >/dev/null && eval "$(direnv hook zsh)"
command -v zoxide >/dev/null && eval "$(zoxide init zsh)"

if command -v starship >/dev/null; then
  if [[ -z "${STARSHIP_CONFIG:-}" && ! -e "${XDG_CONFIG_HOME:-$HOME/.config}/starship.toml" ]]; then
    export STARSHIP_CONFIG="${_nes_zsh_dir:h}/starship.toml"
  fi
  eval "$(starship init zsh)"
fi

unset _nes_zsh_dir _nes_zsh_module _nes_fzf_init
