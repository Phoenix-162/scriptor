core.register_craft({
    type = "shaped",
    output = "scriptor:gold_dust 27",
    recipe = {
        {"default:gold_ingot", "default:gold_ingot", "default:gold_ingot"},
        {"", "", ""},
        {"", "", ""},
    },
})

core.register_craft({
    type = "cooking",
    output = "default:gold_ingot",      
    recipe = "keys:skeleton_key",        
    cooktime = 5,                     
})

core.register_craft({
    type = "shapeless",
    output = "scriptor:casting_wand",
    recipe = {"scriptor:casting_wand", "scriptor:gold_dust"},
})

core.register_craft({
    type = "shapeless",
    output = "keys:skeleton_key",
    recipe = {"scriptor:casting_wand", "scriptor:casting_wand","scriptor:gold_dust"},
})

core.register_craft({
    type = "shaped",
    output = "default:gold_ingot",
    recipe = {
        {"scriptor:gold_dust", "scriptor:gold_dust", "scriptor:gold_dust"},
        {"scriptor:gold_dust", "scriptor:gold_dust", "scriptor:gold_dust"},
        {"scriptor:gold_dust", "scriptor:gold_dust", "scriptor:gold_dust"},
    },
})