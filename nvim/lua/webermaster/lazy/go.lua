return {
  {
    "ray-x/go.nvim",
    dependencies = {
      "ray-x/guihua.lua",
      "neovim/nvim-lspconfig",
    },
    config = function()
      require("go").setup({
        lsp_cfg = true,
        lsp_gofmt = true, 
        goimport = "goimports", 
        trouble = true,
        luasnip = true,
        lsp_document_formatting = true, 
      })

      vim.api.nvim_create_autocmd("FileType", {
        pattern = "go",
        callback = function(args)
          local opts = { noremap = true, silent = true, buffer = args.buf }
          local map = vim.keymap.set
          
          map('n', '<Leader>b', '<cmd>GoBuild<cr>', opts)
          map('n', '<Leader>g', '<cmd>GoRun<cr>', opts)
          map('n', '<Leader>t', '<cmd>GoTest<cr>', opts)
          map('n', '<Leader>s', '<cmd>GoAltV<cr>', opts)
          map('n', '<Leader>d', '<cmd>GoDoc<cr>', opts) 
          map('n', '<Leader>db', '<cmd>GoDocBrowser<cr>', opts) 
          
          local coverage_on = false
          map('n', '<Leader>c', function()
            if coverage_on then
              vim.cmd('GoCoverage -t')
              coverage_on = false
            else
              vim.cmd('GoCoverage -p')
              coverage_on = true
            end
          end, opts)
          
          map('n', '<Leader>i', '<cmd>GoImpl<cr>', opts)
          map('n', '<Leader>r', '<cmd>GoRename<cr>', opts) 
          map('v', '<Leader>f', '<cmd>GoCodeAction<cr>', opts)
        end,
      })
    end,
    event = {"CmdlineEnter"},
    ft = {"go", "gomod"},
    build = ':lua require("go.install").update_all_sync()'
  }
}
