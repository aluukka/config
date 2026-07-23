-- [[ Basic Keymaps ]]
--  See `:help vim.keymap.set()`

-- Clear highlights on search when pressing <Esc> in normal mode
--  See `:help hlsearch`
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")

-- Diagnostic keymaps
-- vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostic [Q]uickfix list" })

-- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
-- for people to discover. Otherwise, you normally need to press <C-\><C-n>, which
-- is not what someone will guess without a bit more experience.
--
-- NOTE: This won't work in all terminal emulators/tmux/etc. Try your own mapping
-- or just use <C-\><C-n> to exit terminal mode
vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- TIP: Disable arrow keys in normal mode
-- vim.keymap.set('n', '<left>', '<cmd>echo "Use h to move!!"<CR>')
-- vim.keymap.set('n', '<right>', '<cmd>echo "Use l to move!!"<CR>')
-- vim.keymap.set('n', '<up>', '<cmd>echo "Use k to move!!"<CR>')
-- vim.keymap.set('n', '<down>', '<cmd>echo "Use j to move!!"<CR>')

-- Keybinds to make split navigation easier.
--  Use CTRL+<hjkl> to switch between windows
--
--  See `:help wincmd` for a list of all window commands
-- vim.keymap.set("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to the left window" })
-- vim.keymap.set("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to the right window" })
-- vim.keymap.set("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to the lower window" })
-- vim.keymap.set("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to the upper window" })
--
vim.keymap.set("n", "<C-t>", "<cmd> ToggleTerm<cr>", { desc = "ToggleTerm" })
vim.keymap.set("t", "<C-t>", "<cmd> ToggleTerm<cr>", { desc = "ToggleTerm" })
vim.keymap.set("n", "<leader>lg", "<cmd> LazyGit<cr>", { desc = "Toggle Lazygit" })
vim.keymap.set("n", "<leader>e", "<cmd> Pick files<cr>", { desc = "Pick files" })
vim.keymap.set("n", "<leader>g", "<cmd> Pick grep_live<cr>", { desc = "Pick files" })
vim.keymap.set("n", "<leader>r", function()
  local cwd = vim.fn.getcwd() .. "/"
  local items = vim.tbl_filter(function(f)
    return f:sub(1, #cwd) == cwd and vim.uv.fs_stat(f)
  end, vim.v.oldfiles)
  MiniPick.start({ source = { name = "Recent Files", items = items } })
end, { desc = "Recent project files" })
-- Buffer navigation
vim.keymap.set("n", "<S-h>", "<cmd>bprev<cr>", { desc = "Previous buffer" })
vim.keymap.set("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next buffer" })
vim.keymap.set("n", "<leader>x", "<cmd>bdelete<cr>", { desc = "Close buffer" })

-- Better movement
vim.keymap.set("n", "J", "mzJ`z", { desc = "Join lines, keep cursor" })
vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Half-page down, centered" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Half-page up, centered" })
vim.keymap.set("n", "n", "nzzzv", { desc = "Next search, centered" })
vim.keymap.set("n", "N", "Nzzzv", { desc = "Prev search, centered" })

-- Move lines in visual mode
vim.keymap.set("v", "J", ":m '>+1<cr>gv=gv", { desc = "Move selection down" })
vim.keymap.set("v", "K", ":m '<-2<cr>gv=gv", { desc = "Move selection up" })

-- Paste without losing clipboard
vim.keymap.set("x", "<leader>p", '"_dP', { desc = "Paste without yank" })

-- Quick save
vim.keymap.set("n", "<C-s>", "<cmd>w<cr>", { desc = "Save" })

-- Diagnostics
vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { desc = "Next diagnostic" })
vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { desc = "Prev diagnostic" })
vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Diagnostics to loclist" })

-- Salesforce pickers (short names, open full paths)
local function sf_pick(name, dir, glob)
  local raw = vim.fn.systemlist("rg --files -g '" .. glob .. "' " .. dir)
  local lookup = {}
  local short = {}
  for _, path in ipairs(raw) do
    local filename = path:match("[^/]+$")
    short[#short + 1] = filename
    lookup[filename] = path
  end
  local chosen = MiniPick.start({ source = { name = name, items = short } })
  if chosen then
    vim.cmd("edit " .. lookup[chosen])
  end
end

vim.keymap.set("n", "<leader>fa", function()
  sf_pick("Apex Classes", "force-app/main/default/classes", "*.cls")
end, { desc = "Pick Apex class" })

vim.keymap.set("n", "<leader>ff", function()
  sf_pick("Flows", "force-app/main/default/flows", "*.flow-meta.xml")
end, { desc = "Pick Flow" })

vim.keymap.set("n","ö","[", { desc = "Finnish keyboard" })
vim.keymap.set("n","Ö","{", { desc = "Finnish keyboard" })
vim.keymap.set("n","ä","]", { desc = "Finnish keyboard" })
vim.keymap.set("n","Ä","}", { desc = "Finnish keyboard" })
-- [[ Basic Autocommands ]]
--  See `:help lua-guide-autocommands`

-- Highlight when yanking (copying) text
--  Try it with `yap` in normal mode
--  See `:help vim.highlight.on_yank()`
vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking (copying) text",
	group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
	callback = function()
		vim.highlight.on_yank()
	end,
})
-- Claude Code in a dedicated terminal (won't conflict with your regular <C-t> terminal)
local claude_term = require("toggleterm.terminal").Terminal:new({
	cmd = "claude",
	direction = "vertical",
	size = 100,
	hidden = true,
})
vim.keymap.set("n", "<leader>cc", function() claude_term:toggle() end, { desc = "Toggle Claude Code" })

-- terminals.lua (or paste into your init.lua / a dedicated config file)

local Terminal = require("toggleterm.terminal").Terminal

-- Terminal 1: pure shell
local shell_term = Terminal:new({
  id = 1,
  direction = "vertical",
  size = function() return vim.o.columns * 0.4 end,
  hidden = true,
})

-- Terminal 2: Claude
local claude_term = Terminal:new({
  id = 2,
  cmd = "claude",
  direction = "vertical",
  size = function() return vim.o.columns * 0.4 end,
  hidden = true,
})

local function toggle_shell()
  shell_term:toggle()
end

local function toggle_claude()
  claude_term:toggle()
end

vim.keymap.set({"n", "t"}, "<leader>ts", toggle_shell,  { desc = "Toggle shell terminal" })
vim.keymap.set({"n", "t"}, "<leader>tc", toggle_claude, { desc = "Toggle Claude terminal" })

-- Navigate out of terminal to normal windows easily
vim.keymap.set("t", "<C-h>", "<C-\\><C-n><C-w>h", { desc = "Terminal: move left" })
vim.keymap.set("t", "<C-l>", "<C-\\><C-n><C-w>l", { desc = "Terminal: move right" })
vim.keymap.set("t", "<C-n>", "<C-\\><C-n>",        { desc = "Terminal: normal mode" })

-- Remap C-l to C-w+l (window navigation right)
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })

