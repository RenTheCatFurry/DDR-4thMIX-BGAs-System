local layer1 = {
    textures = {
        {
            img = "dpop/fba_dpop invert 2x2 (stretch).png",
            size = {160,120},
            frames = {3}
        }
    },
    scroll = {2,8},
    coloranim = 1,
    alpha = 0.5
}

local layer2 = {
    textures = {
        {
            img = "dpop/c99_dpop 4x3 (stretch).png",
            size = {80,80},
            delay = 1/15
        },
        {
            img = "dpop/c99_dpop 4x3 (stretch).png",
            size = {80,80},
            frames = {5,6,7,8,9,10,11,0,1,2,3,4},
            delay = 1/15
        }
    },
    scroll = {6,8},
    coloranim = 4
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}