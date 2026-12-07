local layer1 = {
    textures = {
        {
            img = "toys/ed7_toys 1x4 (stretch).png",
            rgb = {0,0,0.75},
            properties = {"noframes"}
        }
    },
    effect = "kaleidoscope1"
}

local layer2 = {
    textures = {
        {
            img = "toys/h88_toys 5x3 (stretch).png",
            frames = {0},
            size = {64,64}
        }
    },
    blendmode = "Add",
    coloranim = 12,
    effect = "spiral1in",
    effectlength = 4
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}
