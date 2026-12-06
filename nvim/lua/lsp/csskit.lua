local capabilities = require("blink.cmp").get_lsp_capabilities()
capabilities.textDocument.completion.completionItem.snippetSupport = true

---@type vim.lsp.Config
return {
	cmd = { "csskit", "lsp" },
	capabilities = capabilities,
	filetypes = { "css", "javascript", "typescript" },
	root_markers = { "package.json", ".git" },
}
