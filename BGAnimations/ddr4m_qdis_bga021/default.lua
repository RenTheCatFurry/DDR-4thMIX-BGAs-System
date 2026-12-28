local layer1 = {
    textures = {
        {
            img = "qdis/f88_qdis 5x3 (stretch).png",
            size = {64,64},
            frames = {10,11},
            delay = 0.5,
            properties = {"framesbeat"}
        }
    },
    scroll = {2,4},
    coloranim = 0
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1)
}