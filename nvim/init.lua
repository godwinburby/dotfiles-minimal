-- ==========================================================
-- NEOVIM CONFIG  —  minimal setup for PTOS
-- Location: ~/.config/nvim/init.lua   (Linux / Termux)
--           ~/AppData/Local/nvim/init.lua  (Windows)
-- ==========================================================


-- ----------------------------------------------------------
-- BASIC COMFORT
-- ----------------------------------------------------------

vim.opt.number         = true   -- show line numbers
vim.opt.relativenumber = false  -- absolute numbers (easier for beginners)
vim.opt.wrap           = false  -- don't wrap long lines (log files stay clean)
vim.opt.scrolloff      = 5      -- keep 5 lines above/below cursor when scrolling
vim.opt.cursorline     = true   -- highlight the line your cursor is on


-- ----------------------------------------------------------
-- SEARCH
-- ----------------------------------------------------------

vim.opt.hlsearch   = true   -- highlight all search matches
vim.opt.incsearch  = true   -- jump to match as you type
vim.opt.ignorecase = true   -- case insensitive search...
vim.opt.smartcase  = true   -- ...unless you type a capital letter

-- press Escape to clear search highlights
vim.keymap.set("n", "<Esc>", ":nohlsearch<CR>", { silent = true })


-- ----------------------------------------------------------
-- COPY PASTE  (works with system clipboard)
-- ----------------------------------------------------------

vim.opt.clipboard = "unnamedplus"  -- yank/paste uses system clipboard
                                   -- so Ctrl+C in other apps = paste in nvim
                                   -- and y in nvim = available in other apps


-- ----------------------------------------------------------
-- TABS AND INDENTATION
-- ----------------------------------------------------------

vim.opt.tabstop     = 2    -- tab = 2 spaces (good for toml files)
vim.opt.shiftwidth  = 2    -- indent = 2 spaces
vim.opt.expandtab   = true -- use spaces instead of tab character
vim.opt.autoindent  = true -- keep indent of previous line


-- ----------------------------------------------------------
-- MOUSE
-- ----------------------------------------------------------

vim.opt.mouse = "a"  -- enable mouse for clicking and scrolling


-- ----------------------------------------------------------
-- APPEARANCE
-- ----------------------------------------------------------

vim.opt.termguicolors = true    -- enable full colours in terminal
vim.opt.signcolumn    = "no"    -- no gutter column (cleaner for plain text)
vim.opt.colorcolumn   = ""      -- no column ruler


-- ----------------------------------------------------------
-- TOML  — basic settings when editing .toml files
-- ----------------------------------------------------------

vim.api.nvim_create_autocmd("FileType", {
  pattern = "toml",
  callback = function()
    vim.opt_local.tabstop    = 2
    vim.opt_local.shiftwidth = 2
    vim.opt_local.expandtab  = true
  end,
})


-- ----------------------------------------------------------
-- MARKDOWN  — settings and checkbox toggle
-- ----------------------------------------------------------

vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  callback = function()
    vim.opt_local.wrap      = true   -- wrap lines in journal (readable prose)
    vim.opt_local.linebreak = true   -- wrap at word boundaries not mid-word
    vim.opt_local.spell     = false  -- turn off spellcheck (optional: set true)
  end,
})

-- ----------------------------------------------------------
-- MARKDOWN COLOURS
-- Applied once after colorscheme loads so they stick
--
--   ## Heading 1/2/3   → bold + distinct colours per level
--   **bold**           → bold white
--   *italic*           → italic cyan
--   `code`             → orange (stands out from prose)
--   ```code block```   → same as inline code
--   - [ ] checkbox     → yellow unchecked, green checked
--   > blockquote       → grey italic
--   --- horizontal     → dim
--   [link](url)        → blue underline
-- ----------------------------------------------------------

