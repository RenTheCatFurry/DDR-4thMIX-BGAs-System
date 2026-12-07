local layer1 = {
    textures = {{}},
    effect = "kaleidoscope1",
    coloranim = 1
}

local blackbg = {
    textures = {{}},
    alpha = 0.5,
    properties = {"blackbg"}
}

local layer2 = {
    textures = {
        {
            img = "dsad/c9a_dsad 4x2 (stretch).png",
            size = {80,120},
            delay = 1/15,
            properties = {"framesseq"}
        }
    },
    blendmode = "Add",
    alpha = 0.75,
    effect = "particlesup",
    effectlength = 3,
    fadelength = 4,
    fadeoffset = 0.125,
    fadealpha = 0.5
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", blackbg),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}