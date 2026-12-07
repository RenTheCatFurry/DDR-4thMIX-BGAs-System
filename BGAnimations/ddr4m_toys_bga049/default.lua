local layer1 = {
    textures = {
        {
            img = "toys/aba_toys f02 c01 8x8.png",
            properties = {"colorama"}
        }
    },
    effect = "bgmirror2",
    alpha = 0.5
}

local layer2 = {
    textures = {
        {img = "toys/aba_toys f00 c04 8x8.png"},
        {img = "toys/aba_toys f01 c04 8x8.png"},
        {img = "toys/aba_toys f02 c04 8x8.png"},
        {img = "toys/aba_toys f03 c04 8x8.png"}
    },
    effect = "kaleidoscope1",
    blendmode = "Add",
    properties = {"coloramafix"}
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}