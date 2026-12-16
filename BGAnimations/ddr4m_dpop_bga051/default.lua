local layer1 = {
    textures = {
        {
            img = "dpop/eba_dpop 2x2 (stretch).png",
            properties = {"noframes"}
        }
    },
    alpha = 0.75,
    coloranim = 1,
    fadelength = 1,
    fadealpha = 0.4,
    effect = "bgdistort1"
}

local layer2 = {
    textures = {
        {
            img = "dpop/d99_dpop 4x3 (stretch).png",
            size = {80,80},
            frames = {0,6},
            delay = 0,
            properties = {"framesseq"}
        }
    },
    effect = "vortexout",
    blendmode = "Add",
    coloranim = 0
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}