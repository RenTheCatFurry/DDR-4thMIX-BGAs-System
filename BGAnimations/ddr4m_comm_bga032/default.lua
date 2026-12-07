local layer1 = {
    textures = {
        {
            rgb = {0,1,1}
        }
    },
    effect = "kaleidoscope1",
    alpha = 0.75
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1)
}