return {
	filetypes = { "go", "gomod", "gowork" },
	settings = {
		gopls = {
			hints = {
				rangeVariableTypes = false,
				parameterNames = false,
				constantValues = false,
				assignVariableTypes = false,
				compositeLiteralFields = false,
				compositeLiteralTypes = false,
				functionTypeParameters = false,
			},
			codelenses = {
				references = true,
				implementations = true,
				gc_details = true,
				run_govulncheck = true,
				test = true,
				generate = true,
			},

			completeUnimported = true,
			analyses = {
				unusedparams = true,
			},
		},
	},
}
