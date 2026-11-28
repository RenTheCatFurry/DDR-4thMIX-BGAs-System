local layer1 = {
    textures = {{}},
    effect = "bgdistort8",
    coloranim = 2,
    fadelength = 4,
    fadeoffset = -0.25,
    fadealpha = 0.6
}

local layer2 = {
    textures = {
        {
            img = "dpop/c99_dpop 4x3 (stretch).png",
            size = {80,80},
            frames = {7,8,9,10,11,0,1,2,3,4,5,6},
            properties = {"framesanim"}
        }
    },
    effect = "scrollxy",
    effectlength = 4
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}