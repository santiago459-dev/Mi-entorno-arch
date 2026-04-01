
local cmp = require("cmp")
local luasnip = require("luasnip")

-- Extiende capacidades del cliente LSP con soporte para autocompletado
local capabilities = vim.tbl_deep_extend(
  "force",
  vim.lsp.protocol.make_client_capabilities(),
  require("cmp_nvim_lsp").default_capabilities()
)

-- Configuración base para todos los servidores LSP
vim.lsp.config("*", {
  capabilities = capabilities,
})

-- Activar servidores (incluye TailwindCSS)
vim.lsp.enable({
  "tailwindcss",
})

-- ================================================================
-- Configuración de nvim-cmp
-- ================================================================

cmp.setup({
  window = {
    completion = { border = "rounded" },
    documentation = { border = "rounded" },
  },

  formatting = {
    format = function(entry, vim_item)
      local KIND_ICONS = {
        Tailwind = "󰹞󰹞󰹞󰹞󰹞󰹞󰹞󰹞",
        Color = " ",
        Snippet = " ",
      }

      -- Soporte especial para Tailwind colores
      if vim_item.kind == "Color" and entry.completion_item.documentation then
        local _, _, r, g, b = string.find(entry.completion_item.documentation, "^rgb%((%d+), (%d+), (%d+)")
        local color
        if r and g and b then
          color = string.format("%02x%02x%02x", r, g, b)
        else
          color = entry.completion_item.documentation:gsub("#", "")
        end

        local group = "Tw_" .. color
        if vim.api.nvim_call_function("hlID", { group }) < 1 then
          vim.api.nvim_command("highlight " .. group .. " guifg=#" .. color)
        end

        vim_item.kind = KIND_ICONS.Tailwind
        vim_item.kind_hl_group = group
        return vim_item
      end

      vim_item.kind = KIND_ICONS[vim_item.kind] or vim_item.kind
      return vim_item
    end,
  },

  snippet = {
    expand = function(args)
      luasnip.lsp_expand(args.body)
    end,
  },

  mapping = cmp.mapping.preset.insert({
    ["<C-b>"] = cmp.mapping.scroll_docs(-4),
    ["<C-f>"] = cmp.mapping.scroll_docs(4),
    ["<C-Space>"] = cmp.mapping.complete(),
    ["<C-e>"] = cmp.mapping.abort(),
    ["<CR>"] = cmp.mapping.confirm({ select = true }),

    ["<Tab>"] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_next_item()
      elseif luasnip.expand_or_jumpable() then
        luasnip.expand_or_jump()
      else
        fallback()
      end
    end, { "i", "s" }),

    ["<S-Tab>"] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_prev_item()
      elseif luasnip.jumpable(-1) then
        luasnip.jump(-1)
      else
        fallback()
      end
    end, { "i", "s" }),
  }),

  sources = cmp.config.sources({
    { name = "nvim_lsp" },
    { name = "luasnip" },
    { name = "path" },
  }),
})

