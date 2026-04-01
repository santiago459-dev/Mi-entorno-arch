require("config.options")
require("config.keymaps")

require("plugins.cmp")
require("plugins.lspconfig")
require("plugins.alpha")
require("plugins.lualine")
require("plugins.none-ls")
require("plugins.telescope")
require("plugins.notify")

vim.cmd("colorscheme  gruvbox-material")

return require("packer").startup(function()
	use("wbthomason/packer.nvim") -- Packer se gestiona a sí mismo

	-- Colorscheme

	require("plugins.color")(use)

	-- mejora el rendimiento haciendo q las oparaciones i/o sean de manera async

	use("nvim-neotest/nvim-nio")

	-- plenary

	use("nvim-lua/plenary.nvim")

	-- Notificaciones

	use({
		"rcarriga/nvim-notify",
		config = function()
			require("notify").setup()
		end,
	})

	-- autocompletado cmp
	--
	use({ "saadparwaiz1/cmp_luasnip" })

	use({
		"L3MON4D3/LuaSnip",
		-- follow latest release.
		tag = "v2.*", -- Replace <CurrentMajor> by the latest released major (first number of latest release)
		-- install jsregexp (optional!:).
		run = "make install_jsregexp",
		config = function()
			require("luasnip.loaders.from_vscode").lazy_load()
		end,
	})
	use({
		"hrsh7th/nvim-cmp",
		requires = {
			"hrsh7th/cmp-nvim-lsp", -- fuente LSP
			"hrsh7th/cmp-buffer", -- fuente del buffer
			"hrsh7th/cmp-path", -- fuente de rutas
			"hrsh7th/cmp-cmdline", -- fuente para comandos
			"L3MON4D3/LuaSnip", -- snippets
			"saadparwaiz1/cmp_luasnip", -- fuente de snippets
		},
	})

	-- gestor de lsp

	use("neovim/nvim-lspconfig")
	use("williamboman/mason-lspconfig.nvim")
	use({
		"williamboman/mason.nvim",
		config = function()
			require("mason").setup()
		end,
	})

	-- Remplazo de null-ls

	use({
		"nvimtools/none-ls.nvim",
	})

	-- Identacion

	use("MunifTanjim/prettier.nvim")

	-- Mejor analisis de codigo fuente

	use("nvim-treesitter/nvim-treesitter")

	-- Extencion para el paquete fzf + compatibilidad con nvim

	use("junegunn/fzf.vim")

	-- Mostrar iconos tipo nerd fonts

	use("nvim-tree/nvim-web-devicons")

	-- Libreria para psudo-graficos en nvim

	use("MunifTanjim/nui.nvim")

	-- Ventanas flotantes (dependecnaia para nui.nvim)

	use("nvim-lua/popup.nvim")

	-- Interfaz psudo-grafica para mostrar los atajos de teclados

	use("folke/which-key.nvim")

	-- Transparencia

	use("xiyaowong/transparent.nvim")

	-- IA
	-- use({ "github/copilot.vim" })

	-- add this to the file where you setup your other plugins:

	-- Inicio bonito + Animaciones en nvim

	use({
		"goolord/alpha-nvim",
		config = function()
			require("alpha").setup(require("alpha.themes.dashboard").config)
		end,
	})

	use({
		"echasnovski/mini.animate",
		config = function()
			require("mini.animate").setup()
		end,
	})

	-- Comentar facilmente + Terminal

	use({
		"numToStr/Comment.nvim",
		config = function()
			require("Comment").setup()
		end,
	})

	use({
		"akinsho/toggleterm.nvim",
		tag = "*",
		config = function()
			require("toggleterm").setup()
		end,
	})

	-- Lineas entre las tabulaciones + auto-cierre de signos

	use({
		"lukas-reineke/indent-blankline.nvim",
		config = function()
			require("ibl").setup({})
		end,
	})

	use({
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		config = function()
			require("nvim-autopairs").setup({})
		end,
	})

	-- tools para tailwind + Mejora la interfaz de msg, comands y notificaciones

	use({
		"luckasRanarison/tailwind-tools.nvim",
		name = "tailwind-tools",
		build = ":UpdateRemotePlugins",
		dependencies = {
			"nvim-treesitter/nvim-treesitter",
		},
		opts = {}, -- your configuration
	})

	use({
		"folke/noice.nvim",
		requires = {
			"MunifTanjim/nui.nvim",
			"rcarriga/nvim-notify",
		},
		config = function()
			require("plugins.noice")
		end,
	})

	-- Buscadores fuzy

	use({
		"nvim-telescope/telescope.nvim",
		requires = { "nvim-lua/plenary.nvim" },
		config = function()
			require("telescope").setup({
				extensions = {
					file_browser = {
						theme = "ivy",
						hijack_netrw = true,
					},
				},
			})
			require("telescope").load_extension("file_browser")
		end,
	})

	use({
		"nvim-telescope/telescope-file-browser.nvim",
		requires = { "nvim-telescope/telescope.nvim", "nvim-lua/plenary.nvim" },
	})

	-- Mejor barra de estado

	use({
		"nvim-lualine/lualine.nvim",
		requires = { "nvim-tree/nvim-web-devicons", opt = true },
		config = function()
			require("lualine").setup({})
		end,
	})

	-- markdown preview dentro del editor

	use({ "iamcco/markdown-preview.nvim" })

	use({ "nvim-mini/mini.nvim", version = "*" })

	use({
		"MeanderingProgrammer/render-markdown.nvim",
		after = { "nvim-treesitter" },
		requires = { "echasnovski/mini.nvim", opt = true }, -- if you use the mini.nvim suite
		-- requires = { 'echasnovski/mini.icons', opt = true }, -- if you use standalone mini plugins
		-- requires = { 'nvim-tree/nvim-web-devicons', opt = true }, -- if you prefer nvim-web-devicons
		config = function()
			require("render-markdown").setup({
				anti_conceal = {
					enabled = true,
				},
				render_modes = true,
				heading = {
					enabled = true,
					position = "inline", -- mantiene títulos sin padding bloque
					backgrounds = { "RenderMarkdownHdNoBg" },
				},
			})
		end,
	})

	-- Utilizar multiples cursores

	use({
		"jake-stewart/multicursor.nvim",
		branch = "1.0",
		config = function()
			require("plugins.multi-cursor")
		end,
	})

	-- Transparencia en nvim

	use({
		"tribela/transparent.nvim",
		event = "VimEnter",
		config = true,
	})

	-- Formaterador mas general
	use({
		"stevearc/conform.nvim",
		config = function()
			require("conform").setup({
				formatters_by_ft = {
					lua = { "stylua" },
					markdown = { "prettier" },
					python = { "black" },
				},
				format_on_save = {
					lsp_fallback = false,
				},
			})
		end,
	})

	-- un autocompletado mas espesifco para lua
	use({
		"lopi-py/luau-lsp.nvim",
		dependencies = { "nvim-lua/plenary.nvim" },
	})

	-- Formulas matematicas
	use("jbyuki/nabla.nvim")
end)
