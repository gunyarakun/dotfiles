# dotfiles

This is dotfiles for Tasuku SUENAGA a.k.a. gunyarakun.

## Install

```
git clone https://github.com/gunyarakun/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install # Homebrew check on macOS, apt/yum packages on Linux
curl https://mise.run | sh
~/.local/bin/mise trust
~/.local/bin/mise bootstrap # packages, dotfiles, languages and tools
```

On a new Mac, run `mise bootstrap` twice: Mac App Store apps need `mas`,
which the first run installs.

### Windows (WSL2)

Run the steps above inside Ubuntu on WSL2 (`wsl --install -d Ubuntu`). Clone
into the Linux home directory, not under `/mnt/c`, and make zsh the login
shell with `chsh -s "$(command -v zsh)"`.

Install GUI apps and fonts on the Windows side. Setup of Windows itself is not
supported yet: do not run `mise bootstrap` there.

## Update

```
cd ~/dotfiles
git pull
mise bootstrap
```

- `mise.toml`: dotfiles shared by all machines
- `mise.unix.toml`: dotfiles and setup steps for macOS and Linux (WSL2 too)
- `mise.macos.toml`: Homebrew / Mac App Store packages and macOS-only dotfiles
- `mise/config.toml`: global mise tools, linked to `~/.config/mise/config.toml`
