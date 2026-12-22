# shellcheck shell=bash
if command -v docker >/dev/null 2>&1; then
  alias docker-compose='docker compose'
  alias dl='docker logs'
  alias dlf='docker logs -f'
  alias dps='docker ps'
  alias dpsa='docker ps -a'
  alias dstop='docker stop'
  alias drm='docker rm'
  alias drun='docker run'
  alias dexec='docker exec -it'
  alias dbuild='docker build -t'
  alias dc='docker compose'
  alias dcu='docker compose up -d'
  alias dcd='docker compose down'
  alias dcl='docker compose logs'
  alias dclf='docker compose logs -f'
  alias dcr='docker compose run'
  alias dce='docker compose exec'
  alias dcb='docker compose build'
  alias dcps='docker compose ps'
fi
command -v lazydocker >/dev/null 2>&1 && alias lzd='lazydocker'

if command -v kubectl >/dev/null 2>&1; then
  alias k='kubectl'
  alias kg='kubectl get'
  alias pods='kubectl get pods'
  alias svc='kubectl get svc'
  alias deployments='kubectl get deployments'
  alias ing='kubectl get ingress'
  alias ke='kubectl edit'
  alias kd='kubectl describe'
  alias klogs='kubectl logs'
  alias kexec='kubectl exec'
  alias kcreate='kubectl create'
  alias kapply='kubectl apply -f'
  alias krew='kubectl krew'
  alias pv='kubectl get pv'
  alias pvc='kubectl get pvc'
fi
command -v k9s >/dev/null 2>&1 && alias k9='k9s'

if command -v npm >/dev/null 2>&1; then
  alias ni='npm install'
  alias nid='npm install --save-dev'
  alias nig='npm install -g'
  alias nbuy='npm install -g'
  alias nr='npm run'
  alias nt='npm test'
  alias ns='npm start'
  alias nls='npm ls'
  alias nun='npm uninstall'
fi

command -v python3 >/dev/null 2>&1 && alias py='python3'
if command -v uv >/dev/null 2>&1; then
  alias uvr='uv run'
  alias uvp='uv run python'
  alias uvt='uv run pytest'
  alias uva='uv add'
  alias uvi='uv pip install'
fi
if command -v pytest >/dev/null 2>&1; then
  alias pt='pytest'
  alias ptv='pytest -v'
  alias pts='pytest -s'
  alias ptx='pytest -x'
  alias ptf='pytest --lf'
fi
if command -v pip >/dev/null 2>&1; then
  alias piiu='pip install --upgrade'
  alias piie='pip install -e .'
fi

if command -v lein >/dev/null 2>&1; then
  alias bikeshed='lein bikeshed'
  alias eastwood='lein eastwood'
  alias kibit='lein kibit'
  alias repl='lein repl'
  alias uberjar='lein uberjar'
  alias lb='lein bikeshed'
  alias lc='lein check'
  alias ld='lein deps'
  alias le='lein eastwood'
  alias lk='lein kibit'
  alias lr='lein repl'
  alias lrm='lein run -m'
  alias lu='lein uberjar'
fi
command -v bb >/dev/null 2>&1 && alias b='bb -i'

command -v firefox >/dev/null 2>&1 && alias ff='firefox'
command -v vim >/dev/null 2>&1 && alias v='vim'
if command -v emacs >/dev/null 2>&1; then
  alias e='emacs . &'
  alias zconf='emacs "$HOME/.zshrc"'
fi
if command -v emacsclient >/dev/null 2>&1; then
  alias ec='emacsclient --create-frame'
  alias ec.='emacsclient --create-frame . &'
fi

if command -v systemctl >/dev/null 2>&1; then
  alias s='systemctl'
  alias sst='systemctl status'
  alias sr='systemctl restart'
  alias ssta='systemctl start'
  alias ssto='systemctl stop'
  alias sen='systemctl enable'
  alias sdis='systemctl disable'
fi
alias sizes='du -sh --max-depth=1'
