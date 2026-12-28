local layer1 = {
    textures = {
        {
            img = "qdis/i87_qdis 5x4 (stretch).png",
            properties = {"noframes"}
        }
    },
    effect = "bgmirror2"
}

local layer2 = {
    textures = {
        {
            img = "qdis/hba_qdis f00 c04 8x8.png",
            properties = {"colorama"}
        }
    },
    effect = "bgmirror2",
    blendmode = "InvertDest"
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}