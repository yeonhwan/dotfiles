return {
  -- snaks.nvim (dashboard config)
  {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
      -- no smooth-scroll animation
      scroll = { enabled = false },
      -- inline image rendering (ghostty kitty-graphics; needs imagemagick)
      image = {
        -- show doc images as a hover float instead of inline (keeps code visible)
        doc = { inline = false },
        -- default list + svg (list is replaced wholesale, not merged)
        formats = {
          "png", "jpg", "jpeg", "gif", "bmp", "webp", "tiff", "heic",
          "avif", "mp4", "mov", "avi", "mkv", "webm", "pdf", "icns",
          "svg",
        },
      },
      dashboard = {
        preset = {
          header = [[ 
                                      |\\__/,|   (`\\ 
                                    _.|o o  |_   ) )
                                  -(((---(((--------"
	 ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗ 
	 ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║ 
	 ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║ 
	 ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║ 
	 ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║ 
	 ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝ 
                                              YEONHWAN    
  ]],
        },
        sections = {
          { section = "header" },
          { section = "startup", padding = 1 },
          { icon = "", section = "keys", title = "Defaults Menu", gap = 0, padding = 1, indent = 2 },
          { icon = " ", title = "Recent Files", section = "recent_files", indent = 2, padding = 1 },
          { icon = " ", title = "Projects", section = "projects", indent = 2, padding = 1 },
        },
      },
    },
  },
}
