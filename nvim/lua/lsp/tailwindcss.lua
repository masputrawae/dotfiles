return {
	cmd = { "tailwindcss-language-server", "--stdio" },
	filetypes = {
		-- html
		"aspnetcorerazor",
		"astro",
		"astro-markdown",
		"blade",
		"clojure",
		"django-html",
		"htmldjango",
		"edge",
		"eelixir", -- vim ft
		"elixir",
		"ejs",
		"erb",
		"eruby", -- vim ft
		"gohtml",
		"gotmpl",
		"gohtmltmpl",
		"haml",
		"handlebars",
		"hbs",
		"html",
		"htmlangular",
		"html-eex",
		"heex",
		"jade",
		"leaf",
		"liquid",
		"markdown",
		"mdx",
		"mustache",
		"njk",
		"nunjucks",
		"php",
		"razor",
		"slim",
		"twig",
		-- css
		"css",
		"less",
		"postcss",
		"sass",
		"scss",
		"stylus",
		"sugarss",
		-- js
		"javascript",
		"javascriptreact",
		"reason",
		"rescript",
		"typescript",
		"typescriptreact",
		-- mixed
		"vue",
		"svelte",
		"templ",
	},
	settings = {
		tailwindCSS = {
			validate = true,
			lint = {
				cssConflict = "warning",
				invalidApply = "error",
				invalidScreen = "error",
				invalidVariant = "error",
				invalidConfigPath = "error",
				invalidTailwindDirective = "error",
				recommendedVariantOrder = "warning",
			},
			classAttributes = {
				"class",
				"className",
				"class:list",
				"classList",
				"ngClass",
				"classList",
			},
			experimental = {
				classRegex = {
					-- {{ classList "..." }}
					{
						[==[{{-?\s*(?:\$[\w]+\s*:=\s*)?classList\b([\s\S]*?)}}]==],
						[=[["'`]([^"'`]+)["'`]]=],
					},

					-- this.className = "..."
					[=[\.className\s*=\s*["'`]([^"'`]*)["'`]]=],

					-- this.classList.add("...")
					[[\.classList\.add\s*\(\s*["'`]([^"'`]*)["'`]\s*\)]],

					-- this.classList.toggle("...", ...)
					[[\.classList\.toggle\s*\(\s*["'`]([^"'`]*)["'`]\s*(?:,\s*[^)]*)?\)]],
				},
			},
			includeLanguages = {
				eelixir = "html-eex",
				eruby = "erb",
				templ = "html",
				htmlangular = "html",
				gotmpl = "html",
			},
		},
	},
}
