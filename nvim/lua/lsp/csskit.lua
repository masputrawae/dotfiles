local capabilities = require("blink.cmp").get_lsp_capabilities()
capabilities.textDocument.completion.completionItem.snippetSupport = true

---@type vim.lsp.Config
return {
	cmd = { "csskit", "lsp" },
	capabilities = capabilities,
	filetypes = { "css", "html", "javascript", "typescript", "typescriptreact", "javascriptreact" },
	root_markers = { "package.json", ".git" },
	init_options = {
		provideFormatter = true,
		embeddedLanguages = {
			html = true,
			css = true,
			javascript = true,
			typescript = true,
		},
		configurationSection = { "css", "html", "javascript", "typescript" },
	},
}
