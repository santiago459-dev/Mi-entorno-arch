vim.g.mapleader = " " -- El <leader> de ejecutado cuando apriete Espacio

-- key map delFormeatador de conform
--
vim.keymap.set("n", "<leader>f", function()
	require("conform").format({
		async = true,
		lsp_fallback = true, -- usa LSP si no hay formateador
	})
end, { desc = "Format file" })

-- leide hear me tonigh cause me feeling is so right

vim.keymap.set("n", "<leader>dd", function()
	diagnostics_enabled = not diagnostics_enabled
	if diagnostics_enabled then
		vim.diagnostic.enable(true)
		print("Diagnósticos activados")
	else
		vim.diagnostic.enable(false)
		print("Diagnósticos desactivados")
	end
end, { desc = "Toggle LSP diagnostics" })

-- desactivar el resaltado de linea al moment de buscar
vim.keymap.set("n", "<Esc>", "<Cmd>nohlsearch<CR><Esc>", { noremap = true, silent = true })
--

vim.keymap.set("n", "<leader>oh", function()
	vim.ui.open(vim.fn.expand("%"))
end, { desc = "Abrir archivo actual en la aplicación predeterminada (HTML → navegador)" })

---
vim.keymap.set("n", "<leader>q", ":Files<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>r", ":Buffers<CR>", { noremap = true, silent = true })

vim.keymap.set("n", "<leader>w", ":Telescope find_files<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>t", ":Telescope live_grep<CR>", { noremap = true, silent = true })

vim.keymap.set("n", "<leader>e", function()
	require("telescope").extensions.file_browser.file_browser({
		path = "%:p:h",
		select_buffer = true,
		hidden = false,
		grouped = true,
		previewer = true,
		initial_mode = "normal",
		layout_strategy = "center",
		layout_config = {
			width = 0.99,
			height = 0.99,
		},
		border = true,
		borderchars = {
			prompt = { "─", "│", " ", "│", "╭", "╮", "│", "│" },
			results = { "─", "│", "─", "│", "├", "┤", "╯", "╰" },
			preview = { "─", "│", "─", "│", "┌", "┐", "┘", "└" },
		},
	})
end, { noremap = true, silent = true })

-- comandos para movimentos entre palabras

vim.keymap.set("i", "<c-s-l>", "<C-o>w", { noremap = true, silent = true })
vim.keymap.set("n", "<c-s-l>", "w", { noremap = true, silent = true })
vim.keymap.set("v", "<c-s-l>", "e", { noremap = true, silent = true })

vim.keymap.set("i", "<c-s-h>", "<C-o>b", { noremap = true, silent = true })
vim.keymap.set("n", "<c-s-h>", "b", { noremap = true, silent = true })
vim.keymap.set("v", "<c-s-h>", "b", { noremap = true, silent = true })

-- Mapeo para depurar con dap

vim.keymap.set("n", "<F5>", ':lua require"dap".continue()<CR>', { noremap = true })
vim.keymap.set("n", "<F10>", ':lua require"dap".step_over()<CR>', { noremap = true })
vim.keymap.set("n", "<F11>", ':lua require"dap".step_into()<CR>', { noremap = true })
vim.keymap.set("n", "<F12>", ':lua require"dap".step_out()<CR>', { noremap = true })
vim.keymap.set("n", "<Leader>b", ':lua require"dap".toggle_breakpoint()<CR>', { noremap = true })
vim.keymap.set(
	"n",
	"<Leader>B",
	':lua require"dap".set_breakpoint(vim.fn.input("Breakpoint condition: "))<CR>',
	{ noremap = true }
)
vim.keymap.set(
	"n",
	"<Leader>lp",
	':lua require"dap".set_breakpoint(nil, nil, vim.fn.input("Log point message: "))<CR>',
	{ noremap = true }
)
vim.keymap.set("n", "<Leader>dr", ':lua require"dap".repl.open()<CR>', { noremap = true }) -- Para abrir el REPL
vim.keymap.set("n", "<Leader>dl", ':lua require"dap".run_last()<CR>', { noremap = true })

-- prettier

vim.keymap.set("n", "<C-p>", ":Prettier<CR>", { noremap = true, silent = true })
-- vim.keymap.set('n', '<C-s>', ':Prettier<CR>', { noremap = true, silent = true })
vim.keymap.set("n", "<C-s>", ":w<CR>", { noremap = true, silent = true })

-- utilidades

vim.keymap.set("n", "<C-Space>", 'vi"', { noremap = true }) -- seleccionar la string que esta debajo del cursor

vim.keymap.set("t", "<C-x>", [[<C-\><C-n>:ToggleTerm<CR>]], { noremap = true, silent = true })

-- vim.keymap.set('n', '<leader>\\', ':ToggleTerm direction=float <CR>') -- Entrar a la termianl flotante
vim.keymap.set("n", "<leader>/", "<C-\\><C-n>:ToggleTerm direction=float<CR>")

-- mover lineas hacia arriba o abajo en modo normal o visual
vim.keymap.set("n", "<A-j>", ":m .+1<CR>==", { noremap = true, silent = true })
vim.keymap.set("n", "<A-k>", ":m .-2<CR>==", { noremap = true, silent = true })

vim.keymap.set("x", "<A-j>", ":m '>+1<CR>gv=gv", { noremap = true, silent = true })
vim.keymap.set("x", "<A-k>", ":m '<-2<CR>gv=gv", { noremap = true, silent = true })

-- Mantener selección después de indentar a la izquierda
vim.keymap.set("v", "<", "<gv", { noremap = true, silent = true })
vim.keymap.set("v", ">", ">gv", { noremap = true, silent = true })

vim.keymap.set("n", "gd", vim.lsp.buf.definition, { noremap = true, silent = true }) -- ir al archivo debajo de del cursor (ruta)

-- mobilidad perzonalizadad
--
local modes = { "n", "v", "x" } -- normal, visual, visual block

for _, mode in ipairs(modes) do
	vim.keymap.set(mode, "<C-d>", "30<C-e>", { noremap = true })
	vim.keymap.set(mode, "<C-f>", "30<C-y>", { noremap = true })
	vim.keymap.set(mode, "<C-k>", "10<C-y>", { noremap = true })
	vim.keymap.set(mode, "<C-j>", "10<C-e>", { noremap = true })
	vim.keymap.set(mode, "<C-S-k>", "1<C-y>", { noremap = true })
	vim.keymap.set(mode, "<C-S-j>", "1<C-e>", { noremap = true })
end

-- dividir pantalla

vim.keymap.set("n", "<C-S-\\>", ":split<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<C-\\>", ":vsplit<CR>", { noremap = true, silent = true })

-- resize pantalla dividida

vim.keymap.set("n", "<C-S-Left>", ":vertical resize +5<CR>")
vim.keymap.set("n", "<C-S-Right>", ":vertical resize -5<CR>")
vim.keymap.set("n", "<C-S-Up>", ":resize +5<CR>")
vim.keymap.set("n", "<C-S-Down>", ":resize -5<CR>")

-- Ver operaciones

vim.keymap.set("n", "<Leader>m", ':lua require("nabla").popup()<CR>', { noremap = true })

-- screen shot
