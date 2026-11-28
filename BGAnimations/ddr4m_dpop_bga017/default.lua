local layer1 = {
    textures = {
        {
            img = "dpop/j99_dpop 4x3 (stretch).png",
            size = {80,80},
            frames = {0,2,1},
            delay = 1/15
        }
    },
    coloranim = 1
}

local layer2 = {
    textures = {
        {
            img = "dpop/d99_dpop blackbg 4x3 (stretch).png",
            size = {80,80},
            frames = {3,2,1,0,5,4},
            delay = 1/15
        }
    },
    scroll = {1,4},
    coloranim = 2,
    blendmode = "InvertDest"
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}