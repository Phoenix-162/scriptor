scriptor.utils = {}
scriptor.utils.group = {}
scriptor.utils.stack = {}
scriptor.utils.text = {}
function scriptor.utils.stack.push_stack(who,data,typeName)
    if type(who) ~= "string" or type(data) ~= "string" then return end
    if type(data) ~= "string" or type(data) ~= "string" then return end
    if type(typeName) ~= "string" or type(data) ~= "string" then return end
    local player = core.get_player_by_name(who)
    local stack = player:get_meta():get_string(scriptor.const.stack_meta_name)
    stack = stack.." "..typeName..":"..data
    core.get_player_by_name(who):get_meta():set_string(scriptor.const.stack_meta_name,stack)
end

function scriptor.utils.stack.pop_stack(who)
    local player = core.get_player_by_name(who)
    local stack = scriptor.utils.stack.get_stack(who)
    if #stack == 0 then return end
    local item = stack[#stack]
    stack[#stack] = nil
    core.get_player_by_name(who):get_meta():set_string(scriptor.const.stack_meta_name,table.concat(stack," ",1,#stack))
    return item
end

function scriptor.utils.stack.get_top(who)
    local player = core.get_player_by_name(who)
    local stack = scriptor.utils.get_stack(who)
    if #stack == 0 then return end
    local item = stack[#stack]
    core.get_player_by_name(who):get_meta():set_string(scriptor.const.stack_meta_name,table.concat(stack," ",1,#stack))
    return item
end

function scriptor.utils.stack.get_stack(who)
    return core.get_player_by_name(who):get_meta():get_string(scriptor.const.stack_meta_name):split(" ")
end

function scriptor.utils.stack.stack_empty(who)
    local player = core.get_player_by_name(who)
    local stack = player:get_meta():get_string(scriptor.const.stack_meta_name)
    return stack == ""
end

function scriptor.utils.raycast(player_name,dir,range,allow_liquid)
    -- Calculate eye position including eye offset
    local player = core.get_player_by_name(player_name)
    local eye_pos = player:get_pos()
    local first, third = player:get_eye_offset()
    eye_pos.y = eye_pos.y + player:get_properties().eye_height
    eye_pos = vector.add(eye_pos, vector.divide(first, 10)) 
    for pointed_thing in core.raycast(eye_pos, vector.add(eye_pos, vector.multiply(dir,range)), true, allow_liquid) do
        if pointed_thing.ref ~= player then return pointed_thing end
    end
end

function scriptor.utils.text.format_text(text,markers)
    if type(markers) ~= "table" then return end
    if type(text) ~= "string" then return end
    for key,value in pairs(markers) do 
        if type(key) ~= "string" then goto skip end
        if type(value) ~= "string" then goto skip end
        text = text:gsub(key,value)
        ::skip::
    end
    return text
end




function scriptor.utils.group.add_group(item_name,groups)
    if (type(groups) ~= "table") then return end
    if type(item_name) ~= "string" then return end
    local def = core.registered_items[item_name]
    if def then
        local groups = table.copy(def.groups or {})
    end
end
