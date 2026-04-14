# conductor.nvim

A curated command palette for Neovim.

## Features

- Register your own frequently used commands
- No keymap indexing required
- Works with Lua callbacks, Ex commands, or key sequences
- Uses `vim.ui.select()` by default

## Installation

Using lazy.nvim:

```lua
{
  "yourname/conductor.nvim",
  config = function()
    require("conductor").setup({
      default_keymap = "<leader><space>",
      commands = {
        {
          id = "files.find",
          title = "Find Files",
          desc = "Open file picker",
          group = "Telescope",
          cmd = "Telescope find_files",
        },
        {
          id = "git.status",
          title = "Git Status",
          desc = "Open Fugitive status",
          group = "Git",
          cmd = "Git",
        },
        {
          id = "buf.save",
          title = "Save Buffer",
          desc = "Write current file",
          group = "Buffer",
          cmd = "write",
        },
        {
          id = "diag.next",
          title = "Next Diagnostic",
          desc = "Jump to next diagnostic",
          group = "LSP",
          action = function()
            vim.diagnostic.goto_next()
          end,
        },
      },
    })
  end,
}
```
