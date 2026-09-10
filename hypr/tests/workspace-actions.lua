local dispatched = {}
local active_workspace = { id = 1 }
local active_monitor = { name = "DP-1" }
local workspaces = {}

package.preload["utils.json"] = function()
    return { decode = function() return {} end }
end

hl = {
    dsp = {
        focus = function(spec) return { kind = "focus", spec = spec } end,
        workspace = {
            move = function(spec) return { kind = "workspace.move", spec = spec } end,
            toggle_special = function(spec) return { kind = "workspace.toggle_special", spec = spec } end,
        },
        window = {
            move = function(spec) return { kind = "window.move", spec = spec } end,
        },
    },
    dispatch = function(action)
        dispatched[#dispatched + 1] = action
        return action
    end,
    get_active_monitor = function() return active_monitor end,
    get_active_workspace = function() return active_workspace end,
    get_workspace = function(id) return workspaces[id] end,
}

local functions = dofile("hypr/utils/functions.lua")

local function reset()
    dispatched = {}
    workspaces = {}
end

reset()
workspaces[3] = { monitor = { name = "DP-3" } }
functions.wsaction("focus", "", 3)()
assert(#dispatched == 2)
assert(dispatched[1].kind == "workspace.move")
assert(dispatched[1].spec.workspace == 3)
assert(dispatched[1].spec.monitor == "DP-1")
assert(dispatched[2].kind == "focus")
assert(dispatched[2].spec.workspace == 3)

reset()
workspaces[3] = { monitor = { name = "DP-1" } }
functions.wsaction("focus", "", 3)()
assert(#dispatched == 1)
assert(dispatched[1].kind == "focus")

reset()
functions.wsaction("focus", "", 3)()
assert(#dispatched == 1)
assert(dispatched[1].kind == "focus")

reset()
workspaces[3] = { monitor = { name = "DP-3" } }
functions.wsaction("move", "", 3)()
assert(#dispatched == 1)
assert(dispatched[1].kind == "window.move")

reset()
active_workspace.id = 12
functions.wsaction("focus", "group", 3)()
assert(dispatched[1].kind == "focus")
assert(dispatched[1].spec.workspace == 22)

print("workspace-action-tests=passed scenarios=5")
