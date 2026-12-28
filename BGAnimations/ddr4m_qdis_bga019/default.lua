local layer1 = {
    textures = {
        {
            img = "qdis/hba_qdis f01 c02 8x10.png",
            properties = {"colorama"}
        }
    },
    effect = "bgmirror2",
    alpha = 2/3
}

local layer2 = {
    textures = {
        {
            img = "qdis/e8c_qdis 5x1 (stretch).png",
            properties = {"noframes"}
        }
    },
    scroll = {4,4},
    coloranim = 3
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}