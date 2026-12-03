setopt AUTO_CD
setopt HIST_IGNORE_DUPS

alias k=kubectl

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
