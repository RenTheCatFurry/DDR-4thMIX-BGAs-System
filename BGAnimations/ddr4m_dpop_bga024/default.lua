local layer1 = {
    textures = {
        {
            img = "dpop/gba_dpop invert 2x2 (stretch).png",
            properties = {"noframes"}
        }
    },
    alpha = 0.6,
    effect = "bgdistort8"
}

local layer2 = {
    textures = {
        {
            img = "dpop/h99_dpop 4x3 (stretch).png",
            size = {80,80},
            frames = {1}
        }
    },
    blendmode = "Add",
    coloranim = 2,
    alpha = 0.8,
    effect = "particlesout",
    effectlength = 40,
    spinlength = 20
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}