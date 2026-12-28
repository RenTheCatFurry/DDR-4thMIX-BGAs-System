local layer1 = {
    textures = {
        {
            img = "qdis/g86_qdis 5x5 (stretch).png",
            properties = {"noframes"}
        }
    },
    effect = "kaleidoscope1"
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1)
}