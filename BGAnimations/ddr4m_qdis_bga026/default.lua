local layer1 = {
    textures = {
        {
            img = "qdis/i87_qdis 5x4 (stretch).png",
            properties = {"noframes"}
        }
    }
}

local layer2 = {
    textures = {
        {
            img = "qdis/e8c_qdis 5x1 (stretch).png",
            size = {64,240},
            frames = {1,3},
            delay = 1.5,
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