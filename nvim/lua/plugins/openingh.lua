---@type LazySpec
return {
  "almo7aya/openingh.nvim",
  cmd = { "OpenInGHRepo", "OpenInGHFile", "OpenInGHFileLines" },
  keys = {
    { "<Leader>go", desc = "Open in GitHub" },
    { "<Leader>gor", "<Cmd>OpenInGHRepo<CR>", desc = "Open repo in GitHub" },
    { "<Leader>gof", "<Cmd>OpenInGHFile<CR>", desc = "Open file in GitHub" },
    { "<Leader>gof", ":OpenInGHFileLines<CR>", mode = "v", silent = true, desc = "Open file lines in GitHub" },
  },
}
