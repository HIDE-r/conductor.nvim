local registry = require("conductor.registry")
local ui = require("conductor.ui")

local M = {}

M.config = {
  default_keymap = "<leader><space>",
}

function M.setup(opts)
  M.config = vim.tbl_deep_extend("force", M.config, opts or {})

  if M.config.commands then
    registry.register_many(M.config.commands)
  end

  if M.config.default_keymap and M.config.default_keymap ~= false then
    vim.keymap.set("n", M.config.default_keymap, function()
      ui.open()
    end, { desc = "Open Conductor" })
  end
end

function M.register(item)
  registry.register(item)
end

function M.register_many(items)
  registry.register_many(items)
end

function M.open()
  ui.open()
end

function M.clear()
  registry.clear()
end

return M
