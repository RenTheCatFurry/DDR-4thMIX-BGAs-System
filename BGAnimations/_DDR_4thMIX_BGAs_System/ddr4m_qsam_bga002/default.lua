local layer1 = {
    textures = {
        {
            img = "qsam/c88_qsam hsv000 5x3 (stretch).png",
            size = {64,64},
            frames = {5}
        }
    }
}

local layer2 = {
    textures = {
        {
            img = "qsam/b88_qsam 5x3 (stretch).png",
            size = {64,64},
            frames = {10}
        }
    },
    effect = "particlesleft",
    effectlength = 10,
    properties = {"depthopacity"}
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}