local layer1 = {
    textures = {{}},
    effect = "bgdistort8",
    alpha = 7/8,
    properties = {"invert"}
}

local layer2 = {
    textures = {
        {
            img = "dpop/fix000 12x16.png",
            size = {80,80},
            properties = {"colorama"}
        }
    },
    blendmode = "Add",
    coloranim = 3,
    alpha = 7/8
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}