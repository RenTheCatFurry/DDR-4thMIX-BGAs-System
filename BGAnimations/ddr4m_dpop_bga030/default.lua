local layer1 = {
    textures = {{}},
    fadelength = 5,
    fadeoffset = 0.5
}

local layer2 = {
    textures = {
        {
            img = "dpop/gba_dpop 2x2 (stretch).png",
            properties = {"noframes"}
        }
    },
    bgcrop = {5,4},
    effect = "explodein",
    effectlength = 6,
    effectoffset = 0.1
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}