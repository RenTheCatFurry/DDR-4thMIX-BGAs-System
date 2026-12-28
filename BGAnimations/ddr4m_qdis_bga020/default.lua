local layer1 = {
    textures = {
        {
            img = "qdis/d8c_qdis 5x1 (stretch).png",
            size = {64,240},
            frames = {0}
        }
    },
    scroll = {6,4},
    alpha = 0.7
}

local layer2 = {
    textures = {
        {
            img = "qdis/f88_qdis 5x3 (stretch).png",
            size = {64,64},
            frames = {14,13},
            delay = 0.5,
            properties = {"framesbeat"}
        },
        {
            img = "qdis/f88_qdis 5x3 (stretch).png",
            size = {64,64},
            frames = {13,14},
            delay = 0.5,
            properties = {"framesbeat"}
        },
    },
    scroll = {2,4},
    coloranim = 5
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}