local layer1 = {
    textures = {
        {
            img = "toys/aba_toys f00 c03 8x4.png",
            properties = {"colorama"}
        }
    },
    effect = "bgmirror2"
}

local layer2 = {
    textures = {
        {img = "toys/aba_toys f00 c01 8x8.png"},
        {img = "toys/aba_toys f01 c01 8x8.png"},
        {img = "toys/aba_toys f02 c01 8x8.png"},
        {img = "toys/aba_toys f03 c01 8x8.png"}
    },
    effect = "kaleidoscope1",
    blendmode = "InvertDest",
    properties = {"coloramafix"}
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}