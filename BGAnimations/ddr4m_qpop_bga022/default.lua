local layer1 = {
    textures = {
        {
            img = "qpop/c8c_qpop 5x1 (stretch).png",
            properties = {"noframes"}
        }
    },
    effect = "kaleidoscope1"
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1)
}