--[[minetest.register_node("storage:controler",{
		description = "storage controler",
		tiles = {"img.png"},
		is_ground_content = false,
		groups = {snappy = 2, oddly_breakable_by_hand = 3, wool = 1, color_group = 1},
		on_construct = function(pos)
        	local meta = minetest.get_meta(pos)
        	local inv = meta:get_inventory()
        	inv:set_size("main",8)
    	end,
		can_dig = function(pos, player)
			local meta = minetest.get_meta(pos)
			local inv = meta:get_inventory()
			return inv:is_empty("main")
		end,
		on_rightclick = function(pos, node, clicker, itemstack)
			local meta = core.get_meta(pos)
			meta:set_string("formspec",
				"formspec_version[12]"..
				"size[11,10]"..
				"list[context;main;0.6,0.6;2,3;]"..
				"list[current_player;main;0.6,5;8,4;]")
		end
})]]


