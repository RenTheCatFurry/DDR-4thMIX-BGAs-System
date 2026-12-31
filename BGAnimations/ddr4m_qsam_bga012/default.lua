local layer1 = {
    textures = {
        {
            img = "qsam/b88_qsam 5x3 (stretch).png",
            size = {64,64},
            frames = {0,1,2,3,4,5,6,7},
            delay = 1/16,
            properties = {"framesseq"}
        },
        {
            img = "qsam/b88_qsam 5x3 (stretch).png",
            size = {64,64},
            frames = {8}
        }
    },
    scroll = {8,4}
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1)
}