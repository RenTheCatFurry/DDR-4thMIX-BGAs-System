local layer1 = {
    textures = {
        {
            rgb = {0,1,1}
        }
    },
    effect = "kaleidoscope1",
    alpha = 0.5
}

local layer2 = {
    textures = {
        {
            img = "rapp/f99_rapp f10 c06 8x16.png",
            size = {80,80},
            properties = {"colorama"}
        }
    },
    blendmode = "Add",
    alpha = 0.75
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}