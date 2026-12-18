-- General config
swayimg.mode             = "viewer" -- mode at startup
swayimg.decoration       = true     -- window title/buttons/borders
swayimg.overlay          = true     -- window overlay mode
swayimg.exif_orientation = true     -- image orientation by EXIF

-- Image list configuration
swayimg.imagelist.order    = "numeric" -- list order
swayimg.imagelist.adjacent = true      -- add adjacent files from same dir
swayimg.imagelist.fsmon    = true      -- enable file system monitoring

-- Text overlay configuration
swayimg.text.font       = "Iosevka Slab"   -- font name
swayimg.text.size       = 12               -- font size in pixels
swayimg.text.spacing    = 0                -- line spacing
swayimg.text.padding    = 10               -- padding from window edge
swayimg.text.color      = 0xfffefefe       -- foreground text color
swayimg.text.background = 0xcc000000       -- text background color
swayimg.text.shadow     = 0xff333333       -- text shadow color

-- Image viewer mode
swayimg.viewer.set_window_background(0xcc000000) -- window background color
swayimg.viewer.text = {
    topleft = {
        "File: {name}",
        "Format: {format}",
        "File size: {sizehr}",
        "File time: {time}",
    },
    topright = {
        "Image: {list.index} of {list.total}",
        "Frame: {frame.index} of {frame.total}",
        "Size: {frame.width}x{frame.height}",
    },
    bottomleft = {
        "Scale: {scale}",
        "Size: {frame.width}x{frame.height}",
    },
}

swayimg.on_window_resize(function()
  swayimg.viewer.set_fix_scale("optimal")
end)

-- Gallery mode
swayimg.gallery.thumb_size       = 300        -- thumbnail size in pixels
swayimg.gallery.border_color     = 0xffab4649 -- border color for selected thumbnail
swayimg.gallery.selected_scale   = 1.15       -- scale for selected thumbnail
swayimg.gallery.selected_color   = 0xff333333 -- background color for selected thumbnail
swayimg.gallery.unselected_color = 0xff202020 -- background color for unselected thumbnail
swayimg.gallery.window_color     = 0xcc000000 -- window background color
swayimg.gallery.cache            = 100        -- number of thumbnails stored in memory
swayimg.gallery.preload          = false      -- preloading invisible thumbnails
swayimg.gallery.pstore           = false      -- enable persistent storage for thumbnails
swayimg.gallery.text = {
    bottomright = {
        "File: {name}"
    },
}

-- Keybindings
swayimg.viewer.on_key("h", function() swayimg.viewer.open("prev") end)
swayimg.viewer.on_key("j", function()
    local scale = swayimg.viewer.scale
    scale = scale - scale / 10
    swayimg.viewer.set_abs_scale(scale);
end)
swayimg.viewer.on_key("k", function()
    local scale = swayimg.viewer.scale
    scale = scale + scale / 10
    swayimg.viewer.set_abs_scale(scale);
end)
swayimg.viewer.on_key("l", function() swayimg.viewer.open("next") end)
swayimg.viewer.on_key("Space", function() swayimg.viewer.open("next") end)

swayimg.viewer.on_key("g", function() swayimg.viewer.open("first") end)
swayimg.viewer.on_key("Shift+g", function() swayimg.viewer.open("last") end)

swayimg.viewer.on_key("Ctrl+n", function() swayimg.viewer.open("next_dir") end)
swayimg.viewer.on_key("Ctrl+p", function() swayimg.viewer.open("prev_dir") end)

swayimg.viewer.on_key("Ctrl+h", function()
    local wnd = swayimg.get_window_size()
    local pos = swayimg.viewer.get_position()
    swayimg.viewer.set_abs_position(math.floor(pos.x + wnd.width / 10), pos.y);
end)
swayimg.viewer.on_key("Ctrl+j", function()
    local wnd = swayimg.get_window_size()
    local pos = swayimg.viewer.get_position()
    swayimg.viewer.set_abs_position(pos.x, math.floor(pos.y - wnd.height / 10));
end)
swayimg.viewer.on_key("Ctrl+k", function()
    local wnd = swayimg.get_window_size()
    local pos = swayimg.viewer.get_position()
    swayimg.viewer.set_abs_position(pos.x, math.floor(pos.y + wnd.height / 10));
end)
swayimg.viewer.on_key("Ctrl+l", function()
    local wnd = swayimg.get_window_size()
    local pos = swayimg.viewer.get_position()
    swayimg.viewer.set_abs_position(math.floor(pos.x - wnd.width / 10), pos.y);
end)

swayimg.viewer.on_key("Escape", swayimg.exit)
swayimg.viewer.on_key("q", swayimg.exit)

swayimg.gallery.on_key("Return", function() swayimg.mode = "viewer" end)

swayimg.gallery.on_key("Left", function() swayimg.gallery.select("left") end)
swayimg.gallery.on_key("Right", function() swayimg.gallery.select("right") end)
swayimg.gallery.on_key("Up", function() swayimg.gallery.select("up") end)
swayimg.gallery.on_key("Down", function() swayimg.gallery.select("down") end)

swayimg.gallery.on_key("h", function() swayimg.gallery.select("left") end)
swayimg.gallery.on_key("l", function() swayimg.gallery.select("right") end)
swayimg.gallery.on_key("k", function() swayimg.gallery.select("up") end)
swayimg.gallery.on_key("j", function() swayimg.gallery.select("down") end)

swayimg.gallery.on_key("g", function() swayimg.gallery.select("first") end)
swayimg.gallery.on_key("Shift+g", function() swayimg.gallery.select("last") end)

swayimg.gallery.on_key("q", swayimg.exit)
