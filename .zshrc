setopt AUTO_CD
setopt HIST_IGNORE_DUPS

alias k=kubectl

if (( $+commands[brew] )); then
  brew_prefix=${HOMEBREW_PREFIX:-$(brew --prefix)}
  typeset -U fpath
  fpath=("$brew_prefix/share/zsh/site-functions" "${fpath[@]}")
  antidote_init="$brew_prefix/opt/antidote/share/antidote/antidote.zsh"
  unset brew_prefix
else
  antidote_init="${ZDOTDIR:-$HOME}/.antidote/antidote.zsh"
fi

autoload -Uz compinit
compinit

(( $+commands[zoxide] )) && eval "$(zoxide init zsh --cmd cd)"
(( $+commands[fzf] )) && source <(fzf --zsh)
(( $+commands[starship] )) && eval "$(starship init zsh)"

if [[ -r "$antidote_init" && -r "${ZDOTDIR:-$HOME}/.zsh_plugins.txt" ]]; then
  source "$antidote_init" && antidote load
fi
unset antidote_init

if (( $+widgets[history-substring-search-up] )); then
  bindkey '^[[A' history-substring-search-up
  bindkey '^[[B' history-substring-search-down
  bindkey '^[OA' history-substring-search-up
  bindkey '^[OB' history-substring-search-down
fi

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
