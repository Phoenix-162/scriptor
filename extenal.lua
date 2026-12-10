local word_def = {}

function scriptor.register_word(name,def)
    def.cost = def.cost or 0
    local depends = def.depends or {}
    if (type(def) ~= "table") then return end
    if type(name) ~= "string" then return end
    if type(def.on_cast) ~= "function" then return end
    if (type(depends) ~= "table") then return end


    for _ , mod in ipairs(depends) do
        if type(mod) ~= "string" then return end
        if not core.get_modpath(mod) then return end
    end
    word_def[name] = def
end

function scriptor.get_definition(name)
    if type(name) ~= "string" then return end
    if word_def[name] == nil then return end
    return word_def[name]
end

function scriptor.pay_with_wand(who,cost,tooltip)
    local player = core.get_player_by_name(who)
    local item = player:get_wielded_item()
    local charge = item:get_meta():get_int("scriptor:charge")
    local max_charge = core.get_item_group(item:get_name(),"scriptor_charge_max") or 0
    local tooltip_change = scriptor.utils.text.format_text(tooltip,{["%[dust%]"]= tostring(charge - cost),["%[dust_max%]"] = tostring(max_charge)})
    if cost <= charge then
        local meta = item:get_meta()
        meta:set_string("description",item:get_definition().description.."\n"..tooltip_change)
        charge = charge - cost
        meta:set_int("scriptor:charge",charge)
        player:set_wielded_item(item)
        return true
    else return false end
end

function scriptor.invoke_word(name,caster,index,params)
    local player = core.get_player_by_name(caster)
    if type(name) ~= "string" then return "not a string",nil end
    if type(params) ~= "table" then return "invalid",nil end
    if word_def[name] == nil then return "null",nil end
    if type(word_def[name].validate) == "function" then
        local is_fail,validate_msg = word_def[name].validate(caster)
        if is_fail then
            if type(validate_msg) == "string" then
                return validate_msg,nil
            end
            return "spell fail at index ".. tostring(index).." reason is unspecified",nil
        end
    end

    if not scriptor.pay_with_wand(caster,word_def[name].cost,scriptor.const.wand_charge_tooltip) then
        return "not enungh dust"
    end

    local err,command = word_def[name].on_cast(caster,index,params)
    if type(err) == "string" then
        return err,command
    end
    return "ok",command
end

function scriptor.cast(words,caster,reset,jump_count)
    local index = 1
    if reset == nil then reset = true end
    if reset then
        jump_count = 0
        core.get_player_by_name(caster):get_meta():set_string(scriptor.config:get("stack_meta_name"),"") -- reset the spell stack
    end
    while index <= #words do
        local err,command = scriptor.invoke_word(words[index],caster,index,words) --this is used for error code and command
        if err == "null" then
            core.chat_send_player(caster,core.colorize("#ff0000","invalid word \""..words[index].."\" at "..tostring(index)))
            break
        end

        if command then
            if command:sub(1,#"jump ") == "jump " then
                local dont_count = false
                if jump_count > scriptor.const.max_jump then
                    core.chat_send_player(caster,core.colorize("#ff0000","maximum jump reached"))
                    break
                end
                if tonumber(command:split(" ")[3]) ~= nil then dont_count = true end
                if tonumber(command:split(" ")[2]) ~= nil then index = tonumber(command:split(" ")[2]) - 1 end
                if not dont_count then jump_count = jump_count + 1 end
                dont_count = false
                goto skip
            end
        end

        if err ~= "ok" then
            core.chat_send_player(caster,core.colorize("#ff0000",err))
            break
        end
        ::skip::
        index = index + 1
    end
end