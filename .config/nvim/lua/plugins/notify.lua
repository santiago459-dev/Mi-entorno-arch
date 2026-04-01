require("notify").setup({
	stages = "fade_in_slide_out",
	timeout = 2000,
	render = "compact",
	top_down = false,
	zindex = 1000000,
})

vim.notify = require("notify")
