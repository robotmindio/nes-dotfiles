# shellcheck shell=bash
mk() {
  mkdir -- "$1" && cd -- "$1" || return
}

calc() {
  printf '%s\n' "$*" | bc -l
}

grao() {
  git remote add origin "$1"
}

grevert() {
  git revert --no-commit "$1"
}

csv() {
  column -t -s, -- "$@" | less -F -S -X -K
}

fe() {
  local file
  file=$(fzf) || return
  [[ -n "$file" ]] && emacs -- "$file"
}

fcd() {
  local directory
  directory=$(fd --type d | fzf) || return
  [[ -n "$directory" ]] || return 1
  cd -- "$directory" || return
}

fbr() {
  local branch
  branch=$(git for-each-ref --format='%(refname:short)' refs/heads | fzf) || return
  [[ -n "$branch" ]] && git switch -- "$branch"
}

fdl() {
  local container
  container=$(docker ps --format '{{.Names}}' | fzf) || return
  [[ -n "$container" ]] && docker logs -f -- "$container"
}

fssh() {
  local host
  [[ -r "$HOME/.ssh/config" ]] || return 1
  host=$(awk 'tolower($1)=="host" {
    for (i=2; i<=NF && $i !~ /^#/; i++)
      if ($i !~ /[*?!]/) print $i
  }' "$HOME/.ssh/config" | fzf) || return
  [[ -n "$host" ]] && ssh -- "$host"
}

zsh-profile() {
  time zsh -i -c exit
}
