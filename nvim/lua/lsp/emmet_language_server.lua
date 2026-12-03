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
		"javascriptreact",
		"less",
		"sass",
		"scss",
		"svelte",
		"typescriptreact",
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
	},
}
