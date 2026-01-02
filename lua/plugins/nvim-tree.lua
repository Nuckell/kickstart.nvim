return {
  'nvim-tree/nvim-tree.lua',
  version = '*',
  lazy = false,
  dependencies = {
    'nvim-tree/nvim-web-devicons',
  },
  config = function()
    require('nvim-tree').setup()

    -- Auto-open nvim-tree on startup
    local function open_nvim_tree(data)
      local directory = vim.fn.isdirectory(data.file) == 1
      if directory then
        vim.cmd.cd(data.file)
      end

      require('nvim-tree.api').tree.open()
    end

    vim.api.nvim_create_autocmd('VimEnter', {
      callback = open_nvim_tree,
    })
  end,
}
