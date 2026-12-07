local layer1 = {
    textures = {
        {
            rgb = {0,1,1}
        }
    },
    effect = "kaleidoscope1",
    alpha = 0.75
}

local layer2 = {
    textures = {
        {
            img = "rapp/f99_rapp 4x3 (stretch).png",
            size = {80,80},
            frames = {0,1,2,3,4,5,6,7},
            delay = 1/10,
            properties = {"framesanim"}
        }
    },
    blendmode = "Add",
    coloranim = 2,
    effect = "explodein",
    effectlength = 4
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}