-- Also works from terminal insert mode (escape first, then navigate)
vim.keymap.set("t", "<C-l>", "<C-\\><C-n><C-w>l", { desc = "Move to right window" })
vim.keymap.set("t", "<C-h>", "<C-\\><C-n><C-w>h", { desc = "Move to left window" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Move to window below" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Move to window above" })
vim.keymap.set("t", "<C-j>", "<C-\\><C-n><C-w>j", { desc = "Move to window below" })
vim.keymap.set("t", "<C-k>", "<C-\\><C-n><C-w>k", { desc = "Move to window above" })
-- Meeting notes
local function slugify(s)
  return s:lower():gsub('%s+', '-'):gsub('[^%w%-]', '')
end

vim.keymap.set('n', '<leader>mn', function()
  vim.ui.input({ prompt = 'Meeting: ' }, function(input)
    if not input or input == '' then return end
    local slug = slugify(input)
    local path = vim.fn.expand('~') .. '/notes/meetings/' .. os.date('%Y-%m-%d') .. '-' .. slug .. '.md'
    vim.cmd('edit ' .. path)
    -- store title for template autocmd
    vim.b.meeting_title = input
  end)
end, { desc = 'New meeting note' })

vim.keymap.set('n', '<leader>mf', function()
  local dir = vim.fn.expand('~') .. '/notes/meetings'
  local files = vim.fn.glob(dir .. '/*.md', false, true)
  table.sort(files, function(a, b) return a > b end)
  MiniPick.start({ source = {
    name = 'Meeting notes',
    items = files,
    choose = function(item) vim.schedule(function() vim.cmd('edit ' .. vim.fn.fnameescape(item)) end) end,
  }})
end, { desc = 'Find meeting note' })

vim.keymap.set('n', '<leader>mg', function()
  MiniPick.builtin.grep_live({}, { source = { cwd = vim.fn.expand('~') .. '/notes' } })
end, { desc = 'Grep meeting notes' })

local function insert_screenshot(cmd)
  local file = vim.fn.system(cmd):gsub('\n', '')
  if vim.v.shell_error == 0 and file ~= '' then
    local link = string.format('![screenshot %s](%s)', os.date('%H:%M'), file)
    vim.api.nvim_put({ link }, 'l', true, true)
  end
end

vim.keymap.set('n', '<leader>ms', function() insert_screenshot('meeting-shot') end,    { desc = 'Meeting screenshot (region)' })
vim.keymap.set('n', '<leader>mi', function() insert_screenshot('meeting-shot -i') end, { desc = 'Meeting screenshot (interactive)' })
vim.keymap.set('n', '<leader>mR', function() vim.fn.jobstart('meeting-region') end, { desc = 'Set meeting screenshot region' })
vim.keymap.set('n', '<leader>mt', 'o- [ ] <Esc>a', { desc = 'New todo item' })

vim.keymap.set('n', '<leader>mc', function()
  local line = vim.api.nvim_get_current_line()
  local new
  if line:find('%[ %]') then
    new = line:gsub('%[ %]', '[x]')
  else
    new = line:gsub('%[x%]', '[ ]')
  end
  vim.api.nvim_set_current_line(new)
end, { desc = 'Toggle todo' })

vim.keymap.set('n', '<leader>mv', function()
  local path = vim.api.nvim_get_current_line():match('!%[.-%]%((.-)%)')
  if path then vim.fn.system('qlmanage -p ' .. vim.fn.shellescape(path) .. ' &') end
end, { desc = 'View image (Quick Look)' })

vim.api.nvim_create_autocmd('BufNewFile', {
  pattern = vim.fn.expand('~') .. '/notes/meetings/*.md',
  callback = function()
    local title = vim.b.meeting_title or vim.fn.expand('%:t:r'):gsub('^%d%d%d%d%-%d%d%-%d%d%-', ''):gsub('-', ' ')
    vim.api.nvim_buf_set_lines(0, 0, -1, false, {
      '---',
      'date: ' .. os.date('%Y-%m-%d'),
      'customer: ',
      'tags: []',
      '---',
      '',
      '# ' .. title,
      '',
      '## Notes',
      '',
      '',
      '## Screenshots',
      '',
      '',
      '## Action Items',
      '',
      '- [ ] ',
    })
    vim.api.nvim_win_set_cursor(0, { 3, 10 })  -- cursor on customer line
  end,
})

-- vim: ts=2 sts=2 sw=2 et
