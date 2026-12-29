local layer1 = {
    textures = {
        {
            img = "qpop/a88_qpop hsv000 5x3 (stretch).png",
            size = {64,64},
            frames = {13}
        }
    }
}

local layer2 = {
    textures = {
        {
            img = "qpop/a88_qpop 5x3 (stretch).png",
            size = {64,64},
            frames = {9}
        }
    },
    effect = "snailinreverse",
    effectlength = 2
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}