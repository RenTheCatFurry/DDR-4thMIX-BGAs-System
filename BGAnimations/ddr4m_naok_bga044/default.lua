local layer1 = {
    textures = {
        {
            img = "naok/jba_naok f03 c04 8x8.png",
            properties = {"colorama"}
        }
    },
    effect = "bgmirror2",
    alpha = 0.85
}

local layer2 = {
    textures = {
        {
            img = "naok/f88_naok 5x3 (stretch).png",
            size = {64,64},
            frames = {5,6,7,8,9,10,11,12,13,14},
            delay = 1/15,
            properties = {"framesanim"}
        }
    },
    effect = "vortexin",
    blendmode = "Add",
    coloranim = 3
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}