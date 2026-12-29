local layer1 = {
    textures = {
        {
            img = "qpop/a88_qpop 5x3 (stretch).png",
            size = {64,64},
            frames = {2}
        }
    },
    scroll = {4,4},
    alpha = 0.65
}

local layer2 = {
    textures = {
        {
            img = "qpop/h87_qpop 5x4 (stretch).png",
            properties = {"noframes"}
        },
        {
            img = "qpop/g87_qpop 5x4 (stretch).png",
            properties = {"noframes"}
        },
    },
    scroll = {8,4}
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}