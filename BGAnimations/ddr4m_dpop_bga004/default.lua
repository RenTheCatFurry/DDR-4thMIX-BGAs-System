local layer1 = {
    textures = {
        {
            img = "dpop/a87_dpop hsv000 5x4 (stretch).png",
            properties = {"noframes"}
        }
    },
    scroll = {8,8},
    alpha = 0.8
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
    effect = "particlesbouncein",
    effectlength = 12,
    blendmode = "Add",
    coloranim = 2
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}