local layer1 = {
    textures = {
        {
            img = "qdis/g86_qdis 5x5 (stretch).png",
            properties = {"noframes"}
        }
    },
    fadelength = 1,
    blinkalpha = 0,
    properties = {"fadelinear", "fadeout"}
}

local layer2 = {
    textures = {
        {
            img = "qdis/e8c_qdis 5x1 (stretch).png",
            size = {64,240},
            frames = {1,2,3},
            delay = 1/3,
            properties = {"framesbeat"}
        },
        {
            img = "qdis/e8c_qdis 5x1 (stretch).png",
            size = {64,240},
            frames = {2,3,1},
            delay = 1/3,
            properties = {"framesbeat"}
        },
        {
            img = "qdis/e8c_qdis 5x1 (stretch).png",
            size = {64,240},
            frames = {1,2,3},
            delay = 1/3,
            properties = {"framesbeat"}
        },
        {
            img = "qdis/e8c_qdis 5x1 (stretch).png",
            size = {64,240},
            frames = {1,2,3},
            delay = 1/3,
            properties = {"framesbeat"}
        },
        {
            img = "qdis/e8c_qdis 5x1 (stretch).png",
            size = {64,240},
            frames = {3,1,2},
            delay = 1/3,
            properties = {"framesbeat"}
        }
    },
    coloranim = 0,
    properties = {"stretchxres"}
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}