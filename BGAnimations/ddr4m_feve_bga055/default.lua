local layer1 = {
    textures = {
        {
            img = "feve/b99_feve 4x3 (stretch).png",
            properties = {"noframes"}
        }
    },
    effect = "kaleidoscope1",
    coloranim = 1,
    alpha = 2/3
}

local layer2 = {
    textures = {
        {img = "feve/aba_feve f00 c06 8x16.png"},
        {img = "feve/aba_feve f00 c06 8x16.png"},
        {img = "feve/aba_feve f00 c06 8x16.png"},
        {img = "feve/aba_feve f00 c06 8x16.png"}
    },
    effect = "tilespin",
    effectlength = 4,
    blendmode = "Add",
    alpha = 7/8,
    properties = {"coloramafix"}
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}