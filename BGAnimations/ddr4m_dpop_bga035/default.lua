local layer1 = {
    textures = {{}},
    effect = "bgdistort8",
    alpha = 0.75
}

local layer2 = {
    textures = {
        {
            img = "dpop/j99_dpop 4x3 (stretch).png",
            size = {80,80},
            frames = {2,0,1},
            delay = 1/3,
            properties = {"framesseq", "framesbeat"}
        }
    },
    scroll = {2,4},
    blendmode = "Add",
    coloranim = 1,
    alpha = 0.75
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}