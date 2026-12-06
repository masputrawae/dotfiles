return {
	cmd = { "emmet-language-server", "--stdio" },
	filetypes = {
		"astro",
		"css",
		"eruby",
		"html",
		"gotmpl",
		"htmlangular",
		"htmldjango",
		"less",
		"sass",
		"scss",
		"svelte",
		"javascriptreact",
		"typescriptreact",
		"javascript",
		"typescript",
		"vue",
		"templ",
	},
	root_markers = { ".git" },
	init_options = {
		includeLanguages = {
			templ = "html",
			gotmpl = "html",
		},

		showAbbreviationSuggestions = true,
		showExpandedAbbreviation = "always",
		showSuggestionsAsSnippets = true,

		init_options = {
			html = { options = { ["bem.enabled"] = true } },
		},
	},
}
