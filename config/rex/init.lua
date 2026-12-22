-- Returns the Rex server that owns the focused session (remote host or local).
-- Use inside custom actions / function bindings: pass ctx.session_id and
-- ctx.block_id explicitly, since rex.server() doesn't fill them in.
local function session_server(ctx)
  return ctx.server and rex.server(ctx.server) or rex
end

-- Example:
-- rex.action{
--   name = "scratch",
--   title = "New Scratch Tab",
--   run = function(ctx)
--     local srv = session_server(ctx)
--     local win, err = srv.session.new_window{
--       session_id = ctx.session_id,
--       layout = rex.layout.block{ flavor = "com.superlogical.terminal.shell" },
--     }
--     if err then error(err, 0) end
--     return win
--   end,
-- }
-- rex.bind("ctrl+space>s", "scratch")

-- TABS --
rex.bind("ctrl+space>c", "client.tab.new")
rex.bind("ctrl+space>n", "client.tab.next")
rex.bind("ctrl+space>p", "client.tab.previous")

-- PANES --
rex.bind("ctrl+space>shift+5", "pane.split", { direction = "right" })
rex.bind("ctrl+space>shift+'", "pane.split", { direction = "down" })
rex.bind("ctrl+space>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+space>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+space>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+space>l", "pane.focus", { direction = "right" })
rex.bind("ctrl+space>z", "pane.zoom")

-- PANE RESIZE --
rex.mode("resize", { exclusive = true })
rex.bind("ctrl+space>r", "client.mode.enter", { name = "resize" })

rex.bind("resize/h", "pane.resize", { direction = "left" })
rex.bind("resize/l", "pane.resize", { direction = "right" })
rex.bind("resize/k", "pane.resize", { direction = "up" })
rex.bind("resize/j", "pane.resize", { direction = "down" })

-- PANE MOVEMENT --
rex.bind("ctrl+space>shift+h", "pane.move", { direction = "left" })
rex.bind("ctrl+space>shift+l", "pane.move", { direction = "right" })
rex.bind("ctrl+space>shift+k", "pane.move", { direction = "up" })
rex.bind("ctrl+space>shift+j", "pane.move", { direction = "down" })

-- Hold shift for bigger steps
rex.bind("resize/shift+h", "pane.resize", {
  direction = "left",
  amount = 15,
})
rex.bind("resize/shift+l", "pane.resize", {
  direction = "right",
  amount = 15,
})

rex.bind("resize/=", "pane.balance")
rex.bind("resize/enter", "client.mode.exit")
