return {
  "folke/neoconf.nvim",
  opts = function(_, opts)
    opts = opts or {}

    local ok, neoconf = pcall(require, "neoconf")
    if not ok then
      -- neoconf not loaded yet; just return opts
      return opts
    end

    local function apply_makeprg_from_neoconf()
      local cfg = neoconf.get("plugins.build") or {}
      if not cfg.makeprg or cfg.makeprg == "" then
        return
      end

      vim.schedule(function()
        vim.opt_local.makeprg = cfg.makeprg
        if cfg.errorformat then
          vim.opt_local.errorformat = cfg.errorformat
        end
      end)
    end

    -- Apply when entering buffers / changing dir in a project
    vim.api.nvim_create_autocmd({ "BufEnter", "DirChanged" }, {
      callback = apply_makeprg_from_neoconf,
    })

    return opts
  end,
}
