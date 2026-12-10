vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0

vim.g.mapleader = " "

vim.opt.cursorline = true
vim.opt.expandtab = true
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.scrolloff = 8
vim.opt.shiftwidth = 2
vim.opt.signcolumn = "yes"
vim.opt.smartindent = true
vim.opt.tabstop = 2
vim.opt.termguicolors = true
vim.opt.updatetime = 300
vim.opt.wrap = false

vim.opt.autocomplete = true

vim.opt.completeopt = { "menuone", "noselect", "popup" }
vim.opt.winborder = "rounded"
vim.opt.complete = ".,o"
vim.o.termguicolors = true
vim.cmd.colorscheme("retrobox")

vim.pack.add({
  "https://github.com/nvim-tree/nvim-web-devicons",
  "https://github.com/nvim-lualine/lualine.nvim",
  "https://github.com/nvim-mini/mini.pairs",
  "https://github.com/junegunn/fzf",
  "https://github.com/junegunn/fzf.vim",
  "https://github.com/neovim/nvim-lspconfig",
  "https://github.com/mason-org/mason.nvim",
  "https://github.com/mason-org/mason-lspconfig.nvim",
  "https://github.com/stevearc/oil.nvim",

  "https://github.com/nvim-lua/plenary.nvim",
  "https://github.com/sindrets/diffview.nvim",
  "https://github.com/NeogitOrg/neogit",

  "https://github.com/Civitasv/cmake-tools.nvim",
})

require("lualine").setup({
  options = {
    icons_enabled = true,
    component_separators = "|",
    section_seperators = "",
  },
  sections = {
    lualine_x = { "encoding", {"fileformat", symbols = { unix = "LF", dos = "CRLF", mac = "CR" } }, "filetype" },
  },
})

require("oil").setup()

require("mini.pairs").setup()

require("neogit").setup({})

local qt_bin = "C:/Qt/6.11.3/mingw_64/bin"
if vim.fn.isdirectory(qt_bin) == 1 then
  vim.env.PATH = qt_bin .. ";" .. vim.env.PATH
end

require("cmake-tools").setup({
  cmake_build_directory = "build",
  cmake_compile_commands_options = { action = "none" },
})

vim.diagnostic.config({ virtual_text = true })


vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      runtime = { version = "LuaJIT" },
      workspace = {
        checkThirdParty = false,
        library = { vim.env.VIMRUNTIME },
      },
    },
  },
})

vim.lsp.config("clangd", {
  cmd = {
    "clangd",
    "--header-insertion=never",
    "--query-driver=C:/Qt/Tools/*/bin/*.exe,C:/Strawberry/c/bin/*.exe",
  },
})

require("mason").setup()

require("mason-lspconfig").setup({
  ensure_installed = {
    "bashls",
    "clangd",
    "cssls",
    "html",
    "jsonls",
    "lua_ls",
    "pyright",
    "rust_analyzer",
    "ts_ls",
    "yamlls",
    "cmake",
  }
})

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(ev)
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    if client and client:supports_method("textDocument/completion") then
      vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
    end

    local opts = function(desc) return { buffer = ev.buf, desc = desc } end
    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts("Go to definition"))
    vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts("Go to declaration"))
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = {"c", "cpp"},
  callback = function()
    vim.bo.expandtab = false
    vim.bo.shiftwidth = 4
    vim.bo.tabstop = 4
  end,
})


vim.keymap.set("n", "<leader>ff", "<cmd>Files<CR>", { desc = "Find files" })
vim.keymap.set("n", "<leader>fg", "<cmd>RG<CR>", { desc = "Live grep" })

vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })

vim.keymap.set("n", "<leader>gn", "<cmd>Neogit<cr>", { desc = "Neogit" })

vim.keymap.set("n", "<leader>cg", "<cmd>CMakeGenerate<CR>", { desc = "CMake configure" })
vim.keymap.set("n", "<leader>cb", "<cmd>CMakeBuild<CR>", { desc = "CMake build" })
vim.keymap.set("n", "<leader>cr", "<cmd>CMakeRun<CR>", { desc = "CMake run" })
vim.keymap.set("n", "<leader>cp", "<cmd>CMakeSelectConfigurePreset<CR>", { desc = "CMake select preset" })
vim.keymap.set("n", "<leader>ct", "<cmd>CMakeSelectLaunchTarget<CR>", { desc = "CMake select run target" })

vim.keymap.set("n", "<leader>y", "+y", { desc = "Copy into the system clip board" })
vim.keymap.set("n", "<leader>p", "+p", { desc = "Paste from the system clip board" })
