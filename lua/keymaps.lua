local map = vim.keymap.set

-- Set leader key
vim.g.mapleader = " "

-- Better escape
map("i", "jk", "<ESC>")

-- Window navigation
map("n", "<C-h>", "<C-w>h")
map("n", "<C-l>", "<C-w>l")
map("n", "<C-j>", "<C-w>j")
map("n", "<C-k>", "<C-w>k")

-- Move lines (IntelliJ-like Alt+Shift+Up/Down)
map("v", "J", ":m '>+1<CR>gv=gv")
map("v", "K", ":m '<-2<CR>gv=gv")

-- Keep cursor centered
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")

-- File explorer
map("n", "<leader>e", ":Neotree toggle<CR>")

-- Telescope (fuzzy finder)
map("n", "<leader>ff", ":Telescope find_files<CR>")
map("n", "<leader>fg", ":Telescope live_grep<CR>")
map("n", "<leader>fr", ":Telescope oldfiles<CR>")
map("n", "<leader>fb", ":Telescope buffers<CR>")

-- IntelliJ: Search Everywhere (Shift+Shift simulated)
map("n", "<S-Shift>", ":Telescope find_files<CR>") -- Note: Terminal might not capture double shift easily

-- LSP
map("n", "K", vim.lsp.buf.hover, { desc = "Hover Documentation" })
map("n", "gd", vim.lsp.buf.definition, { desc = "Go to Definition" })
map("n", "<C-LeftMouse>", vim.lsp.buf.definition, { desc = "Go to Definition (Ctrl+Click)" })
map("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Code Action" })
map("n", "<leader>rn", vim.lsp.buf.rename, { desc = "Rename" })

-- IntelliJ: Structure Panel
map("n", "<leader>s", "<cmd>AerialToggle! left<CR>", { desc = "Toggle Structure Panel" })

-- IntelliJ: Refactoring Menu
map("n", "<leader>re", function() require("refactoring").select_refactor() end, { desc = "Refactor Menu" })

-- IntelliJ: Visual Git
map("n", "<leader>gs", "<cmd>Neogit<CR>", { desc = "Git Status (Full UI)" })
map("n", "<leader>gd", "<cmd>DiffviewOpen<CR>", { desc = "Git Diff View" })

-- IntelliJ: Testing
map("n", "<leader>tn", function() require("neotest").run.run() end, { desc = "Run Nearest Test" })
map("n", "<leader>tf", function() require("neotest").run.run(vim.fn.expand("%")) end, { desc = "Run Current File" })
map("n", "<leader>ts", function() require("neotest").summary.toggle() end, { desc = "Test Summary" })

-- IntelliJ: Task Runner (Build Tools)
map("n", "<leader>rt", "<cmd>OverseerToggle<CR>", { desc = "Task Runner" })
map("n", "<leader>rr", "<cmd>OverseerRun<CR>", { desc = "Run Task/Build" })

-- Global Search & Replace
map("n", "<leader>S", '<cmd>lua require("spectre").toggle()<CR>', { desc = "Toggle Spectre (Search & Replace)" })

-- Debugging (DAP)
map("n", "<F5>", function() require("dap").continue() end, { desc = "Debug: Start/Continue" })
map("n", "<F10>", function() require("dap").step_over() end, { desc = "Debug: Step Over" })
map("n", "<F11>", function() require("dap").step_into() end, { desc = "Debug: Step Into" })
map("n", "<leader>b", function() require("dap").toggle_breakpoint() end, { desc = "Debug: Toggle Breakpoint" })

-- Terminal
map("n", "<C-t>", "<cmd>ToggleTerm<CR>")
function _G.set_terminal_keymaps()
  local opts = {buffer = 0}
  vim.keymap.set("t", "<esc>", [[<C-\><C-n>]], opts)
  vim.keymap.set("t", "jk", [[<C-\><C-n>]], opts)
  vim.keymap.set("t", "<C-h>", [[<Cmd>wincmd h<CR>]], opts)
  vim.keymap.set("t", "<C-j>", [[<Cmd>wincmd j<CR>]], opts)
  vim.keymap.set("t", "<C-k>", [[<Cmd>wincmd k<CR>]], opts)
  vim.keymap.set("t", "<C-l>", [[<Cmd>wincmd l<CR>]], opts)
end
vim.cmd("autocmd! TermOpen term://* lua set_terminal_keymaps()")

-- Utilities
map("n", "<leader>fn", ":enew<CR>", { desc = "New File" })
map("n", "<leader>nd", "<cmd>Noice dismiss<cr>", { desc = "Dismiss Notifications" })
map("n", "<leader>at", "<cmd>ASToggle<CR>", { desc = "Toggle Auto-Save" })
ap.set("t", "jk", [[<C-\><C-n>]], opts)
  vim.keymap.set("t", "<C-h>", [[<Cmd>wincmd h<CR>]], opts)
  vim.keymap.set("t", "<C-j>", [[<Cmd>wincmd j<CR>]], opts)
  vim.keymap.set("t", "<C-k>", [[<Cmd>wincmd k<CR>]], opts)
  vim.keymap.set("t", "<C-l>", [[<Cmd>wincmd l<CR>]], opts)
end
vim.cmd("autocmd! TermOpen term://* lua set_terminal_keymaps()")

-- Utilities
map("n", "<leader>fn", ":enew<CR>", { desc = "New File" })
map("n", "<leader>nd", "<cmd>Noice dismiss<cr>", { desc = "Dismiss Notifications" })
