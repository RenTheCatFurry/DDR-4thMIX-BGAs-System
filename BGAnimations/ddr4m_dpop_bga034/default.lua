local layer1 = {
    textures = {
        {
            img = "dpop/h99_dpop 4x3 (stretch).png",
            size = {80,80},
            frames = {5,4,3,2,1,0,11,10,9,8,7,6},
            delay = 1/15
        },
        {
            img = "dpop/b99_dpop 4x3 (stretch).png",
            size = {80,80},
            frames = {9,8},
            delay = 0.5,
            properties = {"framesbeat"}
        }
    },
    scroll = {2,4},
    coloranim = 2
}

local layer2 = {
    textures = {
        {
            img = "dpop/d99_dpop 4x3 (stretch).png",
            size = {80,80},
            frames = {9}
        }
    },
    blendmode = "Add",
    coloranim = 2,
    effect = "particlesright",
    effectlength = 3
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}