local layer1 = {
    textures = {
        {
            img = "qsam/g96_qsam 4x5 (stretch).png",
            properties = {"noframes"}
        }
    },
    alpha = 7/8
}

local layer2 = {
    textures = {
        {
            img = "qsam/b88_qsam 5x3 (stretch).png",
            size = {64,64},
            frames = {10}
        }
    },
    effect = "particlesbouncein",
    effectlength = 4,
    properties = {"depthopacity"}
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}