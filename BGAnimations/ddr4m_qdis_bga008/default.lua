local layer1 = {
    textures = {
        {
            img = "qdis/i87_qdis 5x4 (stretch).png",
            properties = {"noframes"}
        }
    },
    effect = "kaleidoscope1"
}

local layer2 = {
    textures = {
        {
            img = "qdis/hba_qdis f03 c09 8x4.png",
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