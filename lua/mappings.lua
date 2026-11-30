require "nvchad.mappings"

local map = vim.keymap.set

-- Plain NvChad mappings:
-- https://github.com/NvChad/NvChad/blob/v2.5/lua/nvchad/mappings.lua

-- General (no plugin)
map("n", "Zz", "<cmd> qa <CR>", { desc = "General Quit all" })
map("n", "<leader>sp", "<cmd> windo set spell! <CR>", { desc = "General Toggle spell checking (all windows)" })
map("n", "<leader>wr", "<cmd> windo set wrap! <CR>", { desc = "General Toggle wrap (all windows)" })
-- map("n", ";", ":", { desc = "CMD enter command mode" })
-- map("i", "jk", "<ESC>")
-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")

map("n", "<leader>gA", function()
  local file = vim.api.nvim_buf_get_name(0)
  local result = vim.system({ "git", "add", "--", file }):wait()
  if result.code == 0 then
    require("gitsigns").attach()
  else
    vim.notify(result.stderr, vim.log.levels.ERROR)
  end
end, { desc = "Git Add" })

-- Replace default mappings conflicting with xmonad
-- note: "sp" changed to "bo sp" to take full width
map({ "n", "t" }, "<A-o>", function()
  require("nvchad.term").toggle { pos = "bo sp", id = "htoggleTerm" }
end, { desc = "terminal toggleable horizontal term" })

-- Aerial: A code outline window for skimming and quick navigation
-- https://github.com/stevearc/aerial.nvim
map("n", "<leader>aa", "<cmd> AerialToggle <CR>", { desc = "Aerial Toggle" })
map("n", "<leader>an", "<cmd> AerialNavToggle <CR>", { desc = "Aerial Nav toggle" })
map("n", "<leader>aj", "<cmd> AerialNext <CR>", { desc = "Aerial Next" })
map("n", "<leader>ak", "<cmd> AerialPrev <CR>", { desc = "Aerial Prev" })

-- CMake tools
-- https://github.com/Civitasv/cmake-tools.nvim
map("n", "<leader>cd", "<cmd> CMakeDebug <CR>", { desc = "CMake Debug" })
map("n", "<leader>cp", "<cmd> CMakeSelectBuildPreset <CR>", { desc = "CMake Select build preset" })
map("n", "<leader>k", function()
  vim.cmd "wa"
  vim.cmd "Trouble quickfix close"
  if vim.fn.exists ":CMakeBuild" == 2 then
    -- vim.cmd "CMakeBuild"
    require("local.cmake").build()
  else
    vim.cmd "make"
  end
end, { desc = "CMake Write all and build" })

-- Emoji
-- https://github.com/Allaman/emoji.nvim
-- note: a space is added intentionally to workaround insertion at EOL
map("i", "<C-A-e>", " <cmd> Emoji insert <CR>", { desc = "Emoji Insert" })

-- Emoji picker
-- https://github.com/WilsonOh/emoji_picker-nvim
map("i", "<C-e>", "<cmd> EmojiPicker <CR>", { desc = "Emoji Picker" })

-- Dap
-- https://github.com/mfussenegger/nvim-dap
-- note: during a debug session, ctrl + arrow keys are mapped to step over/into/out and restart frame
map("n", "<leader>db", "<cmd> DapToggleBreakpoint <CR>", { desc = "Dap Toggle breakpoint" })
map("n", "<leader>dc", "<cmd> DapContinue <CR>", { desc = "Dap Continue" })
map("n", "<leader>dr", function()
  require("dap").run_to_cursor()
end, { desc = "Dap Run to cursor" })
map("n", "<leader>dt", "<cmd> DapTerminate <CR>", { desc = "Dap Terminate" })

-- Dap UI
-- https://github.com/rcarriga/nvim-dap-ui
map({ "n", "v" }, "<leader>de", function() -- note: run twice to enter window
  require("dapui").eval()
end, { desc = "Dap UI eval" })
map("n", "<leader>dg", function()
  require("dapui").toggle()
end, { desc = "Dap UI toggle" })

-- Dap virtual text
-- https://github.com/theHamsta/nvim-dap-virtual-text
map("n", "<leader>dv", "<cmd> DapVirtualTextToggle <CR>", { desc = "Dap Virtual text toggle" })

-- Diffview
-- https://github.com/sindrets/diffview.nvim
map("n", "<leader>gd", "<cmd> DiffviewOpen <CR>", { desc = "Diffview open" })
map("n", "<leader>gc", "<cmd> DiffviewClose <CR>", { desc = "Diffview close" })
map("n", "<leader>gh", "<cmd> DiffviewFileHistory <CR>", { desc = "Diffview history" })
map("n", "<leader>gf", "<cmd> DiffviewFileHistory % <CR>", { desc = "Diffview history (current file)" })

