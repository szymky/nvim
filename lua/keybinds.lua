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

vim.keymap.set("n", "t", "<cmd>LspClangdSwitchSourceHeader<CR>", { desc = "Toggle header and source" })
