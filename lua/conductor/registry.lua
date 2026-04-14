local M = {}

M.items = {}

local function normalize_item(item)
  vim.validate({
    id = { item.id, "string" },
    title = { item.title, "string" },
  })

  return {
    id = item.id,
    title = item.title,
    desc = item.desc or "",
    group = item.group or "General",
    action = item.action,
    cmd = item.cmd,
    keys = item.keys,
    mode = item.mode or "n",
  }
end

function M.register(item)
  local normalized = normalize_item(item)
  M.items[normalized.id] = normalized
end

function M.register_many(items)
  for _, item in ipairs(items) do
    M.register(item)
  end
end

function M.get_all()
  local result = {}
  for _, item in pairs(M.items) do
    table.insert(result, item)
  end

  table.sort(result, function(a, b)
    if a.group == b.group then
      return a.title < b.title
    end
    return a.group < b.group
  end)

  return result
end

function M.clear()
  M.items = {}
end

return M
