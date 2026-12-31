local layer1 = {
    textures = {
        {
            img = "qsam/e87_qsam hsv000 5x4 (stretch).png",
            properties = {"noframes"}
        },
        {
            img = "qsam/d87_qsam hsv000 5x4 (stretch).png",
            properties = {"noframes"}
        }
    },
    scroll = {8,4}
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1)
}