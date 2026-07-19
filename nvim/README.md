# nvim

[AstroNvim](https://github.com/AstroNvim/AstroNvim) v4, symlinked to
`~/.config/nvim` by the repo's `install` script.

## Layout

- `lua/plugins/astrocore.lua` — leader (`<space>`), core vim options
  (relative numbers, no wrap), diagnostics.
- `lua/plugins/astrolsp.lua` — format-on-save enabled globally.
- `lua/plugins/astroui.lua` — colorscheme (`astrodark`).
- `lua/plugins/mason.lua` / `lua/plugins/treesitter.lua` — LSP servers and
  parsers to install (Lua, Python, Go, bash, markdown).
- `lua/plugins/openingh.lua` — GitHub link/open plugin.
- `lua/polish.lua`, `lua/community.lua` — left as inactive AstroNvim
  template stubs (guarded with the `if true then return ... end` line);
  remove the guard if/when there's an actual need.
- `lazy-lock.json` — plugin versions, committed intentionally for
  reproducible installs across machines.

## Fresh machine setup

`./install` (from the repo root) symlinks this directory to
`~/.config/nvim`. Just launch `nvim` afterwards — `lazy.nvim` bootstraps
itself and installs everything pinned in `lazy-lock.json`.
