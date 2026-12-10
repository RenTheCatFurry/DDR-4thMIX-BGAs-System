local layer1 = {
    textures = {{img = "ligh/cdc_ligh hsv000 (stretch).png"}}
}

local layer2 = {
    textures = {{img = "ligh/cdc_ligh (stretch).png"}},
    fadelength = 4
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}