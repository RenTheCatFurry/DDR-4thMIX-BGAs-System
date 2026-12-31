local layer1 = {
    textures = {
        {
            img = "qsam/d87_qsam 5x4 (stretch).png",
            properties = {"noframes"}
        },
        {
            img = "qsam/e87_qsam 5x4 (stretch).png",
            properties = {"noframes"}
        }
    },
    scroll = {4,4}
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1)
}