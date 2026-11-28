local layer1 = {
    textures = {{}},
    alpha = 0.5
}

local layer2 = {
    textures = {
        {
            img = "dpop/j99_dpop f05 c01 8x8.png",
            size = {80,80},
            properties = {"colorama"}
        }
    },
    scroll = {2,4},
    blendmode = "Add",
    alpha = 2/3
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}