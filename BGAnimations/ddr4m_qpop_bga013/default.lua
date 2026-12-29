local layer1 = {
    textures = {
        {
            img = "qpop/a88_qpop 5x3 (stretch).png",
            size = {64,64},
            frames = {4,3},
            delay = 1,
            properties = {"framesbeat"}
        }
    }
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1)
}