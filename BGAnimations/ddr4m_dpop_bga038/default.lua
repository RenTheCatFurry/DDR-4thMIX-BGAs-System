local layer1 = {
    textures = {{}},
    scroll = {2,4},
    fadelength = 4,
    fadeoffset = 0.75,
    fadealpha = 0.6
}

local layer2 = {
    textures = {
        {
            img = "dpop/d99_dpop 4x3 (stretch).png",
            size = {80,80},
            rgb = {1,0,0},
            frames = {5,4,3,2,1,0},
            delay = 1/15,
            properties = {"framesseq"}
        },
        {
            img = "dpop/d99_dpop 4x3 (stretch).png",
            size = {80,80},
            rgb = {1,0.5,0.5},
            frames = {5,4,3,2,1,0},
            delay = 1/15,
            properties = {"framesseq"}
        }
    },
    effect = "particlesdown",
    effectlength = 16,
    spinlength = 8
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}