local layer1 = {
    textures = {
        {
            img = "qsam/iba_qsam f00 c02 8x10.png",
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
            properties = {"framesseq", "framesbeat"}
        }
    },
    setmesh = {1,1}
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}