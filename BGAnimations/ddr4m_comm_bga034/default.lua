local layer1 = {textures = {{}}}

local layer2 = {
    textures = {{
        img = "comm/fix000 7x1.png",
        delay = 1,
        properties = {"framesbeat"}
    }},
    blendmode = "Modulate"
}

local layer3 = {
    textures = {{}},
    alpha = 0.5
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer3)
}