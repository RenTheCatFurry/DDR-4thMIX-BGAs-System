local layer1 = {
    textures = {
        {
            img = "qpop/a88_qpop 5x3 (stretch).png",
            size = {64,64},
            frames = {2}
        }
    },
    scroll = {2,4},
    alpha = 7/8
}

local layer2 = {
    textures = {
        {
            img = "qpop/g87_qpop 5x4 (stretch).png",
            size = {64,60},
            frames = {16}
        },
    },
    scroll = {5,2}
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}