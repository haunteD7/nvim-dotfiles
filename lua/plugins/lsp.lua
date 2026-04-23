return {
  "neovim/nvim-lspconfig", 
  dependencies = {
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
  },
  config = function()
    require("mason").setup()

    require("mason-lspconfig").setup({
      ensure_installed = { 
	"lua_ls",
	"clangd",
      },
    })

    vim.diagnostic.config({
      underline = true,        
      virtual_text = false,    
      signs = true,
      update_in_insert = false,
      severity_sort = true,
    })

    vim.lsp.config("clangd", {
      cmd = {
	"clangd",
	"--background-index",
	"--header-insertion=never", 
      },
      filetypes = { "c", "cpp" },
      root_dir = vim.fs.root(0, {
        "compile_commands.json",
        ".git",
      }),
    })

    vim.lsp.enable("clangd")
    vim.lsp.enable("lua_ls")
  end,
}
