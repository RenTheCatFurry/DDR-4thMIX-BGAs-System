local layer1 = {
    textures = {
        {
            img = "toys/ed7_toys 1x4 (stretch).png",
            rgb = {0,0,1},
            glow = {0,0,1,57/255},
            properties = {"noframes"}
        }
    },
    effect = "kaleidoscope1",
    coloranim = 2,
    alpha = 7/8
}

local layer2 = {
    textures = {
        {
            img = "toys/g88_toys 5x3 (stretch).png",
            frames = {7},
            size = {64,64}
        }
    },
    blendmode = "Add",
    coloranim = 0,
    effect = "particlesup",
    effectlength = 4,
    spinlength = 3
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}