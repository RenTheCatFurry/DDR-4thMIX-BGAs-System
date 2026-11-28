local layer1 = {
    textures = {
        {
            img = "dpop/fix002 3x3.png",
            frames = {0,1,2,3},
            delay = 1,
            properties = {"framesbeat"}
        }
    }
}

local layer2 = {
    textures = {
        {
            img = "dpop/fix002 3x3.png",
            frames = {1,2,3,0},
            delay = 1,
            properties = {"framesbeat"}
        }
    },
    effect = "bgdooropen"
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}