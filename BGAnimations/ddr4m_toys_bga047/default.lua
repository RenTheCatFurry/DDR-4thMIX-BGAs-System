local layer1 = {
    textures = {
        {
            img = "toys/ed7_toys 1x4 (stretch).png",
            properties = {"noframes"}
        }
    },
    effect = "kaleidoscope1",
    coloranim = 1,
    alpha = 7/8
}

local layer2 = {
    textures = {
        {
            img = "toys/h88_toys bluebg f08 c01 8x8.png",
            size = {64,64},
            properties = {"colorama"}
        }
    },
    effect = "tilespin",
    effectlength = 3,
    blendmode = "Add",
    alpha = 2/3
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}