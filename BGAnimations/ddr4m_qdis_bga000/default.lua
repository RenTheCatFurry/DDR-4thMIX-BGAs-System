local layer1 = {
    textures = {
        {
            img = "qdis/cd6_qdis 1x5 (stretch).png",
            properties = {"noframes"}
        }
    },
    scroll = {8,4},
    alpha = 0.7
}

local layer2 = {
    textures = {
        {
            img = "qdis/f88_qdis 5x3 (stretch).png",
            size = {64,64},
            frames = {0,1,2,3,4,5,6,7}
        }
    },
    blendmode = "Add",
    coloranim = 0,
    effect = "scrollxy",
    effectlength = 4
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}