vim.api.nvim_create_autocmd("ColorScheme", {
  pattern = "*",
  callback = function()
    -- headings — each level a different colour, all bold
    vim.api.nvim_set_hl(0, "markdownH1",          { fg = "#e06c75", bold = true })  -- red
    vim.api.nvim_set_hl(0, "markdownH2",          { fg = "#e5c07b", bold = true })  -- yellow
    vim.api.nvim_set_hl(0, "markdownH3",          { fg = "#98c379", bold = true })  -- green
    vim.api.nvim_set_hl(0, "markdownH4",          { fg = "#61afef", bold = true })  -- blue
    vim.api.nvim_set_hl(0, "markdownH1Delimiter", { fg = "#e06c75" })
    vim.api.nvim_set_hl(0, "markdownH2Delimiter", { fg = "#e5c07b" })
    vim.api.nvim_set_hl(0, "markdownH3Delimiter", { fg = "#98c379" })

    -- bold and italic
    vim.api.nvim_set_hl(0, "markdownBold",        { fg = "#ffffff", bold = true })
    vim.api.nvim_set_hl(0, "markdownItalic",      { fg = "#56b6c2", italic = true })

    -- inline code and code blocks
    vim.api.nvim_set_hl(0, "markdownCode",        { fg = "#d19a66" })  -- orange
    vim.api.nvim_set_hl(0, "markdownCodeBlock",   { fg = "#d19a66" })
    vim.api.nvim_set_hl(0, "markdownCodeDelimiter", { fg = "#d19a66" })

    -- checkboxes  - [ ] and - [x]
    vim.api.nvim_set_hl(0, "markdownListMarker",  { fg = "#e5c07b" })  -- yellow bullet
    vim.api.nvim_set_hl(0, "markdownCheckboxUnchecked", { fg = "#e5c07b" })  -- yellow [ ]
    vim.api.nvim_set_hl(0, "markdownCheckboxChecked",   { fg = "#98c379" })  -- green [x]

    -- blockquote
    vim.api.nvim_set_hl(0, "markdownBlockquote",  { fg = "#7f848e", italic = true })

    -- links
    vim.api.nvim_set_hl(0, "markdownUrl",         { fg = "#61afef", underline = true })
    vim.api.nvim_set_hl(0, "markdownLinkText",    { fg = "#c678dd" })  -- purple

    -- horizontal rule
    vim.api.nvim_set_hl(0, "markdownRule",        { fg = "#4b5263" })  -- dim
  end,
})

-- fire immediately for the current session (not just on theme change)
vim.cmd("doautocmd ColorScheme")

-- Toggle checkbox:  press <Space>x on a line with - [ ] or - [x]
-- works in normal mode — just move cursor to the checkbox line and press Space+x
vim.keymap.set("n", "<Space>x", function()
  local line = vim.api.nvim_get_current_line()
  if line:find("%- %[ %]") then
    -- unchecked → checked
    line = line:gsub("%- %[ %]", "- [x]", 1)
  elseif line:find("%- %[x%]") then
    -- checked → unchecked
    line = line:gsub("%- %[x%]", "- [ ]", 1)
  end
  vim.api.nvim_set_current_line(line)
end, { desc = "Toggle markdown checkbox" })


-- ----------------------------------------------------------
-- USEFUL KEYMAPS  (beginner friendly)
-- ----------------------------------------------------------

-- save with Ctrl+S in normal and insert mode
vim.keymap.set("n", "<C-s>", ":w<CR>",         { silent = true })
vim.keymap.set("i", "<C-s>", "<Esc>:w<CR>",    { silent = true })

-- quit with Ctrl+Q
vim.keymap.set("n", "<C-q>", ":q<CR>",         { silent = true })

-- move between split windows with Ctrl+Arrow
vim.keymap.set("n", "<C-Left>",  "<C-w>h")
vim.keymap.set("n", "<C-Right>", "<C-w>l")
vim.keymap.set("n", "<C-Up>",    "<C-w>k")
vim.keymap.set("n", "<C-Down>",  "<C-w>j")


-- ----------------------------------------------------------
-- LOG FILE  — treat .log as plain text with no auto-indent
-- ----------------------------------------------------------

vim.api.nvim_create_autocmd({"BufRead", "BufNewFile"}, {
  pattern = "*.log",
  callback = function()
    vim.opt_local.autoindent  = false
    vim.opt_local.expandtab   = false
    vim.opt_local.wrap        = false
  end,
})


-- ==========================================================
-- QUICK REFERENCE
-- ==========================================================
-- Normal mode basics:
--   i          → insert mode (start typing)
--   Esc        → back to normal mode + clear search highlight
--   :w         → save  (or Ctrl+S)
--   :q         → quit  (or Ctrl+Q)
--   :wq        → save and quit
--   /word      → search forward
--   n / N      → next / previous match
--   Space+x    → toggle checkbox in markdown
--   yy         → copy line to clipboard
--   p          → paste
--   u          → undo
--   Ctrl+r     → redo
--   gg / G     → top / bottom of file
-- ==========================================================
