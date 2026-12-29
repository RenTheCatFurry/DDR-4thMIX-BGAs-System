local layer1 = {
    textures = {
        {
            img = "qpop/d8c_qpop hsv000 5x1 (stretch).png",
            properties = {"noframes"}
        },
        {
            img = "qpop/c8c_qpop hsv000 5x1 (stretch).png",
            properties = {"noframes"}
        }
    },
    scroll = {8,4},
    alpha = 0.65,
    properties = {"effectpingpong"}
}

local layer2 = {
    textures = {
        {
            img = "qpop/a88_qpop 5x3 (stretch).png",
            size = {64,64},
            frames = {0}
        }
    },
    blendmode = "Add",
    effect = "particlesdown",
    effectlength = 3,
    alpha = 7/8
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}