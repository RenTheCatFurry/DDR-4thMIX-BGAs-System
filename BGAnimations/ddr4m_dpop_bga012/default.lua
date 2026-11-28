local layer1 = {
    textures = {
        {
            img = "dpop/eba_dpop 2x2 (stretch).png",
            properties = {"noframes"}
        }
    },
    alpha = 0.4,
    fadelength = 6,
    fadeoffset = 1/3,
    fadealpha = 0.4
}

local layer2 = {
    textures = {
        {
            img = "dpop/j99_dpop 4x3 (stretch).png",
            size = {80,80},
            frames = {10}
        }
    },
    effect = "tilespin",
    effectlength = 4,
    blendmode = "Add",
    coloranim = 1,
    alpha = 0.9
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}