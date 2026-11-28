local layer1 = {
    textures = {{}},
    alpha = 0.75,
    coloranim = 1
}

local layer2 = {
    textures = {
        {
            img = "dpop/d99_dpop 4x3 (stretch).png",
            size = {80,80},
            frames = {6,10},
            delay = 0,
            properties = {"framesseq"}
        }
    },
    blendmode = "Add",
    coloranim = 11,
    effect = "particlesdown",
    effectlength = 10/3,
    effectstep = 1,
    spinlength = 10/3,
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}