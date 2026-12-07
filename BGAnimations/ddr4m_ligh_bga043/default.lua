local layer1 = {
    textures = {
        {img = "ligh/jba_ligh f00 c01 8x8.png"},
        {img = "ligh/jba_ligh f01 c01 8x8.png"},
        {img = "ligh/jba_ligh f02 c01 8x8.png"},
        {img = "ligh/jba_ligh f03 c01 8x8.png"}
    },
    effect = "kaleidoscope1",
    properties = {"coloramafix"}
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1)
}