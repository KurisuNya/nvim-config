---@type PicoPack.Spec
local spec = {
  PicoPack.url.gh("tiagovla/scope.nvim"),
  opts = {},
  event = PicoPack.event.VeryLazy,
}

local maps = {
  { "n", "<leader>tb", "<CMD>tabnew<CR>", { desc = "Tab New" } },
  { "n", "<A-Down>", "<CMD>tabnext<CR>", { desc = "Tab Next" } },
  { "n", "<A-Up>", "<CMD>tabprevious<CR>", { desc = "Tab Previous" } },
}

spec.config = function(opts)
  require("scope").setup(opts)
  Utils.keymap.set_maps(maps)
end

PicoPack.register(spec)
