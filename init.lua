vim.opt.number = true
vim.opt.termguicolors = true
if not pcall(vim.cmd, "colorscheme retrobox") then
  vim.cmd("colorscheme desert")
end
vim.cmd("syntax enable")
vim.cmd("filetype plugin indent on")

-- Show Ex command suggestions as you type without preselecting a match.
if vim.fn.exists("*wildtrigger") == 1 then
  vim.opt.wildmenu = true
  vim.opt.wildmode = "noselect,full"
  vim.opt.wildoptions:append("pum")
  vim.api.nvim_create_autocmd("CmdlineChanged", {
    group = vim.api.nvim_create_augroup("CommandLineCompletion", { clear = true }),
    pattern = ":",
    command = "call wildtrigger()",
  })
end

-- Open the bundled netrw explorer in tree mode with :Lexplore.
vim.g.netrw_liststyle = 3
if vim.fn.has("nvim-0.13") == 1 then
  vim.g.loaded_nvim_dir_plugin = 1
  vim.cmd("packadd netrw")
end

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("JsTsIndent", { clear = true }),
  pattern = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
  callback = function(event)
    local options = vim.bo[event.buf]
    options.expandtab = true
    options.tabstop = 2
    options.shiftwidth = 2
    options.softtabstop = 2
  end,
})

-- Use TypeScript syntax inside Vue's TypeScript script blocks.
vim.api.nvim_create_autocmd("Syntax", {
  group = vim.api.nvim_create_augroup("VueScriptSyntax", { clear = true }),
  pattern = "vue",
  callback = function()
    local previous_syntax = vim.b.current_syntax
    vim.b.current_syntax = nil
    vim.cmd("syntax include @vueTypeScript syntax/typescript.vim")
    vim.b.current_syntax = previous_syntax
    vim.cmd([[
      syntax region vueTypeScript keepend contains=htmlScriptTag,@vueTypeScript
        \ start=+<script\>\_[^>]*\<lang\_s*=\_s*\%("ts"\|'ts'\|ts\%(\_s\|>\)\@=\)\_[^>]*>+
        \ end=+</script\_s*>+me=s-1
    ]])
  end,
})

vim.pack.add({
  { src = "https://github.com/nvim-lua/plenary.nvim", version = "74b06c6c75e4eeb3108ec01852001636d85a932b" },
  { src = "https://github.com/nvim-telescope/telescope.nvim", version = "v0.2.2" },
  { src = "https://github.com/lewis6991/gitsigns.nvim", version = "v2.1.0" },
  { src = "https://github.com/esmuellert/codediff.nvim", version = "v4.2.2" },
})

require("gitsigns").setup({})
require("codediff").setup({
  keymaps = {
    view = {
      next_file = "n",
      prev_file = "p",
    },
  },
})

local dependency_paths = { [=[^node_modules[/\]]=], [=[[/\]node_modules[/\]]=] }
require("telescope").setup({
  pickers = {
    find_files = { file_ignore_patterns = dependency_paths },
    live_grep = { file_ignore_patterns = dependency_paths },
  },
})
local telescope = require("telescope.builtin")
vim.keymap.set("n", "<leader>ff", telescope.find_files, { desc = "Find files" })
vim.keymap.set("n", "<leader>fg", telescope.live_grep, { desc = "Search project text" })
vim.keymap.set("n", "<leader>fb", telescope.buffers, { desc = "Find open buffers" })
