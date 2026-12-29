local layer1 = {
    textures = {
        {
            img = "qpop/iba_qpop f00 c07 4x2.png",
            properties = {"colorama"}
        }
    },
    effect = "bgmirror2",
    alpha = 7/8
}

local layer2 = {
    textures = {
        {
            img = "qpop/h87_qpop hsv002 5x4 (stretch).png",
            properties = {"noframes"}
        }
    },
    effect = "kaleidoscope1"
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}