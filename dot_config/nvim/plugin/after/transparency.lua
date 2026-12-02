-- Make highlight groups transparent while preserving their other attributes
local function make_transparent(name)
	local ok, hl = pcall(vim.api.nvim_get_hl, 0, { name = name, link = false })
	if ok then
		hl.bg = nil
		vim.api.nvim_set_hl(0, name, hl)
	end
end

-- Omarchy publishes its currently-selected ANSI palette for all of its apps.
-- Reading that shared theme data keeps the editor chrome in sync with pOS's
-- terminal, irrespective of which terminal backend happens to be running.
-- The colorscheme remains the fallback if the shared palette is unavailable.
local function terminal_ansi()
  local palette = {}
  local path = vim.fn.expand("~/.local/state/omarchy/current/theme/pi.json")
  local ok, lines = pcall(vim.fn.readfile, path)
  if not ok then
    return palette
  end

  local decoded, theme = pcall(vim.json.decode, table.concat(lines, "\n"))
  if not decoded or type(theme.vars) ~= "table" then
    return palette
  end

  for index = 0, 15 do
    local color = theme.vars["color" .. index]
    if type(color) == "string" and color:match("^#%x%x%x%x%x%x$") then
      palette[index] = color
    end
  end

  return palette
end

local function apply_terminal_chrome()
  local ansi = terminal_ansi()
  if not (ansi[0] and ansi[8]) then
    return
  end

  -- The terminal background is the only background that should show through
  -- this chrome. Keep the mode information as an ANSI foreground colour,
  -- rather than repainting the line or bar with the colorscheme's palette.
  for _, name in ipairs({ "CursorLine", "StatusLine", "StatusLineNC" }) do
    local ok, hl = pcall(vim.api.nvim_get_hl, 0, { name = name, link = false })
    if ok then
      hl.bg = nil
      vim.api.nvim_set_hl(0, name, hl)
    end
  end

  local mode_colors = {
    normal = 4,
    insert = 2,
    visual = 5,
    replace = 1,
    command = 3,
    terminal = 6,
    inactive = 8,
  }
  for mode, index in pairs(mode_colors) do
    local color = ansi[index]
    if color then
      local name = "lualine_a_" .. mode
      local ok, hl = pcall(vim.api.nvim_get_hl, 0, { name = name, link = false })
      if ok then
        hl.bg = nil
        hl.fg = color
        vim.api.nvim_set_hl(0, name, hl)
      end
    end
  end
end

local groups = {
	-- transparent background
	"Normal",
	"NormalFloat",
	"FloatBorder",
	"Pmenu",
	"Terminal",
	"EndOfBuffer",
	"FoldColumn",
	"Folded",
	"SignColumn",
	"LineNr",
	"CursorLineNr",
	"NormalNC",
	"WhichKeyFloat",
	"TelescopeBorder",
	"TelescopeNormal",
	"TelescopePromptBorder",
	"TelescopePromptTitle",
	-- neotree
	"NeoTreeNormal",
	"NeoTreeNormalNC",
	"NeoTreeVertSplit",
	"NeoTreeWinSeparator",
	"NeoTreeEndOfBuffer",
	-- nvim-tree
	"NvimTreeNormal",
	"NvimTreeVertSplit",
	"NvimTreeEndOfBuffer",
	-- notify
	"NotifyINFOBody",
	"NotifyERRORBody",
	"NotifyWARNBody",
	"NotifyTRACEBody",
	"NotifyDEBUGBody",
	"NotifyINFOTitle",
	"NotifyERRORTitle",
	"NotifyWARNTitle",
	"NotifyTRACETitle",
	"NotifyDEBUGTitle",
	"NotifyINFOBorder",
	"NotifyERRORBorder",
	"NotifyWARNBorder",
	"NotifyTRACEBorder",
	"NotifyDEBUGBorder",
}

for _, name in ipairs(groups) do
	make_transparent(name)
end

apply_terminal_chrome()

local chrome_group = vim.api.nvim_create_augroup("WillianTerminalChrome", { clear = true })
vim.api.nvim_create_autocmd({ "ColorScheme", "User" }, {
  group = chrome_group,
  pattern = { "*", "VeryLazy" },
  callback = function()
    vim.schedule(apply_terminal_chrome)
  end,
})
