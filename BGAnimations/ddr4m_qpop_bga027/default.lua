local layer1 = {
    textures = {
        {
            img = "qpop/a88_qpop 5x3 (stretch).png",
            size = {64,64},
            frames = {12}
        }
    },
    scroll = {2,4},
    alpha = 7/8
}

local layer2 = {
    textures = {
        {
            img = "qpop/a88_qpop 5x3 (stretch).png",
            size = {64,64},
            rgb = {1,0.5,0.5},
            frames = {11}
        }
    },
    blendmode = "Add",
    effect = "particlesdown",
    effectlength = 2.5,
    spinlength = 1.5,
    properties = {"depthopacity"}
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}