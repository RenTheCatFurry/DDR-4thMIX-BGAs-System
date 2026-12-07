local layer1 = {
    textures = {
        {
            img = "mero/f55_mero 8x6 (stretch).png",
            properties = {"noframes"}
        }
    },
    effect = "kaleidoscope1"
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1)
}