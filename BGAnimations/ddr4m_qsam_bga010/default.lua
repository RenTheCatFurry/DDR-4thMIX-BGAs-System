local layer1 = {
    textures = {
        {
            img = "qsam/iba_qsam f03 c01 8x8.png",
            properties = {"colorama"}
        }
    },
    effect = "bgmirror2"
}

local layer2 = {
    textures = {
        {
            img = "qsam/c88_qsam 5x3 (stretch).png",
            size = {64,64},
            frames = {7,8},
            delay = 0.5,
            properties = {"framesbeat"}
        }
    }
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}