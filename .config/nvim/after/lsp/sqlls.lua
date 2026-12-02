-- Postgres projects (marked by postgres-language-server.jsonc) are served by postgres_lsp,
-- which understands PL/pgSQL and checks against the live schema. Keeping sqlls off those
-- buffers stops the two from double-reporting completions and diagnostics; everywhere else
-- (MySQL, SQLite, ad-hoc .sql) sqlls still attaches as before.
-- Inherited: cmd, filetypes, settings.
---@type vim.lsp.Config
return {
  root_dir = function(bufnr, on_dir)
    if vim.fs.root(bufnr, "postgres-language-server.jsonc") then
      return
    end
    on_dir(vim.fs.root(bufnr, ".sqllsrc.json"))
  end,
}
