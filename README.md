# my-terminal

My terminal setup: the ordered setup guide (`order.md`) plus the config files I use.

## What this is

- **`order.md`** — every tool in my terminal stack, in the order I install them, with how to install each and where its config goes.
- **`starship.toml`** — Starship prompt config.
- **`ls.sh`** — `ls` wrapper around eza with my flags, aliases, and git status.
- **`fish/`** — fish shell config (PATH setup, aliases, helper functions, zoxide/starship/fzf init).
- **`nvim/`** — only my personal LazyVim overrides (the stock LazyVim starter is not bundled).

Tools covered: starship, eza, zoxide, ls.sh, fastfetch, bat, fzf, neovim (LazyVim), lazygit, lazydocker, bun, nodejs/npm, xclip, fish.

## How to use this repo

1. **Give this repo to your coding agent** and ask: *"What do I need to install from this repo for my machine?"*
   The agent checks what you already have and gives you the install commands for whatever is missing.
2. **Install the missing tools yourself.** Some commands need `sudo` (apt packages, `/usr/local` binaries), so run those yourself rather than letting the agent do it.
3. **Tell the agent to apply the config.** Ask it to copy the config files from this repo onto your machine — `starship.toml`, `ls.sh`, `fish/`, and the `nvim/` overrides — so your terminal looks and behaves like mine.

## Notes

- The shell config is written for **fish**. If you use bash or zsh, ask the agent to translate the init lines (`starship init`, `zoxide init`, `fzf`, PATH additions).
- **Neovim is LazyVim.** Install the official LazyVim starter first, then copy the three files in `nvim/` over it:
  `lua/config/options.lua` (OSC52 clipboard over SSH), `lua/plugins/render-markdown.lua`, `lazyvim.json` (sql extra). See `order.md` §8.
- Tested on Ubuntu 24.04 (amd64). Install the latest releases rather than the versions in `order.md`, which were current when it was written.
- Deliberately skipped: go, nnn, zellij, yazi. No snap is used.

## Attribution

- `fish/completions/bun.fish` comes from [Bun](https://github.com/oven-sh/bun) (MIT).
- `nvim/` files are config overrides for [LazyVim](https://github.com/LazyVim/LazyVim) (Apache-2.0); LazyVim itself is not bundled.

## License

MIT — see [LICENSE](LICENSE).
