local layer1 = {
    textures = {
        {
            img = "qsam/c88_qsam 5x3 (stretch).png",
            size = {64,64},
            frames = {6}
        }
    },
    alpha = 7/8
}

local layer2 = {
    textures = {
        {
            img = "qsam/c88_qsam hsv001 5x3 (stretch).png",
            size = {64,64},
            frames = {3,2},
            delay = 0.5,
            properties = {"framesseq", "framesbeat"}
        }
    },
    effect = "dvdbounce",
    effectlength = 8
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}