-- Make highlight groups transparent while preserving their other attributes
local function make_transparent(name)
	local ok, hl = pcall(vim.api.nvim_get_hl, 0, { name = name, link = false })
	if ok then
		hl.bg = nil
		vim.api.nvim_set_hl(0, name, hl)
	end
end

-- Foot includes Omarchy's currently-selected theme palette.  Reading it here
-- means the small pieces of editor chrome follow the terminal's ANSI slots,
-- while the colorscheme remains the fallback if the palette is unavailable.
local function terminal_ansi()
  local palette = {}
  local path = vim.fn.expand("~/.local/state/omarchy/current/theme/foot.ini")
  local ok, lines = pcall(vim.fn.readfile, path)
  if not ok then
    return palette
  end

  for _, line in ipairs(lines) do
    local kind, index, color = line:match("^(regular)([0-7])=([%x]+)$")
    if not kind then
      kind, index, color = line:match("^(bright)([0-7])=([%x]+)$")
    end
    if kind and color:match("^%x%x%x%x%x%x$") then
      palette[(kind == "regular" and 0 or 8) + tonumber(index)] = "#" .. color
    end
  end

  return palette
end

local function set_background(name, color)
  if not color then
    return
  end
  local ok, hl = pcall(vim.api.nvim_get_hl, 0, { name = name, link = false })
  if ok then
    hl.bg = color
    vim.api.nvim_set_hl(0, name, hl)
  end
end

local function apply_terminal_chrome()
  local ansi = terminal_ansi()
  if not (ansi[0] and ansi[8]) then
    return
  end

  set_background("CursorLine", ansi[8])
  set_background("StatusLine", ansi[8])
  set_background("StatusLineNC", ansi[8])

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
        hl.bg = color
        hl.fg = ansi[0]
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
