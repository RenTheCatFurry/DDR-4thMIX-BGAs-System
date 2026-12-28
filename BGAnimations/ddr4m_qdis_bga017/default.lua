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
            img = "qdis/f88_qdis 5x3 (stretch).png",
            size = {64,64},
            frames = {12}
        },
    },
    blendmode = "Add",
    coloranim = 2,
    effect = "spiral1in",
    effectlength = 4
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}