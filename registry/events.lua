local recharge_wand = function(output,player,items,craft_inv,preview)
    local charge_add = 0
    local tool_stack = nil
    local has_repair_item = false
    local is_valid = true
    local repair_item = nil
    for idx, item in ipairs(items) do
        local is_wand = core.get_item_group(item:get_name(), "scriptor_casting_wand") or 0
        local charge_worth  = core.get_item_group(item:get_name(),"scriptor_charge_worth")

        if is_wand == 0 and charge_worth == 0 and not item:is_empty()then
            is_valid = false
            goto skip
        end
        if charge_worth ~= 0 and has_repair_item then
            is_valid = false
            goto skip
        end
        if is_wand ~= 0 and tool_stack then
            is_valid = false
            goto skip
        end
        if is_wand ~= 0 then
            tool_stack = item
        elseif charge_worth ~= 0 then
            has_repair_item = true
            charge_add = charge_worth*item:get_count()
        end
        ::skip::
    end
    if tool_stack and has_repair_item and is_valid then
        local output_meta = output:get_meta()
        output_meta:from_table(tool_stack:get_meta():to_table())
        local charge_max = core.get_item_group(tool_stack:get_name(),"scriptor_charge_max") or 0
        local charge = output_meta:get_int("scriptor:charge") + charge_add
        local tooltip = scriptor.utils.text.format_text(
            scriptor.const.wand_charge_tooltip,
            {["%[dust%]"]= tostring(charge),["%[dust_max%]"] = tostring(charge_max)})
        output_meta:set_int("scriptor:charge",charge)
        output_meta:set_string("description",output:get_definition().description.."\n"..tooltip)
        if not preview then
            craft_inv:set_list("craft",{})
        end
        if charge > charge_max then
            return ItemStack("")
        end
        return output
    end
end
core.register_on_chat_message(function(name, message)
    local player = core.get_player_by_name(name)
    local item = player:get_wielded_item()
    local words = message:split(" ")
    
    local is_wand = core.get_item_group(item:get_name(), "scriptor_casting_wand") or 0
    if is_wand == 0 then return end
    scriptor.cast(words,name)
end
)
-- handle wand recharging
core.register_on_craft(function(itemstack, player, old_craft_grid, craft_inv)
    return recharge_wand(itemstack,player,old_craft_grid,craft_inv,false)
end)

core.register_craft_predict(function(itemstack, player, old_craft_grid, craft_inv)
    return recharge_wand(itemstack,player,old_craft_grid,craft_inv,true)
end)