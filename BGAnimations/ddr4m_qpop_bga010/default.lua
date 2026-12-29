local layer1 = {
    textures = {
        {
            img = "qpop/b88_qpop hsv001 5x3 (stretch).png",
            size = {64,64},
            delay = 1/12.5,
            properties = {"framesanim"}
        }
    }
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1)
}