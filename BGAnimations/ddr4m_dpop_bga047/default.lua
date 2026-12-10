local layer1 = {
    textures = {{}},
    alpha = 2/3
}

local layer2 = {
    textures = {
        {
            img = "dpop/j99_dpop 4x3 (stretch).png",
            size = {80,80},
            frames = {5,4},
            delay = 1/3,
            properties = {"framesbeat"}
        },
        {
            img = "dpop/j99_dpop 4x3 (stretch).png",
            size = {80,80},
            frames = {6,5,5,4,7},
            delay = 1/3,
            properties = {"framesbeat", "framesanim"}
        },
        {
            img = "dpop/j99_dpop 4x3 (stretch).png",
            size = {80,80},
            frames = {5,4},
            delay = 1/3,
            properties = {"framesbeat"}
        },
        {
            img = "dpop/j99_dpop 4x3 (stretch).png",
            size = {80,80},
            frames = {6,5,4,7},
            delay = 1/3,
            properties = {"framesbeat", "framesanim"}
        }
    },
    scroll = {2,4},
    coloranim = 2
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}
