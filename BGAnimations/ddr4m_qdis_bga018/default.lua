local layer1 = {
    textures = {
        {
            img = "qdis/fix000 1x2.png",
            delay = 1,
            properties = {"framesbeat"}
        }
    },
    alpha = 0.75
}

local layer2 = {
    textures = {
        {
            img = "qdis/e8c_qdis 5x1 (stretch).png",
            size = {64,240},
            delay = 0,
            properties = {"framesseq"}
        }
    },
    effect = "snailout",
    effectlength = 2,
    coloranim = 0,
    properties = {"stretchxres"}
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}