local telescope = require("telescope")

telescope.setup({
  defaults = {
    layout_strategy = "horizontal",
    layout_config = {
      width = 0.9,
      height = 0.85,
      preview_cutoff = 120,
      prompt_position = "bottom",
    },
    sorting_strategy = "ascending",
    winblend = 10,
  }
})

