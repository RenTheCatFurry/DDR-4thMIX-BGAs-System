local layer1 = {
    textures = {{}},
    fadelength = 8,
    fadeoffset = 0.5
}

local layer2 = {
    textures = {
        {
            img = "dpop/b99_dpop hsv001 4x3 (stretch).png",
            size = {80,80},
            frames = {10,11},
            delay = 0.5,
            properties = {"framesbeat"}
        },
        {
            img = "dpop/b99_dpop 4x3 (stretch).png",
            size = {80,80},
            frames = {11,10},
            delay = 0.5,
            properties = {"framesbeat"}
        }
    },
    effect = "snailin",
    effectlength = 4,
    effectoffset = 0.5
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}