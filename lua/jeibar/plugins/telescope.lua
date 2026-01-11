return {
  'nvim-telescope/telescope.nvim',
  dependencies = { 'nvim-lua/plenary.nvim' },

  config = function()
    require('telescope').setup({
      defaults = {
        -- your defaults...
      },

      pickers = {
        find_files = {
          -- theme = "dropdown",
        }
      },

      extensions = {
        -- any extensions...
      }
    })

    -- If you install extensions:
    -- require('telescope').load_extension('fzf')
  end
}

