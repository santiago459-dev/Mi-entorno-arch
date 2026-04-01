local alpha = require("alpha")
local dashboard = require("alpha.themes.dashboard")
local fecha_actual = os.date("%A, %d de %B")

dashboard.section.header.val = {
	"                ##     ",
	"               ######  ",
	"              ######## ",
	"             ##########",
	"###          ##########",
	"####       #########   ",
	"  ###   #############  ",
	"  ### ###############  ",
	" ### ################  ",
	" ##################   ",
	"### ###############    ",
	"### ###############    ",
	" ############### ##    ",
	"  #####################",
	"     ############# ### ",
}

dashboard.section.buttons.val = {
	dashboard.button("e", "  Nuevo archivo", ":ene <BAR> startinsert<CR>"),
	dashboard.button("f", "󰱼  Buscar archivo", ":Telescope find_files<CR>"),
	dashboard.button("q", "  Salir", ":qa<CR>"),
}

dashboard.opts.layout = {
	{ type = "padding", val = 12 }, -- espacio arriba
	dashboard.section.header,
	{ type = "padding", val = 2 },
	dashboard.section.buttons,
	{ type = "padding", val = 2 },
	dashboard.section.footer,
}

dashboard.opts.opts.noautocmd = true
dashboard.section.footer.val = fecha_actual

alpha.setup(dashboard.opts)
