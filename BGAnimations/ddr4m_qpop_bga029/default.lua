local layer1 = {
    textures = {
        {
            img = "qpop/ed7_qpop invert 1x4 (stretch).png",
            properties = {"noframes"}
        }
    }
}

local layer2 = {
    textures = {
        {
            img = "qpop/a88_qpop 5x3 (stretch).png",
            size = {64,64},
            frames = {8}
        }
    },
    effect = "particlesbouncein",
    effectlength = 5.5
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}