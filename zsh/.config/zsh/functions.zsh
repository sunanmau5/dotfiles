function tm() {
  if [[ -d "$DOTFILES_PATH" ]]; then
    if tmux has-session -t _dotfiles 2>/dev/null; then
      ta -t _dotfiles
    else
      tn -s _dotfiles -n _dotfiles -c "$DOTFILES_PATH"
    fi
  elif tmux has-session -t main 2>/dev/null; then
    ta -t main
  else
    tn -s main
  fi
}

function kl() {
  [[ -z "$1" ]] && { kubectl get po; return; }
  local pods
  pods=$(kubectl get pods 2>&1) || { echo "Failed to get pods"; return 1; }
  local pod=$(echo "$pods" | grep "$1" | grep -v "\-migration\-" | awk '{print $1}' | head -1)
  if [[ -n "$pod" ]]; then
    kubectl logs -f "$pod"
  else
    echo "No pod found"
  fi
}

function klm() {
  [[ -z "$1" ]] && { echo "Usage: klm <pod-pattern>"; return 1; }
  local pods
  pods=$(kubectl get pods 2>&1) || { echo "Failed to get pods"; return 1; }
  local pod=$(echo "$pods" | grep "$1" | grep "\-migration\-" | awk '{print $1}' | head -1)
  if [[ -n "$pod" ]]; then
    kubectl logs -f "$pod"
  else
    echo "No migration pod found"
  fi
}

function g-sd() {
  git stash drop stash@{"${1:-0}"}
}

# caffeinate
function cfi() {
  [[ -z "$1" ]] && { echo "Usage: cfi <command-here>"; return 1; }
  cf -i "$1"
}

function b64e() {
  echo -n "$1" | base64
}

function b64d() {
  local decoded
  decoded=$(echo -n "$1" | base64 -d)
  echo "$decoded"
  echo "${decoded#*:}"
}

function n-nb() {
  local dir="$MENU_PATH/nasi-sudah-menjadi-bubur"
  $EDITOR "$dir/$(date +%Y%m%d).md"
}

function n-ns() {
  local dir="$MENU_PATH/session" today=$(date +%Y%m%d)
  local existing=("$dir"/${today}_*.md(N))
  if (( ${#existing} )); then
    $EDITOR "${existing[1]}"
    return
  fi

  # faster to use zsh glob
  local nums=("$dir"/<->_<->.md(N:t:r))
  local last=${${(On)nums#*_}[1]}
  local n=$(( ${last:-0} + 1 ))
  local file="$dir/${today}_${n}.md"
  printf '# Session Notes - %s #%d\n\n## Before\n\n- \n\n---\n\n## During\n\n- \n' \
    "$(date +%d.%m.%Y)" "$n" > "$file"
  $EDITOR "$file"
}
