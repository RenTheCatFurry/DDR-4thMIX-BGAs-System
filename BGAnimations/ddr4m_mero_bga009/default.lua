local layer1 = {
    textures = {
        {
            img = "mero/cba_mero 2x2 (stretch).png",
            rgb = {0,1,0},
            properties = {"noframes"}
        }
    },
    effect = "kaleidoscope1"
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1)
}