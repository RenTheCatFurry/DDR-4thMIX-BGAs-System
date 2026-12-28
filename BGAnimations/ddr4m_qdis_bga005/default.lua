local layer1 = {
    textures = {
        {
            img = "qdis/i87_qdis 5x4 (stretch).png",
            properties = {"noframes"}
        }
    },
    effect = "bgdistort1"
}

local layer2 = {
    textures = {
        {
            img = "qdis/f88_qdis 5x3 (stretch).png",
            size = {64,64},
            frames = {9,8},
            delay = 2,
            properties = {"framesseq", "framesbeat"}
        }
    },
    effect = "wagy",
    effectoffset = 0.5,
    effectlength = 2
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}