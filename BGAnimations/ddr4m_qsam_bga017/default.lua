local layer1 = {
    textures = {
        {
            img = "qsam/iba_qsam f02 c07 4x2.png",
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
            frames = {4}
        }
    },
    effect = "particlesin",
    effectlength = 12,
    spinlength = 4,
    properties = {"depthopacity"}
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}