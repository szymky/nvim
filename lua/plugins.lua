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
  },
})

require("mason").setup()


