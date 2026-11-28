local layer1 = {
    textures = {{}}
}

local layer2 = {
    textures = {
        {
            img = "dpop/fix002 3x3.png",
            frames = {7,7,7,7,8,8,8,8,6,4,8,7,8,8,8,8},
            delay = 0.5,
            properties = {"framesbeat"}
        }
    }
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}