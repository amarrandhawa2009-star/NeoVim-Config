return {
  "akinsho/toggleterm.nvim",
  version = "*",
  config = function()
    require("toggleterm").setup({
      direction = "vertical",
      size = 60,
      float_opts = {
        border = "curved",
      },
    })

    -- Toggle terminal
    vim.keymap.set("n", "<leader>tt", "<cmd>ToggleTerm<CR>", { desc = "Toggle terminal" })
    -- Exit terminal mode
    vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], { desc = "Exit terminal mode" })
    -- Move between splits from terminal
    vim.keymap.set("t", "<C-h>", [[<C-\><C-n><C-w>h]], { desc = "Move left" })
    vim.keymap.set("t", "<C-l>", [[<C-\><C-n><C-w>l]], { desc = "Move right" })
    vim.keymap.set("t", "<C-j>", [[<C-\><C-n><C-w>j]], { desc = "Move down" })
    vim.keymap.set("t", "<C-k>", [[<C-\><C-n><C-w>k]], { desc = "Move up" })

    -- Run current file based on filetype
    vim.keymap.set("n", "<leader>r", function()
      local file = vim.fn.expand("%")
      vim.cmd("w") -- Save the file before running

      local cmd
      if vim.bo.filetype == "python" then
        cmd = "python " .. file
      elseif vim.bo.filetype == "javascript" then
        cmd = "node " .. file
      elseif vim.bo.filetype == "sh" then
        cmd = "bash " .. file
      elseif vim.bo.filetype == "lua" then
        cmd = "lua " .. file
      else
        vim.notify("Unsupported filetype: " .. vim.bo.filetype, vim.log.levels.WARN)
        return
      end

      vim.cmd("TermExec cmd='" .. cmd .. "'")
    end, { desc = "Run current file in terminal" })
  end,
}
