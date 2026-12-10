

core.register_craftitem("scriptor:gold_dust",{
    short_description = "gold dust",
    description = "gold dust",
    groups = {scriptor_charge_worth = 1},
    inventory_image = {name = "gold_dust.png"},
})


core.register_tool("scriptor:casting_wand",{
    short_description = "casting wand",
    description = "casting wand",
    range = 100,
    groups = { scriptor_casting_wand = 1,scriptor_charge_max = 500,disable_repair = 1},
    inventory_image = {name = "casting_wand.png"},
    tool_capabilities = {
       full_punch_interval = 0,},
    on_use = function(itemstack, user, pointed_thing)
        return itemstack
    end,
    on_place = function(itemstack, placer, pointed_thing)
		return itemstack
	end,
    on_secondary_use = function(itemstack, user, pointed_thing)
		return itemstack
	end,

})
