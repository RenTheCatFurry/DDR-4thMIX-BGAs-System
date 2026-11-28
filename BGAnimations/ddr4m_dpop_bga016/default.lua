local layer1 = {
    textures = {
        {
            img = "dpop/gba_dpop 2x2 (stretch).png",
            properties = {"noframes"}
        }
    }
}

local layer2 = {
    textures = {
        {
            img = "dpop/d99_dpop 4x3 (stretch).png",
            size = {80,80},
            frames = {8,9},
            delay = 0,
            properties = {"framesseq"}
        }
    },
    effect = "particlesdown",
    effectlength = 10,
    spinlength = 8,
    coloranim = 3
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}