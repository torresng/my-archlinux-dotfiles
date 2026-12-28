-- install without yarn or npm
return {
  "iamcco/markdown-preview.nvim",
  cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
  ft = { "markdown" },
  build = function()
    vim.fn["mkdp#util#install"]()
  end,
  init = function()
    -- open preview window on entering markdown buffer (default: 0)
    vim.g.mkdp_auto_start = 0

    -- auto close preview window when switching buffer (default: 1)
    vim.g.mkdp_auto_close = 1

    -- refresh only on save or leaving insert mode (default: 0)
    vim.g.mkdp_refresh_slow = 0

    -- allow MarkdownPreview command for all filetypes (default: 0)
    vim.g.mkdp_command_for_global = 0

    -- expose preview server to network instead of localhost only (default: 0)
    vim.g.mkdp_open_to_the_world = 0

    -- custom IP for remote Vim previewing on local browser (default: '')
    vim.g.mkdp_open_ip = ""

    -- custom browser name or path (default: '')
    vim.g.mkdp_browser = "firefox"

    -- echo preview URL in command line when opening (default: 0)
    vim.g.mkdp_echo_preview_url = 0

    -- custom Vim function name to open preview URL (default: '')
    vim.g.mkdp_browserfunc = ""

    -- markdown rendering options
    vim.g.mkdp_preview_options = {
      mkit = {},
      katex = {},
      uml = {},
      maid = {},
      disable_sync_scroll = 0,
      sync_scroll_type = "middle", -- 'middle', 'top', or 'relative'
      hide_yaml_meta = 1,
      sequence_diagrams = {},
      flowchart_diagrams = {},
      content_editable = false,
      disable_filename = 0,
      toc = {},
    }

    -- absolute path to custom markdown CSS
    vim.g.mkdp_markdown_css = ""

    -- absolute path to custom highlight CSS
    vim.g.mkdp_highlight_css = ""

    -- custom server port or empty for random
    vim.g.mkdp_port = ""

    -- preview page title (${name} = file name)
    vim.g.mkdp_page_title = "「${name}」"

    -- custom folder path for images
    vim.g.mkdp_images_path = vim.fn.expand("~/.markdown_images")

    -- recognized filetypes
    vim.g.mkdp_filetypes = { "markdown" }

    -- default theme: 'dark' or 'light'
    vim.g.mkdp_theme = "dark"

    -- reuse previous preview window across files (requires mkdp_auto_close = 0)
    vim.g.mkdp_combine_preview = 0

    -- auto refresh combined preview when switching buffer (default: 1)
    vim.g.mkdp_combine_preview_auto_refresh = 1
  end,
}
