local layer1 = {
    textures = {
        {
            img = "qdis/f88_qdis 5x3 (stretch).png",
            size = {64,64},
            frames = {0,1,2,3,4,5,6,7},
            properties = {"framesanim"}
        }
    },
    properties = {"mirror"}
}

local layer2 = {
    textures = {
        {
            img = "qdis/f88_qdis 5x3 (stretch).png",
            size = {64,64},
            frames = {9,8},
            delay = 0,
            properties = {"framesseq"}
        }
    },
    effect = "explodeinspin",
    effectlength = 12,
    spinlength = 1.5
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}