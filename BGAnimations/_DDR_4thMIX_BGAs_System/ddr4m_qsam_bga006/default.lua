local layer1 = {
    textures = {
        {
            img = "qsam/iba_qsam f02 c00 4x4.png",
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
            frames = {2,3},
            delay = 0.5,
            properties = {"framesseq", "framesbeat"}
        }
    },
    effect = "spiral2in",
    effectlength = 2
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}