local layer1 = {
    textures = {{}},
    effect = "kaleidoscope1",
    effectlength = 2,
    coloranim = 3,
    alpha = 2/3
}

local layer2 = {
    textures = {
        {
            img = "ligh/f99_ligh 4x3 (stretch).png",
            size = {80,80},
            frames = {0,1},
            delay = 0,
            properties = {"framesseq"}
        }
    },
    effect = "particlesout",
    effectlength = 52,
    spinlength = 8
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}