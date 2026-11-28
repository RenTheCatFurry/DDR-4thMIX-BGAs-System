local layer1 = {
    textures = {
        {
            img = "dpop/a87_dpop 5x4 (stretch).png",
            properties = {"noframes"}
        }
    },
    scroll = {8,4},
    alpha = 0.8
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1)
}