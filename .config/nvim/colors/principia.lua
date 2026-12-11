-- Principia: A Scientific & Philosophical Theme for Neovim
-- Designed for cognitive flow and optical health.

vim.cmd("hi clear")
if vim.fn.exists("syntax_on") then
	vim.cmd("syntax reset")
end

vim.g.colors_name = "principia"
vim.o.termguicolors = true

-- The Palette of Meaning
local c = {
	void      = "#0f1117", -- The Infinite Canvas (Bg)
	starlight = "#c0caf5", -- Objectivity (Fg)
	law       = "#e0af68", -- Logic/Structure (Gold)
	flux      = "#7aa2f7", -- Action/Flow (Blue)
	matter    = "#9ece6a", -- Data/Nature (Green)
	absolute  = "#bb9af7", -- Constants (Purple)
	alert     = "#f7768e", -- Error/Danger (Red)
	cyan      = "#7dcfff", -- Variables/pointers
	echo      = "#565f89", -- Comments (Desaturated Indigo)
	focus     = "#292e42", -- Current Line/Selection
	guide     = "#3b4261", -- UI Borders/Guides
}

local hl = function(group, settings)
	vim.api.nvim_set_hl(0, group, settings)
end

-- --- 1. The Canvas (Editor UI) ---
-- "The stage upon which thought occurs."
hl("Normal", { fg = c.starlight, bg = c.void })
hl("NormalFloat", { fg = c.starlight, bg = c.void })
hl("Cursor", { fg = c.void, bg = c.law })       -- Gold cursor for "The Golden Touch"
hl("CursorLine", { bg = c.focus })              -- Subtle highlight for current context
hl("LineNr", { fg = c.echo })
hl("CursorLineNr", { fg = c.law, bold = true }) -- Current line number is Golden
hl("VertSplit", { fg = c.guide, bg = c.void })
hl("StatusLine", { fg = c.starlight, bg = c.focus })
hl("Pmenu", { fg = c.starlight, bg = c.focus })
hl("PmenuSel", { fg = c.void, bg = c.flux, bold = true })     -- Selection is Action (Blue)
hl("Visual", { bg = c.guide })
hl("Search", { fg = c.void, bg = c.law })                     -- Search is finding the Truth (Gold)

-- --- 2. The Logic (Syntax) ---
-- "The grammar of reality."

-- Comments: The Echo (Past thoughts)
hl("Comment", { fg = c.echo, italic = true })

-- Keywords: The Law (Structure)
hl("Statement", { fg = c.law, bold = true })    -- if, then, else
hl("Conditional", { fg = c.law, bold = true })
hl("Repeat", { fg = c.law, bold = true })
hl("Keyword", { fg = c.law, italic = true })      -- function, local

-- Functions: The Flux (Action)
hl("Function", { fg = c.flux, bold = true })
hl("Identifier", { fg = c.starlight })   -- Variables are neutral objects

-- Data: The Matter (Content)
hl("String", { fg = c.matter })
hl("Character", { fg = c.matter })

-- Constants: The Absolute (Fixed values)
hl("Constant", { fg = c.absolute })
hl("Number", { fg = c.absolute })
hl("Boolean", { fg = c.absolute, bold = true })

-- Types: The Blueprint (Definitions)
hl("Type", { fg = c.cyan, italic = true })
hl("Structure", { fg = c.cyan })

-- --- 3. The Alerts (Diagnostics) ---
-- "Biological warning signals."
hl("Error", { fg = c.alert, bold = true })
hl("Todo", { fg = c.void, bg = c.law, bold = true })

-- --- 4. Semantic Treesitter Support ---
-- "Deep understanding of code structure."
hl("@variable", { fg = c.starlight })
hl("@variable.builtin", { fg = c.alert })  -- `this`, `self` (Vital internal organs)
hl("@function.builtin", { fg = c.flux })
hl("@keyword.function", { fg = c.law, italic = true })
hl("@property", { fg = c.cyan })
hl("@parameter", { fg = c.eaf2f1 })         -- Parameters are slightly distinct
hl("@punctuation", { fg = c.echo })         -- Punctuation is quiet structure
hl("@constructor", { fg = c.flux })
