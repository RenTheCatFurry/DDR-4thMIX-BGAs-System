local layer1 = {
    textures = {
        {
            img = "dpop/b99_dpop hsv001 4x3 (stretch).png",
            size = {80,80},
            delay = 0.5,
            frames = {11,10},
            properties = {"framesbeat"}
        },
        {
            img = "dpop/b99_dpop 4x3 (stretch).png",
            size = {80,80},
            delay = 0.5,
            frames = {10,11},
            properties = {"framesbeat"}
        },
        {
            img = "dpop/b99_dpop hsv001 4x3 (stretch).png",
            size = {80,80},
            delay = 0.5,
            frames = {11,10},
            properties = {"framesbeat"}
        },
        {
            img = "dpop/b99_dpop 4x3 (stretch).png",
            size = {80,80},
            delay = 0.5,
            frames = {10,11},
            properties = {"framesbeat"}
        },
        {
            img = "dpop/b99_dpop 4x3 (stretch).png",
            size = {80,80},
            delay = 0.5,
            frames = {10,11},
            properties = {"framesbeat"}
        },
        {
            img = "dpop/b99_dpop hsv001 4x3 (stretch).png",
            size = {80,80},
            delay = 0.5,
            frames = {11,10},
            properties = {"framesbeat"}
        },
        {
            img = "dpop/b99_dpop 4x3 (stretch).png",
            size = {80,80},
            delay = 0.5,
            frames = {10,11},
            properties = {"framesbeat"}
        },
        {
            img = "dpop/b99_dpop hsv001 4x3 (stretch).png",
            size = {80,80},
            delay = 0.5,
            frames = {11,10},
            properties = {"framesbeat"}
        }
    }
}

local layer2 = {
    textures = {
        {
            img = "dpop/j99_dpop f11 c01 8x8.png",
            size = {80,80},
            properties = {"colorama"}
        }
    },
    coloranim = 2,
    blendmode = "Add",
    alpha = 0.75
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}