local palette = require("nott.palette")

local M = {}

-- The colour scheme each variant loads as.
M.names = { nott = "nott-night", rokkr = "nott-twilight", dagr = "nott-day" }

M.defaults = {
  transparent = false,
  italic_comments = true,
}

M.config = vim.deepcopy(M.defaults)

function M.setup(opts)
  M.config = vim.tbl_deep_extend("force", vim.deepcopy(M.defaults), opts or {})
end

local function apply_terminal(colors)
  for i, hex in ipairs(colors.ansi) do
    vim.g["terminal_color_" .. (i - 1)] = hex
  end
end

local function apply_groups(colors, opts)
  local modules = {
    "nott.groups.editor",
    "nott.groups.syntax",
    "nott.groups.treesitter",
    "nott.groups.lsp",
    "nott.groups.plugins",
  }

  for _, mod_name in ipairs(modules) do
    local groups = require(mod_name).get(colors, opts)
    for group, spec in pairs(groups) do
      vim.api.nvim_set_hl(0, group, spec)
    end
  end
end

function M.load(variant, name)
  local target = variant
  if not target then
    target = vim.o.background == "light" and "dagr" or "nott"
  end

  if vim.g.colors_name then
    vim.cmd("hi clear")
  end

  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end

  vim.o.termguicolors = true
  vim.o.background = target == "dagr" and "light" or "dark"
  vim.g.colors_name = name or M.names[target]

  local colors = palette.get(target)
  apply_groups(colors, M.config)
  apply_terminal(colors)
end

return M
