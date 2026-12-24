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

### Windows itself

Development happens in WSL2, so this sets up only the basics: apps, git, vim,
VS Code, PowerShell 7 and Claude Code. Turn on Developer Mode first (needed for
symbolic links), then run in PowerShell:

```
winget install Git.Git jdx.mise
# reopen PowerShell to update PATH
git clone https://github.com/gunyarakun/dotfiles.git $HOME\dotfiles
cd $HOME\dotfiles
mise trust
mise bootstrap
```

- Accept the source agreements when the first `winget` command asks: `mise bootstrap` fails until they are accepted.
- Install [UDEV Gothic](https://github.com/yuru7/udev-gothic) by hand: winget does not have it.
- Claude Code has no sandbox on Windows itself, so commands run unsandboxed there. Use WSL2 for the sandbox.

## Update

```
cd ~/dotfiles
git pull
mise bootstrap
```

- `mise.toml`: dotfiles shared by all machines
- `mise.unix.toml`: dotfiles and setup steps for macOS and Linux (WSL2 too)
- `mise.macos.toml`: Homebrew / Mac App Store packages and macOS-only dotfiles
- `mise.windows.toml`: winget packages, dotfiles and setup steps for Windows itself
- `mise/config.toml`: global mise tools, linked to `~/.config/mise/config.toml`
