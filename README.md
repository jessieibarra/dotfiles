# dotfiles

Restore on a new Mac:

```sh
git clone git@github.com:jessieibarra/dotfiles.git ~/dotfiles && cd ~/dotfiles
brew bundle --file=Brewfile
ln -sfn ~/dotfiles/nvim ~/.config/nvim
ln -sf ~/dotfiles/zsh/.zshrc ~/.zshrc
ln -sf ~/dotfiles/zsh/.zprofile ~/.zprofile
ln -sf ~/dotfiles/zsh/.zshenv ~/.zshenv
ln -sf ~/dotfiles/tmux/.tmux.conf ~/.tmux.conf
ln -sf ~/dotfiles/git/.gitconfig ~/.gitconfig
ln -sf ~/dotfiles/starship/starship.toml ~/.config/starship.toml
mkdir -p ~/.ssh && cp ssh/config ~/.ssh/config
```

`launchagents/com.lsgateway.plist.template` needs the gateway key filled in before
copying it to `~/Library/LaunchAgents/com.lsgateway.plist`. `.zshrc` also expects
`~/.config/lc_internal/gateway_env`, which is not in this repo.
