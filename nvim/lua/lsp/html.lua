local capabilities = require("blink.cmp").get_lsp_capabilities()
capabilities.textDocument.completion.completionItem.snippetSupport = true

---@type vim.lsp.Config
return {
	cmd = { "vscode-html-language-server", "--stdio" },
	filetypes = { "html", "javascript", "typescript", "javascriptreact", "typescriptreact", "templ", "gotmpl" },
	capabilities = capabilities,
	init_options = {
		provideFormatter = true,
		embeddedLanguages = { css = true, javascript = true, typescript = true },
		configurationSection = { "html", "css", "javascript", "typescript" },
	},
}
