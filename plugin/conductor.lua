if vim.g.loaded_conductor_nvim then
  return
end
vim.g.loaded_conductor_nvim = 1

vim.api.nvim_create_user_command("Conductor", function()
  require("conductor").open()
end, {
  desc = "Open conductor.nvim command palette",
})
