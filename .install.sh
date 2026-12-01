#!/bin/sh

xcode-select --install

brew analytics off

brew tap FelixKratz/formulae

brew install tmux
brew install sketchybar
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
brew install --cask ghostty

brew install zsh
brew install zsh-autosuggestions

brew install orbstack
brew install oven-sh/bun/bun
brew install go
curl https://get.volta.sh | bash
brew install --cask dbeaver-community
brew install ack
brew install --cask raycast

curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install
nix registry pin nixpkgs

brew services start sketchybar

# Symlink config directories from this repo into ~/.config
DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$HOME/.config"
ln -sfn "$DOTFILES_DIR/config/nvim"       "$HOME/.config/nvim"
ln -sfn "$DOTFILES_DIR/config/ghostty"    "$HOME/.config/ghostty"
ln -sfn "$DOTFILES_DIR/config/sketchybar" "$HOME/.config/sketchybar"

mkdir -p "$HOME/.config/zed"
ln -sfn "$DOTFILES_DIR/config/zed/settings.json" "$HOME/.config/zed/settings.json"

# Herdr desktop writes its own files in ~/.config/herdr-app: link only our items.
mkdir -p "$HOME/.config/herdr-app/mods"
ln -sfn "$DOTFILES_DIR/config/herdr-app/keys.json" "$HOME/.config/herdr-app/keys.json"
for m in "$DOTFILES_DIR"/config/herdr-app/mods/*/; do
  ln -sfn "${m%/}" "$HOME/.config/herdr-app/mods/$(basename "$m")"
done

# Agent instructions: ~/.agents holds other files (skills/), so link each file.
mkdir -p "$HOME/.agents" "$HOME/.claude"
ln -sfn "$DOTFILES_DIR/config/agents/AGENTS.md" "$HOME/.agents/AGENTS.md"
ln -sfn "$DOTFILES_DIR/config/agents/RTK.md"    "$HOME/.agents/RTK.md"
ln -sfn "$HOME/.agents/AGENTS.md"               "$HOME/.claude/CLAUDE.md"

sudo mkdir -p /usr/local/bin
for f in "$DOTFILES_DIR"/script/*; do
  chmod +x "$f"
  sudo ln -sfn "$f" "/usr/local/bin/$(basename "$f")"
done

# remove caps lock activation delay
hidutil property --set '{"CapsLockDelayOverride":0}'

defaults write com.apple.dock workspaces-edge-delay -float 0.1
defaults write com.apple.dock autohide -bool true
defaults write NSGlobalDomain NSAutomaticWindowAnimationsEnabled -bool false
defaults write com.apple.finder DisableAllAnimations -bool true
# disable elastic scrolling
defaults write -g NSScrollViewRubberbanding -int 0
# disable window animations, including emoji window
defaults write -g NSAutomaticWindowAnimationsEnabled -bool false
sudo defaults write /Library/Preferences/FeatureFlags/Domain/UIKit.plist emoji_enhancements -dict-add Enabled -bool NO