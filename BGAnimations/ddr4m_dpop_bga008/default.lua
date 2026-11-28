local layer1 = {
    textures = {
        {
            img = "dpop/b99_dpop 4x3 (stretch).png",
            size = {80,80},
            frames = {0,1,2,3,4,5,6,7},
            delay = 1/15
        }
    },
    alpha = 0.5
}

local layer2 = {
    textures = {
        {
            img = "dpop/d99_dpop 4x3 (stretch).png",
            size = {80,80},
            frames = {11}
        }
    },
    coloranim = 2,
    effect = "particlesdown",
    effectlength = 6,
    spinlength = 4
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}