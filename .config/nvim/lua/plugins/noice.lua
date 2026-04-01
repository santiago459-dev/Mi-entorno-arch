require("noice").setup({
  lsp = {
    progress = { enabled = true },
    hover = { enabled = true },
    signature = { enabled = true },
  },
  cmdline = {
    enabled = true,        -- <--- Habilita el cmdline
    view = "cmdline_popup",-- popup moderno (puedes cambiarlo)
    format = {
      cmdline = { pattern = "^:", icon = "", lang = "vim" },
      search_down = { kind = "search", pattern = "^/", icon = "🔍", lang = "regex" },
      search_up = { kind = "search", pattern = "^%?", icon = "🔍", lang = "regex" },
    },
  },
  messages = {
    enabled = true,
    view = "notify",
  },
  notify = {
    enabled = true,
    view = "notify",
  },
  presets = {
    bottom_search = false,     -- si prefieres la barra abajo
    command_palette = true,
    long_message_to_split = true,
    inc_rename = false,
    lsp_doc_border = true,
  },
})