-- Gitsigns
-- https://github.com/lewis6991/gitsigns.nvim
map("n", "<leader>gB", "<cmd> Gitsigns blame <CR>", { desc = "Gitsigns Blame" })
map("n", "<leader>gb", "<cmd> Gitsigns blame_line <CR>", { desc = "Gitsigns Blame line" })
map("n", "<leader>gp", "<cmd> Gitsigns preview_hunk <CR>", { desc = "Gitsigns Preview hunk" })
map("n", "<leader>gr", "<cmd> Gitsigns reset_hunk <CR>", { desc = "Gitsigns Reset hunk" })
map("n", "<leader>gS", "<cmd> Gitsigns stage_buffer <CR>", { desc = "Gitsigns Stage buffer" })
map("n", "<leader>gs", "<cmd> Gitsigns stage_hunk <CR>", { desc = "Gitsigns Stage hunk" })
map("n", "<leader>gu", "<cmd> Gitsigns undo_stage_hunk <CR>", { desc = "Gitsigns Undo stage hunk" })
map("n", "]c", function()
  if vim.wo.diff then
    vim.cmd.normal { "]c", bang = true }
  else
    require("gitsigns").nav_hunk "next"
  end
end, { desc = "Gitsigns Jump to next hunk" })
map("n", "[c", function()
  if vim.wo.diff then
    vim.cmd.normal { "[c", bang = true }
  else
    require("gitsigns").nav_hunk "prev"
  end
end, { desc = "Gitsigns Jump to prev hunk" })

-- LSP
map("n", "go", "<cmd> LspClangdSwitchSourceHeader <CR>", { desc = "LSP Clangd switch source/header" })
map("n", "gs", "<cmd> LspClangdShowSymbolInfo <CR>", { desc = "LSP Clangd show symbol info" })

-- Neogit
-- https://github.com/NeogitOrg/neogit
map("n", "<leader>gg", "<cmd> Neogit <CR>", { desc = "Neogit Open" })

-- Neotest
-- https://github.com/nvim-neotest
map("n", "<leader>ta", function()
  require("neotest").run.run { suite = true }
end, { desc = "Neotest Run all" })
map("n", "<leader>td", function()
  require("neotest").run.run { strategy = "dap" }
end, { desc = "Neotest Debug nearest" })
map("n", "<leader>tf", function()
  require("neotest").run.run(vim.fn.expand "%")
end, { desc = "Neotest Run file" })
map("n", "<leader>tn", function()
  require("neotest").run.run()
end, { desc = "Neotest Run nearest" })
map("n", "<leader>to", function()
  require("neotest").output_panel.toggle()
end, { desc = "Neotest Output toggle" })
map("n", "<leader>ts", function()
  require("neotest").summary.toggle()
end, { desc = "Neotest Summary toggle" })

-- Telescope
map("n", "<C-b>", "<cmd> Telescope buffers sort_mru=true <CR>", { desc = "Telescope Find buffers (mru)" })
map("n", "<leader>fd", "<cmd> Telescope diagnostics <CR>", { desc = "Telescope Diagnostics" })
map("n", "<leader>fg", "<cmd> Telescope grep_string <CR>", { desc = "Telescope Search string under cursor" })
map("n", "<leader>fi", "<cmd> Telescope lsp_implementations <CR>", { desc = "Telescope LSP implementations" })
map("n", "<leader>fk", "<cmd> Telescope keymaps <CR>", { desc = "Telescope Keymaps" })
map("n", "<leader>fn", "<cmd> Telescope aerial <CR>", { desc = "Telescope Aerial" })
map("n", "<leader>fw", "<cmd> Telescope live_grep_args <CR>", { desc = "Telescope Live grep (args)" })
map("n", "<leader>qf", "<cmd> Telescope quickfix <CR>", { desc = "Telescope List quickfix items" })
map("n", "<leader>qh", "<cmd> Telescope quickfixhistory <CR>", { desc = "Telescope List quickfix history" })
map("n", "<leader>ss", "<cmd> Telescope lsp_document_symbols <CR>", { desc = "Telescope LSP document symbols" })
map(
  "n",
  "<leader>sw",
  "<cmd> Telescope lsp_dynamic_workspace_symbols <CR>",
  { desc = "Telescope LSP dynamic workspace symbols" }
)
map("n", "<leader>fr", "<cmd> Telescope resume <CR>", { desc = "Telescope resume" })

-- Text-case
-- https://github.com/johmsalas/text-case.nvim
-- "ga" prefix, set on plugin spec (default_keymappings_enabled)

-- Trouble
-- https://github.com/folke/trouble.nvim
map("n", "tc", function()
  vim.cmd "Trouble close"
end, { desc = "Trouble Close" })
map("n", "td", function()
  vim.cmd "Trouble diagnostics"
end, { desc = "Trouble Diagnostics" })
map("n", "tq", function()
  vim.cmd "cclose"
  vim.cmd "Trouble quickfix toggle"
end, { desc = "Trouble Toggle quickfix list" })
-- TODO: don't work nicely; but '[q' and ']q' can be used for the quicklist
-- https://github.com/folke/trouble.nvim/discussions/376
-- map("n", "tn", "<cmd> Trouble next <CR>", { desc = "Trouble next" })
-- map("n", "tp", "<cmd> Trouble prev <CR>", { desc = "Trouble prev" })
