local registry = require("conductor.registry")

local M = {}

local function format_item(item)
  local left = string.format("[%s] %s", item.group, item.title)
  if item.desc ~= "" then
    return string.format("%s — %s", left, item.desc)
  end
  return left
end

local function execute(item)
  if not item then
    return
  end

  if type(item.action) == "function" then
    item.action()
    return
  end

  if type(item.cmd) == "string" and item.cmd ~= "" then
    vim.cmd(item.cmd)
    return
  end

  if type(item.keys) == "string" and item.keys ~= "" then
    local keys = vim.api.nvim_replace_termcodes(item.keys, true, false, true)
    vim.api.nvim_feedkeys(keys, item.mode, false)
    return
  end

  vim.notify(
    string.format("conductor.nvim: item '%s' has no executable target", item.id),
    vim.log.levels.WARN
  )
end

function M.open()
  local items = registry.get_all()

  if vim.tbl_isempty(items) then
    vim.notify("conductor.nvim: no commands registered", vim.log.levels.INFO)
    return
  end

  vim.ui.select(items, {
    prompt = "Conductor",
    format_item = format_item,
  }, function(choice)
    execute(choice)
  end)
end

return M
