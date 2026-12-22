# shellcheck shell=bash
alias c='cd'
alias pw='pwd'
alias -- -='cd -'

if command -v eza >/dev/null 2>&1; then
  alias l='eza -lah --git'
  alias ll='eza -lh --git'
  alias lt='eza -lah --tree --level=2'
  alias llt='eza -lah --tree --level=3'
  alias la='eza -a'
else
  alias l='ls -lah'
  alias ll='ls -lh'
  alias la='ls -a'
fi
