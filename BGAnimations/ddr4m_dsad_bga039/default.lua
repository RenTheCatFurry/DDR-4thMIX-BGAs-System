local layer1 = {
    textures = {
        {
            rgb = {0,0,1}
        }
    },
    effect = "kaleidoscope1"
}

local blackbg = {
    textures = {{}},
    alpha = 0.25,
    properties = {"blackbg"}
}

local layer2 = {
    textures = {
        {
            img = "dsad/g88_dsad hsv002 5x3 (stretch).png",
            size = {64,64},
            frames = {9}
        }
    },
    blendmode = "Add",
    alpha = 0.75,
    coloranim = 4,
    effect = "particlesup",
    effectlength = 3,
    spinlength = 2
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", blackbg),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}
