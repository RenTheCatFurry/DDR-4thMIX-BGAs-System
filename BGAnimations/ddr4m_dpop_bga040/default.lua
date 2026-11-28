local layer1 = {
    textures = {{}},
    alpha = 7/8
}

local layer2 = {
    textures = {
        {
            img = "dpop/h99_dpop 4x3 (stretch).png",
            size = {80,80},
            frames = {5,4,3,2,1,0,11,10,9,8,7,6},
            delay = 1/15,
            properties = {"framesseq"}
        }
    },
    effect = "explodeinspin",
    effectlength = 8,
    blendmode = "Add",
    coloranim = 2
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}