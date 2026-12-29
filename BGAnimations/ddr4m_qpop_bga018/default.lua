local layer1 = {
    textures = {
        {
            img = "qpop/fd6_qpop 1x5 (stretch).png",
            properties = {"noframes"}
        }
    },
    alpha = 0.65
}

local layer2 = {
    textures = {
        {
            img = "qpop/h87_qpop hsv000 5x4 (stretch).png",
            properties = {"noframes"}
        },
        {
            img = "qpop/g87_qpop hsv000 5x4 (stretch).png",
            properties = {"noframes"}
        },
    },
    scroll = {6,4}
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}