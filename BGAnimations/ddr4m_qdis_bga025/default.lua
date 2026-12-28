local layer1 = {
    textures = {
        {
            img = "qdis/b87_qdis 5x4 (stretch).png",
            size = {64,60},
            frames = {0}
        },
        {
            img = "qdis/b87_qdis hsv000 5x4 (stretch).png",
            size = {64,60},
            frames = {0}
        }
    },
    scroll = {2,4},
    alpha = 0.8
}

local layer2 = {
    textures = {
        {
            img = "qdis/f88_qdis 5x3 (stretch).png",
            size = {64,64},
            frames = {8}
        }
    },
    blendmode = "Add",
    coloranim = 0,
    effect = "particlesdown",
    effectlength = 4
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}