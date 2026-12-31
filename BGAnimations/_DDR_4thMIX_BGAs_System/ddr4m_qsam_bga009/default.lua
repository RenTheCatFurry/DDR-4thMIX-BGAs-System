local layer1 = {
    textures = {
        {
            img = "qsam/f8c_qsam 5x1 (stretch).png",
            properties = {"noframes"}
        }
    },
    effect = "bgdistort1",
    alpha = 7/8
}

local layer2 = {
    textures = {
        {
            img = "qsam/c88_qsam 5x3 (stretch).png",
            size = {64,64},
            frames = {4}
        }
    },
    effect = "scrollxy",
    effectlength = 2
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}