local layer1 = {
    textures = {
        {
            img = "dpop/i99_dpop 4x3 (stretch).png",
            properties = {"noframes"}
        }
    },
    alpha = 2/3
}

local layer2 = {
    textures = {
        {
            img = "dpop/j99_dpop 4x3 (stretch).png",
            size = {80,80},
            frames = {8,9},
            delay = 0,
            properties = {"framesseq"}
        }
    },
    coloranim = 2,
    blendmode = "Add",
    effect = "particlesbouncein",
    effectlength = 9
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}