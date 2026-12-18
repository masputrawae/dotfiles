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
			},
			experimental = {
				classRegex = {
					-- this.className = "flex"
					[=[\.className\s*=\s*["'`]([^"'`]*)["'`]]=],

					-- this.className = cn("flex", ...)
					{
						[=[\.className\s*=\s*cn\(([^)]*)\)]=],
						[=[["'`]([^"'`]*)["'`]]=],
					},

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
