local layer1 = {
    textures = {
        {
            img = "qpop/fd6_qpop 1x5 (stretch).png",
            properties = {"noframes"}
        }
    },
    effect = "kaleidoscope2",
    alpha = 7/8
}

local layer2 = {
    textures = {
        {
            img = "qpop/a88_qpop 5x3 (stretch).png",
            size = {64,64},
            frames = {7,8},
            delay = 0,
            properties = {"framesseq"}
        }
    },
    effect = "explodeinspin",
    effectlength = 8
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}