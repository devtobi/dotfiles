return {
	{
		"mason-org/mason.nvim",
		config = function()
			require("mason").setup()
		end,
	},
	{
		"mason-org/mason-lspconfig.nvim",
		dependencies = {
			"mason-org/mason.nvim",
			"neovim/nvim-lspconfig",
			"hrsh7th/cmp-nvim-lsp",
		},
		config = function()
			local capabilities = require("cmp_nvim_lsp").default_capabilities()

			-- Configure capabilities globally
			vim.lsp.config("*", {
				capabilities = capabilities,
			})

			require("mason-lspconfig").setup({
				ensure_installed = {
					"snyk_ls",
					"typos_lsp",
					"ansiblels",
					"bashls",
					"cssls",
					"dockerls",
					"docker_compose_language_service",
					"eslint",
					"emmet_ls",
					"gradle_ls",
					"html",
					"helm_ls",
					"jsonls",
					"java_language_server",
					"markdown_oxide",
					"spectral",
					"basedpyright",
					"sqlls",
					"somesass_ls",
					"taplo",
					"terraformls",
					"vue_ls",
					"lemminx",
					"yamlls",
					"lua_ls",
					"ts_ls",
				},
				automatic_enable = true,
			})
		end,
	},
	{
		"neovim/nvim-lspconfig",
		config = function()
			vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
			vim.keymap.set("n", "gd", vim.lsp.buf.definition, {})
			vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, {})
		end,
	},
}
