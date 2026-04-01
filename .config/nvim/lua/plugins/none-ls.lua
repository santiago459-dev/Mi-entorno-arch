local null_ls = require("null-ls")

local augroup = vim.api.nvim_create_augroup("LspFormatting", {})

null_ls.setup({
	sources = {
		null_ls.builtins.formatting.prettier.with({
			filetypes = { "markdown", "md" },
		}),
	},
	on_attach = function(client, bufnr)
		if client.supports_method("textDocument/formatting") then
			vim.api.nvim_clear_autocmds({ group = augroup, buffer = bufnr })
			vim.api.nvim_create_autocmd("BufWritePre", {
				group = augroup,
				buffer = bufnr,
				callback = function()
					vim.lsp.buf.format({ bufnr = bufnr })
				end,
			})
		end
	end,
})

vim.api.nvim_create_autocmd("BufReadPost", {
	callback = function(args)
		local bufnr = args.buf
		local ft = vim.api.nvim_buf_get_option(bufnr, "filetype")

		-- Solo aplicar a archivos markdown
		if ft == "markdown" or ft == "md" then
			-- Buscar el cliente null-ls activo
			for _, client in pairs(vim.lsp.get_active_clients({ bufnr = bufnr })) do
				if client.name == "null-ls" and client.supports_method("textDocument/formatting") then
					-- Reaplicar los autocmds de formateo si no existen
					vim.api.nvim_clear_autocmds({ group = augroup, buffer = bufnr })
					vim.api.nvim_create_autocmd("BufWritePre", {
						group = augroup,
						buffer = bufnr,
						callback = function()
							vim.lsp.buf.format({ bufnr = bufnr })
						end,
					})
				end
			end
		end
	end,
})
