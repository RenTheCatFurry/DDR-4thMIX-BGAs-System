local layer1 = {
    textures = {
        {
            img = "qdis/d8c_qdis 5x1 (stretch).png",
            properties = {"noframes"}
        }
    },
    scroll = {6,4},
    alpha = 0.7
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1)
}