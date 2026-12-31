local layer1 = {
    textures = {
        {
            img = "qsam/iba_qsam f01 c04 8x8.png",
            properties = {"colorama"}
        }
    },
    effect = "bgmirror2",
    coloranim = 1
}

local layer2 = {
    textures = {
        {
            img = "qsam/b88_qsam 5x3 (stretch).png",
            size = {64,64},
            frames = {11,12,13,14},
            delay = 1/15
        }
    },
    blendmode = "Add",
    effect = "particlesleft",
    effectlength = 4,
    properties = {"depthopacity"}
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}