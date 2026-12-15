local layer1 = {
    textures = {
        {
            rgb = {1,0,0}
        }
    },
    effect = "kaleidoscope2",
    alpha = 0.5
}

local layer2 = {
    textures = {
        {
            img = "dpop/b99_dpop 4x3 (stretch).png",
            rgb = {1,0.5,0},
            size = {80,80},
            frames = {0,1,2,3,4,5,6,7},
            delay = 1/15
        }
    },
    properties = {"mirror"}
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}
