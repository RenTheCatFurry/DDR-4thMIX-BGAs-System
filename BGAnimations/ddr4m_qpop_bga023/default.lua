local layer1 = {
    textures = {
        {
            img = "qpop/ed7_qpop 1x4 (stretch).png",
            properties = {"noframes"}
        }
    },
    alpha = 0.65
}

local layer2 = {
    textures = {
        {
            img = "qpop/h87_qpop hsv001 5x4 (stretch).png",
            properties = {"noframes"}
        },
        {
            img = "qpop/g87_qpop hsv001 5x4 (stretch).png",
            properties = {"noframes"}
        },
    },
    scroll = {8,4}
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}