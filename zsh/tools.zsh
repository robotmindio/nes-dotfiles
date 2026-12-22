# shellcheck shell=bash
alias xmkdir='mkdir -p'
alias rmreal='command rm'

if command -v bat >/dev/null 2>&1; then
  alias xcat='bat --paging=never'
elif command -v batcat >/dev/null 2>&1; then
  alias bat='batcat'
  alias xcat='batcat --paging=never'
fi

if ! command -v fd >/dev/null 2>&1 && command -v fdfind >/dev/null 2>&1; then
  alias fd='fdfind'
fi

command -v duf >/dev/null 2>&1 && alias xdf='duf'
command -v dust >/dev/null 2>&1 && alias xdu='dust'
command -v htop >/dev/null 2>&1 && alias xtop='htop'
command -v procs >/dev/null 2>&1 && alias xps='procs'
command -v trash-put >/dev/null 2>&1 && alias xrm='trash-put'
