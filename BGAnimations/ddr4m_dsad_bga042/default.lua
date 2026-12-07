local layer1 = {
    textures = {{}},
    effect = "kaleidoscope1",
    alpha = 0.75
}

local layer2 = {
    textures = {
        {
            img = "dsad/h88_dsad hsv000 5x3 (stretch).png",
            size = {64,64},
            delay = 0,
            properties = {"framesseq"}
        }
    },
    coloranim = 4,
    properties = {"margin"}
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}