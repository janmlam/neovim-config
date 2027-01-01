vim.schedule(function()
	vim.pack.add({ { src = "https://github.com/olimorris/codecompanion.nvim" } })
	require("codecompanion").setup({
		adapters = {
			http = {
				gpt_uio = function()
					return require("codecompanion.adapters").extend("openai_compatible", {
						env = {
							url = "https://gpt.uio.no/api/v1",
							api_key = "GPT_UIO_KEY",
							chat_url = "/chat/completions",
						},
						headers = {
							["Content-Type"] = "application/json",
							["Authorization"] = "Bearer ${api_key}",
						},
						schema = {
							model = {
								default = "gpt-oss-120b",
							},
						},
					})
				end,
			},
		},
		interactions = {
			chat = {
				adapter = "gpt_uio",
			},
			inline = {
				adapter = "gpt_uio",
			},
		},
	})
end)

vim.keymap.set(
	{ "n", "v" },
	"<leader><leader>ai",
	"<cmd>CodeCompanionActions<cr>",
	{ silent = true, desc = "CodeCompanion [A]ct[i]ons" }
)
vim.keymap.set({ "n", "v" }, "<LocalLeader>a", "<cmd>CodeCompanionChat Toggle<cr>", { silent = true })
vim.keymap.set("v", "ga", "<cmd>CodeCompanionChat Add<cr>", { silent = true })

-- Expand 'cc' into 'CodeCompanion' in the command line
vim.cmd([[cab cc CodeCompanion]])
