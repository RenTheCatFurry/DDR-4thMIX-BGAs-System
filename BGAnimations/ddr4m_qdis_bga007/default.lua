local layer1 = {
    textures = {
        {
            img = "qdis/i87_qdis 5x4 (stretch).png",
            properties = {"noframes"}
        }
    },
    effect = "kaleidoscope1",
    alpha = 0.5
}

local layer2 = {
    textures = {
        {
            img = "qdis/hba_qdis f00 c04 8x8.png",
            properties = {"colorama"}
        }
    },
    effect = "bgmirror2",
    blendmode = "Add",
    coloranim = 1
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}