local layer1 = {
    textures = {
        {
            img = "naok/jba_naok f03 c07 4x2.png",
            properties = {"colorama"}
        }
    },
    effect = "bgmirror2",
    alpha = 0.86
}

local layer2 = {
    textures = {
        {
            img = "naok/i99_naok f10 c01 8x8.png",
            size = {80,80},
            properties = {"colorama"}
        }
    },
    effect = "vortexin",
    blendmode = "Add",
    alpha = 0.86
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}