scriptor.register_word("say",{
    on_cast = function(caster,index) 
        local text = scriptor.utils.stack.pop_stack(caster)
        if text then
            core.chat_send_player(caster,text)
        end
    end,
})

scriptor.register_word("tes",{
    on_cast = function(caster,index) 
        core.chat_send_all("tes")
    end,
})

scriptor.register_word("push",{
    on_cast = function(caster,index,words) 
        scriptor.utils.stack.push_stack(caster,words[index+1],"word")
        return nil,"jump "..tostring(index + 2).." 1"
    end,
})


scriptor.register_word("self",{
    on_cast = function(caster,index,words)
        scriptor.utils.stack.push_stack(caster,caster,"player")
    end,
})
scriptor.register_word("fail",{
    validate = function()
        return true
    end,
    on_cast = function(caster,index,words)
        scriptor.utils.stack.push_stack(caster,caster,"player")
    end,
})


scriptor.register_word("jmp",{
    on_cast = function(caster,index,words)
        if words[index + 1] == nil then
            return 
        end
        local cmd = "jump "..words[index + 1]
        return nil,cmd
    end,
})

scriptor.register_word("boom",{
    depends = {"tnt"},
    validate = function(caster)
        local player = core.get_player_by_name(caster)
        local def = player:get_wielded_item():get_definition()
        local thing = scriptor.utils.raycast(caster,player:get_look_dir(),def.range,def.liquids_pointable)
        if thing == nil then
            return true,"target out of range"
        end
    end,
    cost = 10,
    on_cast = function(caster,index)
        local player = core.get_player_by_name(caster)
        local def = player:get_wielded_item():get_definition()
        local thing = scriptor.utils.raycast(caster,player:get_look_dir(),def.range,def.liquids_pointable)
        if thing.type == "node" then
            
            tnt.boom(thing.under,{radius = 5})
        end
    end,
})