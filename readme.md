# [NeoVim](https://neovim.io/) Config

![Showcase](./img/edit.png)


## Structure

- init.lua
- lua/
    - settings.lua
    - plugins.lua
    - lsp.lua
    - keybinds.lua

## [Settings](./lua/settings.lua)

- Colorschmeme: `retrobox`
- Mapleader: `<space>`

## [Plugins](./lua/plugins.lua)

- [nvim-web-devicons](https://github.com/nvim-tree/nvim-web-devicons)
- [lualine](https://github.com/nvim-mini/mini.pairs)
- [fzf](https://github.com/junegunn/fzf) / [fzf.vim](https://github.com/junegunn/fzf.vim)
- [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig)
- [mason](https://github.com/mason-org/mason.nvim)
- [mason lspconfig](https://github/mason-org/mason-lspconfig.nvim)
- [oil](https://github.com/stevearc/oil.nvim)
- [plenary](https://github.com/nvim-lua/plenary.nvim)
- [diffview](https://github.com/sindrets/diffview.nvim)
- [neogit](https://github.com/NeogitOrg/neogit)
- [cmake tools](https://github.com/Civitasv/cmake-tools.nvim)


## [LSPs](./lua/lsp.lua)
- Bash:     `bashls`,
- C/C++:    `clangd`,
- CSS:      `cssls`,
- HTML:     `html`,
- Json:     `jsonls`,
- Lua:      `lua_ls`,
- Python:   `pyright`,
- Rust:     `rust_analyzer`,
- TS:       `ts_ls`,
- YAML:     `yamlls`,
- CMake:    `neocmake`,

## [Keybinds](./lua/keybinds.lua)

### Normal Mode

`<leader>ff`: Find files<br>
`<leader>fg`: grep files<br>
`-`: Open file explorer<br>
`<leader>gn`: Git viewer<br>
`<leader>cg`: CMake Generate<br>
`<leader>cb`: CMake build<br>
`<leader>cr`: CMake run<br>
`<leader>cp`: CMake select preset<br>
`<leader>ct`: CMake select run target<br>
`<leader>y`: Copy to system clip board<br>
`<leader>p`: Paste from system clip board<br>
