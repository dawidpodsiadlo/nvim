-- Load NVChad defaults (on_attach, capabilities, handlers)
local default = require("nvchad.configs.lspconfig").defaults()
local lspconfig = require("lspconfig")

---------------------------------------------------------------------
-- 1. Register additional servers not shipped with nvim-lspconfig
---------------------------------------------------------------------
local svlangserver_path =
  vim.fn.stdpath("data")
  .. "/mason/packages/svlangserver/node_modules/@imc-trading/svlangserver/bin/main.js"

vim.lsp.config("svlangserver", {
  cmd = { "node", svlangserver_path, "--stdio" },
  filetypes = { "verilog", "systemverilog" },
  root_dir = function(fname)
    return vim.fs.root(fname, { ".git" }) or vim.fn.getcwd()
  end,
})

vim.lsp.enable("svlangserver")

lspconfig.verible = {
  default_config = {
    cmd = { "verible-verilog-ls" }, -- Mason installs this executable
    filetypes = { "verilog", "systemverilog" },
    root_dir = lspconfig.util.root_pattern(".git", "."),
  },
}

---------------------------------------------------------------------
-- 2. Correct server names
-- These are the *actual* LSP server names recognized by nvim-lspconfig
---------------------------------------------------------------------
local servers = {
  "html",
  "cssls",
  "clangd",
  "pylsp",         -- python-lsp-server
  "pyright",       -- Python type checking
  "ruff_lsp",      -- Python linting
  "rust_analyzer", -- rust-analyzer
  "verible",       -- Verible SystemVerilog LSP
  "svlangserver",  -- Optional SystemVerilog LSP
}

---------------------------------------------------------------------
-- 3. Enable all servers using NVChad's LSP bootstrap
---------------------------------------------------------------------
vim.lsp.enable(servers)
