local layer1 = {
    textures = {
        {
            rgb = {1,0,1}
        }
    },
    effect = "kaleidoscope1",
    alpha = 2/3
}

local layer2 = {
    textures = {
        {
            img = "feve/g99_feve 4x3 (stretch).png",
            properties = {"noframes"}
        }
    },
    fadelength = 1,
    fadeoffset = -0.25,
    fadealpha = 0.575,
    properties = {
        "fadergb"
    }
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}