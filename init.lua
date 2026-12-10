local modpath = core.get_modpath(core.get_current_modname())
scriptor = {}
scriptor.const = {}

scriptor.config = Settings(modpath.."/mod.conf")

scriptor.const.stack_meta_name = scriptor.config:get("stack_meta_name") or "scriptor:stack"
scriptor.const.wand_charge_tooltip = scriptor.config:get("wand_charge_tooltip") or "contains: [[dust]/[dust_max]] dust"
scriptor.const.max_jump = tonumber(scriptor.config:get("max_jump")) or 60


dofile(modpath.."/utils.lua")
dofile(modpath.."/extenal.lua")
dofile(modpath.."/registry/words.lua")
dofile(modpath.."/registry/node.lua")
dofile(modpath.."/registry/items.lua")
dofile(modpath.."/registry/recipes.lua")
dofile(modpath.."/registry/events.lua")