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
