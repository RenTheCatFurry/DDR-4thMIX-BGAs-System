local layer1 = {
    textures = {
        {
            img = "qdis/f88_qdis hsv000 5x3 (stretch).png",
            size = {64,64},
            frames = {10,11},
            delay = 0.5,
            properties = {"framesbeat"}
        }
    },
    scroll = {8,4},
    alpha = 0.8
}

local layer2 = {
    textures = {
        {
            img = "qdis/f88_qdis 5x3 (stretch).png",
            size = {64,64},
            frames = {0,1,2,3,4,5,6,7},
            properties = {"framesanim"}
        }
    },
    effect = "dvdbounce",
    effectlength = 5,
    blendmode = "Add",
    coloranim = 0,
    alpha = 0.8
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}