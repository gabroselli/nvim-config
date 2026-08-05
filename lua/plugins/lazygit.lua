return {
	"kdheepak/lazygit.nvim",
	dependencies = { "nvim-lua/plenary.nvim" },
	keys = {
		{ "<leader>gg", "<cmd>LazyGit<cr>", desc = "LazyGit" },
	},
	config = function()
		vim.g.lazygit_floating_window_scaling_factor = 0.9
		vim.api.nvim_create_autocmd("TermOpen", {
			pattern = "*lazygit*",
			callback = function()
				vim.keymap.set("t", "<Esc>", "<C-\\><C-n>:close<CR>", { buffer = true, silent = true })
			end,
		})
	end,
}
