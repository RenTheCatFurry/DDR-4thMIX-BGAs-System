local layer1 = {
    textures = {
        {
            img = "qsam/b88_qsam 5x3 (stretch).png",
            size = {64,64},
            frames = {9}
        }
    }
}

local layer2 = {
    textures = {
        {
            img = "qsam/c88_qsam 5x3 (stretch).png",
            size = {64,64},
            frames = {0,1},
            delay = 0,
            properties = {"framesseq"}
        }
    },
    effect = "snailin",
    effectlength = 2
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}