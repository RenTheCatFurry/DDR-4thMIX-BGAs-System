local layer1 = {
    textures = {
        {
            img = "qdis/b87_qdis hsv000 5x4 (stretch).png",
            properties = {"noframes"}
        }
    }
}

local layer2 = {
    textures = {
        {
            img = "qdis/f88_qdis hsv000 5x3 (stretch).png",
            size = {64,64},
            frames = {10,11},
            delay = 0.5,
            properties = {"framesbeat"}
        }
    },
    alpha = 0.5,
    setmesh = {1,1}
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}