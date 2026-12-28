local layer1 = {
    textures = {
        {
            img = "qdis/f88_qdis 5x3 (stretch).png",
            size = {64,64},
            frames = {12}
        }
    },
    scroll = {8,4},
    alpha = 0.5
}

local layer2 = {
    textures = {
        {
            img = "qdis/e8c_qdis 5x1 (stretch).png",
            size = {64,240},
            frames = {2,3},
            delay = 0.5,
            properties = {"framesseq", "framesbeat"}
        }
    },
    blendmode = "Add",
    coloranim = 0,
    effect = "explodein",
    effectlength = 8,
    alpha = 0.75,
    properties = {"stretchxres"}
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}