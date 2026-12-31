local layer1 = {
    textures = {
        {
            img = "qsam/e87_qsam 5x4 (stretch).png",
            properties = {"noframes"}
        },
        {
            img = "qsam/d87_qsam 5x4 (stretch).png",
            properties = {"noframes"}
        }
    },
    scroll = {5,8},
    alpha = 0.8
}

local layer2 = {
    textures = {
        {
            img = "qsam/c88_qsam 5x3 (stretch).png",
            size = {64,64},
            frames = {7,8},
            delay = 0,
            properties = {"framesseq"}
        }
    },
    effect = "particlesdown",
    effectlength = 2.5,
    spinlength = 2
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}