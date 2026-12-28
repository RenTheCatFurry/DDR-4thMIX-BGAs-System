local layer1 = {
    textures = {
        {
            img = "qdis/cd6_qdis 1x5 (stretch).png",
            properties = {"noframes"}
        }
    },
    scroll = {8,4},
    alpha = 0.7
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1)
}