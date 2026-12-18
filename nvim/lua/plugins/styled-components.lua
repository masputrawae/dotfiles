return {}
--[[
return {
	{
		"crafts69guy/styled-components.nvim",
		dependencies = {
			"nvim-treesitter/nvim-treesitter",
			"neovim/nvim-lspconfig", -- Optional for Neovim 0.11+
		},
		ft = { "typescript", "typescriptreact", "javascript", "javascriptreact" },
		opts = {
			enabled = true,
			debug = false,
			auto_setup = true,
		},
	},

	{
		"saghen/blink.cmp",
		dependencies = { "crafts69guy/styled-components.nvim" },
		opts = function(_, opts)
			local styled = require("styled-components.blink")
			opts.sources = opts.sources or {}
			opts.sources.default = opts.sources.default or { "lsp", "path", "snippets", "buffer" }
			opts.sources.providers = opts.sources.providers or {}

			-- Add styled-components to default sources
			table.insert(opts.sources.default, "styled-components")

			-- Configure LSP source to filter cssls completions
			opts.sources.providers.lsp = vim.tbl_deep_extend("force", opts.sources.providers.lsp or {}, {
				override = {
					transform_items = styled.get_lsp_transform_items(),
				},
			})

			opts.sources.providers["styled-components"] = {
				name = "styled-components",
				module = "styled-components.completion",
				enabled = styled.enabled,
			}

			return opts
		end,
	},
}
]]
