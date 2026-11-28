local layer1 = {
    textures = {
        {
            img = "dpop/gba_dpop invert 2x2 (stretch).png",
            properties = {"noframes"}
        }
    },
    effect = "kaleidoscope2",
    coloranim = 1,
    alpha = 0.75
}

local layer2 = {
    textures = {
        {
            img = "dpop/fix000 12x16.png",
            size = {80,80},
            properties = {"colorama"}
        }
    },
    effect = "particlesup",
    blendmode = "Add",
    effectlength = 4,
    spinlength = 2,
    coloranim = 2
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}