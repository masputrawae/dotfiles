local capabilities = require("blink.cmp").get_lsp_capabilities()
capabilities.textDocument.completion.completionItem.snippetSupport = true

---@type vim.lsp.Config
return {
	cmd = function(dispatchers, config)
		local cmd = "vscode-css-language-server"
		if (config or {}).root_dir then
			local local_cmd = vim.fs.joinpath(config.root_dir, "node_modules/.bin", cmd)
			if vim.fn.executable(local_cmd) == 1 then
				cmd = local_cmd
			end
		end
		return vim.lsp.rpc.start({ cmd, "--stdio" }, dispatchers)
	end,
	filetypes = {
		"css",
		"scss",
		"less",
		"javascript",
		"typescript",
		"javascriptreact",
		"typescriptreact",
		"html",
		"templ",
	},
	init_options = {
		provideFormatter = true,
		embeddedLanguages = {
			html = true,
			css = true,
			javascript = true,
			typescript = true,
		},
		configurationSection = { "css", "html", "html", "templ", "javascript", "typescript" },
	}, -- needed to enable formatting capabilities
	root_markers = { "package.json", ".git" },
	capabilities = capabilities,
	settings = {
		css = { validate = true },
		scss = { validate = true },
		less = { validate = true },
	},
}
