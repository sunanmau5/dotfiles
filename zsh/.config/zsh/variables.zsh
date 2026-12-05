zed="zed"
vscode="code"
cursor="cursor"
nvim="nvim"
helix="hx"

export EDITOR=$helix
export VISUAL=$helix

export ZSH_CONFIG_PATH="$HOME/.zshrc"
export ALIAS_FILE_PATH="$HOME/.config/zsh/aliases.zsh"
export VSCODE_SETTINGS_PATH="$HOME/.config/vscode/settings.json"
export DEV_HOME="$HOME/Developer"
export DOTFILES_PATH="$HOME/.dotfiles"
export NVIM_CONFIG_PATH="$DOTFILES_PATH/nvim/.config/nvim"
export SKILLS_PATH="$DOTFILES_PATH/sskills"
export OBS_ICLOUD_PATH="$HOME/Library/Mobile Documents/iCloud~md~obsidian/Documents"
export OBS_LOCAL_PATH="$HOME/Documents/obsidian"
export VAULT_PATH="$OBS_LOCAL_PATH/vault"
export MENU_PATH="$OBS_ICLOUD_PATH/cloud-storage"
export IGER_PATH="$DEV_HOME/projex/iger"
export FFD_PROFILE_PATH="$HOME/Library/Application Support/Firefox/Profiles/b7e8k2ch.dev-edition-default"

# common fd options
export FD_OPTIONS="--hidden --exclude '.git'"

# tmux-sessionizer
export PROJECT_DIRS="$DEV_HOME/koppla $DEV_HOME/projex"
export STANDALONE_PROJECTS="$DOTFILES_PATH
$NVIM_CONFIG_PATH
$SKILLS_PATH
$VAULT_PATH
$MENU_PATH
$FFD_PROFILE_PATH"
