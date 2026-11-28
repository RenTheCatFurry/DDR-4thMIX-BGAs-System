local layer1 = {
    textures = {
        {
            img = "dpop/gba_dpop 2x2 (stretch).png",
            properties = {"noframes"}
        }
    },
    effect = "bgdistort8",
    fadelength = 4,
    fadeoffset = -0.25,
    fadealpha = 0.5
}

local layer2 = {
    textures = {
        {
            img = "dpop/h99_dpop 4x3 (stretch).png",
            size = {80,80},
            delay = 1/12.5,
            properties = {"framesseq", "framesreverse"}
        }
    },
    effect = "dvdbounce",
    effectlength = 5
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}