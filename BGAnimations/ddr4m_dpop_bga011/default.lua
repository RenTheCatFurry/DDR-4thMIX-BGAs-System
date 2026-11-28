local layer1 = {
    textures = {
        {
            img = "dpop/eba_dpop 2x2 (stretch).png",
            properties = {"noframes"}
        }
    },
    alpha = 0.75,
    coloranim = 1,
    fadelength = 1.75,
    fadealpha = 0.5
}

local layer2 = {
    textures = {
        {
            img = "dpop/fix000 12x16.png",
            size = {80,80},
            properties = {"colorama"}
        }
    },
    effect = "particlesbouncein",
    effectlength = 7,
    blendmode = "Add",
    coloranim = 2
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}