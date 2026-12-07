local layer1 = {
    textures = {{}},
    effect = "kaleidoscope1",
    alpha = 0.75
}

local layer2 = {
    textures = {
        {
            img = "dsad/h88_dsad hsv000 5x3 (stretch).png",
            size = {64,64},
            frames = {5,6,7,8,9,10,11,12,13,14,0,1,2,3,4},
            delay = 1/30,
            properties = {"framesseq"}
        }
    },
    coloranim = 4,
    effect = "dvdbounce",
    effectlength = 1.5,
    effectstep = 0.075
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}