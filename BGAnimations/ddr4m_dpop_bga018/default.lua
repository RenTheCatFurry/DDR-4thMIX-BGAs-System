local layer1 = {
    textures = {
        {
            img = "dpop/b99_dpop 4x3 (stretch).png",
            size = {80,80},
            frames = {8}
        },
        {
            img = "dpop/b99_dpop 4x3 (stretch).png",
            size = {80,80},
            frames = {9}
        }
    },
    scroll = {2,4},
    alpha = 0.6
}

local layer2 = {
    textures = {
        {
            img = "dpop/h99_dpop 4x3 (stretch).png",
            size = {80,80},
            delay = 1/15,
            properties = {"framesseq", "framesreverse"}
        }
    },
    blendmode = "Add",
    effect = "particlesdown",
    effectlength = 5
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}