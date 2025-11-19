return {
  {
    "skywind3000/asyncrun.vim",
    cmd = { "AsyncRun", "AsyncStop" }, -- lazy-load on command
    init = function()
      -- Optional: open quickfix automatically when running
      vim.g.asyncrun_open = 6 -- open quickfix when there are more than 6 lines

      -- Optional: use quickfix window at the bottom
      vim.g.asyncrun_bell = 1
    end,
    keys = {
      -- Example keymaps, adjust to taste

      -- Run current file (you can change this to make/build etc.)
      {
        "<leader>rr",
        function()
          -- Example: run current file with `make` or some custom cmd
          -- Here we just run `make`, adapt to your project:
          vim.cmd("AsyncRun make")
        end,
        desc = "AsyncRun make",
      },
      -- Stop running job
      {
        "<leader>rs",
        "<cmd>AsyncStop<CR>",
        desc = "AsyncStop",
      },
    },
  },
}
