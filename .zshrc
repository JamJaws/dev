setopt AUTO_CD
setopt HIST_IGNORE_DUPS

alias k=kubectl

if (( $+commands[brew] )); then
  typeset -U fpath
  fpath=("${HOMEBREW_PREFIX:-$(brew --prefix)}/share/zsh/site-functions" "${fpath[@]}")
fi

autoload -Uz compinit
compinit

(( $+commands[fzf] )) && source <(fzf --zsh)
(( $+commands[starship] )) && eval "$(starship init zsh)"

bindkey '^[[1;3C' forward-word
bindkey '^[[1;3D' backward-word

kdecode() {
  local secret="$1"
  shift
  kubectl get secret "$secret" -o json "$@" \
    | jq -r '.data
              | to_entries[]
              | "\(.key)=\(.value | @base64d)"'
}
