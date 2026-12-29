local layer1 = {
    textures = {
        {
            img = "qpop/d8c_qpop 5x1 (stretch).png",
            properties = {"noframes"}
        },
        {
            img = "qpop/c8c_qpop 5x1 (stretch).png",
            properties = {"noframes"}
        }
    },
    scroll = {8,8},
    properties = {"effectpingpong"}
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1)
}