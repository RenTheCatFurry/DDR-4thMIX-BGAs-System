local layer1 = {
    textures = {
        {
            img = "mero/d9c_mero 4x1 (stretch).png",
            properties = {"noframes"}
        }
    },
    effect = "kaleidoscope1",
    effectlength = 2,
    alpha = 0.5
}

local layer2 = {
    textures = {
        {
            img = "mero/b97_mero 4x4 (stretch).png",
            size = {80,60},
            frames = {6,5,4},
            delay = 0,
            properties = {"framesseq"}
        }
    },
    effect = "spiral2in",
    effectlength = 2
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}