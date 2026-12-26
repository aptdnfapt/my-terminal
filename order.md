# Setup Order

## 1. Starship
- **What:** Prompt customization tool
- **How:** Installed via official install script (`curl -sS https://starship.rs/install.sh | sh -s -- -y`)
- **Config:** Copied `~/.config/starship.toml` from local to `~/.config/starship.toml` on remote
- **Integration:** Added `eval "$(starship init bash)"` to `~/.bashrc`

## 2. eza
- **What:** Modern `ls` replacement
- **How:** Added `deb.gierens.de` APT repo with GPG key, then `apt-get install eza`

## 3. zoxide
- **What:** Smarter `cd` command
- **How:** Installed via official install script (`curl -sS https://raw.githubusercontent.com/ajeetdsouza/zoxide/main/install.sh | bash`)
- **Integration:** Added `~/.local/bin` to PATH in `~/.bashrc` and added `eval "$(zoxide init bash)"` to `~/.bashrc`

## 4. ls.sh
- **What:** Wrapper script that uses `eza` with custom flags
- **How:** Copied from local `~/.local/bin/ls.sh` to remote `~/.local/bin/ls.sh`, made executable

## 5. fastfetch
- **What:** System info display tool
- **How:** Downloaded latest `.deb` from GitHub releases (`fastfetch-linux-amd64.deb`), installed with `dpkg -i`

## 6. bat
- **What:** Syntax-highlighted `cat` replacement
- **How:** Installed via `apt-get install bat` (Ubuntu 22.04 provides it as `batcat`)
- **Note:** Created symlink `bat` → `batcat` for convenience

## 7. fzf
- **What:** Command-line fuzzy finder
- **How:** Downloaded latest binary tarball from GitHub releases, extracted to `/usr/local/bin`

## 8. nvim
- **What:** Neovim text editor
- **How:** Downloaded latest tarball from GitHub releases (`nvim-linux-x86_64.tar.gz`), extracted and moved binary/lib/share to `/usr/local`
- **Config:** Installed LazyVim starter template (official install):
  `git clone https://github.com/LazyVim/starter ~/.config/nvim && rm -rf ~/.config/nvim/.git`
- **Overrides:** Copied the personal files from this repo's `nvim/` over the starter: `lua/config/options.lua` (OSC52 clipboard over SSH), `lua/plugins/render-markdown.lua`, `lazyvim.json` (sql extra)

## 9. lazygit
- **What:** Terminal UI for git
- **How:** Downloaded latest binary tarball from GitHub releases, extracted to `/usr/local/bin`

## 10. lazydocker
- **What:** Terminal UI for docker
- **How:** Downloaded latest binary tarball from GitHub releases, extracted to `/usr/local/bin`

## 11. bun
- **What:** JavaScript runtime
- **How:** Installed via official install script (`curl -fsSL https://bun.sh/install | bash`)
- **Note:** Installs to `~/.bun/bin`, added to PATH in `~/.bashrc`

## 12. nodejs / npm
- **What:** Node.js runtime and package manager
- **How:** Added NodeSource 22.x APT repo, installed via `apt-get install nodejs`

## 13. xclip
- **What:** Clipboard tool for terminal
- **How:** Installed via `apt-get install xclip`

## 14. fish
- **What:** Friendly interactive shell
- **How:** Installed via `ppa:fish-shell/release-3` PPA, then `apt-get install fish`
- **Config:** Copied full `~/.config/fish` directory from local to remote
- **Integration:** Added `[ -t 1 ] && exec fish` to `~/.bashrc` so fish launches on interactive login

## 15. Config Backups (Local)
- `starship.toml` → copied to pwd
- `ls.sh` → copied to pwd
- `fish/` → copied to pwd
- `nvim/` → copied to pwd

## Notes
- **Ignored:** go, nnn, zellij, yazi (per user request)
- **No snap used** (explicit request)
- **All latest versions** pulled from GitHub releases where available
