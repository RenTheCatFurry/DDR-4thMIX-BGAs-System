local layer1 = {
    textures = {
        {
            img = "toys/ed7_toys 1x4 (stretch).png",
            rgb = {1/3,0,0},
            properties = {"noframes"}
        }
    },
    effect = "kaleidoscope1reverse",
}

local layer2 = {
    textures = {
        {
            img = "toys/cdc_toys (stretch).png",
        }
    },
    effect = "kaleidoscope1",
    blendmode = "InvertDest"
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}