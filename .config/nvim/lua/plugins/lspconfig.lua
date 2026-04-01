-- Primero define las capacidades extendidas
local default_cap = vim.lsp.protocol.make_client_capabilities()
local cmp_cap = require("cmp_nvim_lsp").default_capabilities()
local capabilities = vim.tbl_deep_extend("force", default_cap, cmp_cap)

-- Define configuraciones base para todos los servidores
vim.lsp.config("*", {
	capabilities = capabilities,
})

-- Luego activas (habilitas) los servidores que deseas
vim.lsp.enable({
	"astro",
	"clangd",
	"cssls",
	"css_variables",
	"html",
	"tailwindcss",
	"ts_ls",
	"lua_ls",
	"basedpyright",
})

-- Si necesitas configuración especial para lua_ls
vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			runtime = { version = "LuaJIT" },
			diagnostics = { globals = { "vim" } },
			workspace = {
				library = vim.api.nvim_get_runtime_file("", true),
				checkThirdParty = false,
			},
			telemetry = { enable = false },
		},
	},
})
