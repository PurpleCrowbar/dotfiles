if vim.g.neovide then
  -- Remember window size/position
  vim.g.neovide_remember_window_size = true

  -- Animations
  vim.g.neovide_cursor_animation_length = 0.06
  vim.g.neovide_cursor_trail_size = 0.3
  vim.g.neovide_scroll_animation_length = 0.2

  -- Lower redraw rate when idle
  vim.g.neovide_refresh_rate = 60
  vim.g.neovide_refresh_rate_idle = 5

  -- Hide mouse pointer while typing
  vim.g.neovide_hide_mouse_when_typing = true

  -- Padding
  vim.g.neovide_padding_top = 4
  vim.g.neovide_padding_left = 6

  -- Ctrl +/-/0 zoom
  vim.g.neovide_scale_factor = 1.0
  local function zoom(delta)
    vim.g.neovide_scale_factor = vim.g.neovide_scale_factor * delta
  end
  vim.keymap.set("n", "<C-=>", function() zoom(1.1) end)
  vim.keymap.set("n", "<C-->", function() zoom(1 / 1.1) end)
  vim.keymap.set("n", "<C-0>", function() vim.g.neovide_scale_factor = 1.0 end)

  -- F11 fullscreen toggle
  vim.keymap.set("n", "<F11>", function()
    vim.g.neovide_fullscreen = not vim.g.neovide_fullscreen
  end)
end
