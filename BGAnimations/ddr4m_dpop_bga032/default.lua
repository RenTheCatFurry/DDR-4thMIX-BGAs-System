local layer1 = {
    textures = {
        {
            img = "dpop/i99_dpop 4x3 (stretch).png",
            properties = {"noframes"}
        }
    },
    effect = "kaleidoscope2",
    coloranim = 2,
    alpha = 0.75
}

local layer2 = {
    textures = {
        {
            img = "dpop/d99_dpop blackbg 4x3 (stretch).png",
            size = {80,80},
            frames = {0}
        }
    },
    effect = "tilespin",
    effectlength = 4,
    blendmode = "Add",
    coloranim = 1
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}