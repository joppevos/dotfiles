# dotfiles

Personal machine setup: zsh, tmux, Ghostty, Neovim (AstroVim), Zed,
IntelliJ (IdeaVim), Hammerspoon, and Oh My Pi (OMP).

## Install

Install [Homebrew](https://brew.sh/). Then run these commands from this repo:

```sh
brew bundle
./install
```

The Brewfile installs the core tools, not every package from the old Mac.
The installer links the config files and clones [TPM](https://github.com/tmux-plugins/tpm).
If a destination contains a different file or link, the installer stops.
Move that path to a backup location and run the installer again.

Open tmux and press `C-a I` to install the tmux plugins.

For the full prompt and key bindings, install [Oh My Zsh](https://ohmyz.sh/).
Install these plugins in `${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins`:

- [Zsh Autosuggestions](https://github.com/zsh-users/zsh-autosuggestions)
- [Zsh Syntax Highlighting](https://github.com/zsh-users/zsh-syntax-highlighting)
- [Zsh Vi Mode](https://github.com/jeffreytse/zsh-vi-mode)
- [Zsh FZF History Search](https://github.com/joshskidmore/zsh-fzf-history-search).

Global git ignore (separate from this repo's own `.gitignore`) is set up
once, manually, and not managed by `install`:

```sh
git config --global core.excludesFile '~/.gitignore'
```

## zsh

`.zshrc` is the single source of truth — it's what's actually symlinked to
`~/.zshrc` and running on this machine.

Secrets (API tokens, etc.) do **not** live in this repo. They go in
`~/.zshrc.secrets`, an untracked file outside the repo directory, which
`.zshrc` sources automatically if present:

```sh
[ -f ~/.zshrc.secrets ] && source ~/.zshrc.secrets
```

On a new machine, recreate that file with whatever tokens you need before
sourcing `.zshrc`.

Interactive shells attach to the `main` tmux session.
Herdr panes and Zed and JetBrains terminals keep their own shells.

## tmux

See [`docs/tmux.md`](docs/tmux.md) for the full hotkey cheat sheet. Prefix
is `C-a`.

## neovim

[AstroVim](https://github.com/AstroNvim/AstroNvim) v4, tracked in `nvim/`
and symlinked to `~/.config/nvim`. See [`nvim/README.md`](nvim/README.md)
for what's actually customized (LSP servers, formatting, treesitter
parsers) versus left as inert template stubs. `nvim/lazy-lock.json` pins
exact plugin versions and is committed intentionally, so a fresh install
reproduces the same plugin set.

## Ghostty

The installer links `ghostty/config` to `~/.config/ghostty/config`.
This config uses the GitHub Dark High Contrast theme.
Left Option sends Alt shortcuts. Right Option stays available for text input.
Shift+Enter sends multiline input in supported terminal apps.

## Oh My Pi

Install OMP from [omp.sh](https://omp.sh/).
Run `omp login openai-codex` to sign in on the new Mac.

The installer links `omp/config.yml` to `~/.omp/agent/config.yml`.
This file stores model roles, interface preferences, and extension preferences.
Credentials, plugins, skills, databases, and session history stay outside this repo.

## Herdr TUI

The Brewfile installs [Herdr TUI](https://herdr.dev/tui/) for workspace and agent management.
The installer links `herdr/config.toml` to `~/.config/herdr/config.toml` by default.
Run `herdr` to open a workspace. Start OMP directly in a Herdr pane.

Herdr session snapshots stay outside this repo. They can contain local paths and agent session references.
If you want to restore the workspace layout, back up `~/.config/herdr/session.json` separately.
Restore project paths and agent history separately. The snapshot does not transfer running processes.

## Before you migrate

1. Make an encrypted backup of local files and app data. Keep the old Mac until you test the new one.
2. Save unpushed branches and untracked files from active repositories.
3. Use a password manager or encrypted backup for shell secrets, local config, and recovery codes.
4. Configure SSH on the new Mac. Restore the personal GitHub host alias if your Git remote uses it.
5. Sign in again to GitHub, cloud CLIs, and other work tools. Re-create Kubernetes contexts through the approved work setup.
6. Reinstall private CLI tools, OMP skills, and extensions from their original sources.

## IntelliJ / IdeaVim

`.ideavimrc` is symlinked to `~/.ideavimrc`.

## Terminal notes

- **Ghostty** relies on `.zshrc`'s tmux auto-attach — it doesn't launch
  tmux itself, so behavior stays consistent across terminals and there's
  only one place (`.zshrc`) to maintain the IDE guard logic.

## Other configs (not symlinked)

These live in the repo for reference/backup but aren't wired up by
`install`, since both apps require pointing at the file manually through
their own UI rather than a fixed path:

- `.obsidian.vimrc` — Obsidian's Vim mode config.
- `RectangleConfig.json` — [Rectangle](https://rectangleapp.com/) window
  management layout, importable via Rectangle's own settings UI.
