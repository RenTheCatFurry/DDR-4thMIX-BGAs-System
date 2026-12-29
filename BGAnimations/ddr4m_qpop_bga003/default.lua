local layer1 = {
    textures = {
        {
            img = "qpop/fd6_qpop hsv000 1x5 (stretch).png",
            size = {320,48},
            frames = {0,0,1,1,2,2,3,3,4,4},
            delay = 1/30,
            properties = {"framesseq"}
        }
    },
    scroll = {6,4},
    effectstep = 0.5
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1)
}