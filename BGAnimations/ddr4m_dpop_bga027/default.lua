local layer1 = {
    textures = {{}},
    effect = "tilespin",
    effectlength = 2,
    coloranim = 5
}

local layer2 = {
    textures = {
        {
            img = "dpop/d99_dpop 4x3 (stretch).png",
            size = {80,80},
            frames = {6}
        }
    },
    effect = "explodeinspin",
    effectlength = 8,
    coloranim = 2,
    blendmode = "Add"
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}