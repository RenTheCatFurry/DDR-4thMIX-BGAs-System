local layer1 = {
    textures = {
        {
            img = "dpop/b99_dpop 4x3 (stretch).png",
            size = {80,80},
            frames = {11,10},
            delay = 0.5,
            properties = {"framesbeat", "framesseq"}
        }
    },
    scroll = {1,4},
    coloranim = 2
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1)
}