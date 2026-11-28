local layer1 = {
    textures = {{}},
    alpha = 0.75,
    coloranim = 1
}

local layer2 = {
    textures = {
        {
            img = "dpop/fix001 24x16.png",
            size = {80,80},
            properties = {"colorama"}
        }
    },
    effect = "explodeinspin",
    effectlength = 4,
    coloranim = 2,
    blendmode = "Add",
    properties = {"effectpingpong"}
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}