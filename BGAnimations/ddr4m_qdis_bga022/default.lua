local layer1 = {
    textures = {
        {
            img = "qdis/i87_qdis 5x4 (stretch).png",
            properties = {"noframes"}
        }
    },
    effect = "bgwarpreverse",
    effectstep = 0.5,
    fadelength = 1,
    properties = {"fadelinear", "fadeout"}
}

local layer2 = {
    textures = {
        {
            img = "qdis/f88_qdis 5x3 (stretch).png",
            size = {64,64},
            frames = {0,1,2,3,4,5,6,7},
            delay = 1/15
        }
    },
    properties = {"mirror"}
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}