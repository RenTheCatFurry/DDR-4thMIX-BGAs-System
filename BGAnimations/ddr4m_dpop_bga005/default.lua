local layer1 = {
    textures = {
        {
            img = "dpop/a87_dpop 5x4 (stretch).png",
            properties = {"noframes"}
        }
    },
    effect = "bgdistort1"
}

local layer2 = {
    textures = {
        {
            img = "dpop/d99_dpop 4x3 (stretch).png",
            size = {80,80},
            frames = {6,10},
            delay = 0,
            properties = {"framesseq"}
        }
    },
    effect = "particlesout",
    effectlength = 12,
    spinlength = 4,
    blendmode = "Add",
    coloranim = 2
}

return Def.ActorFrame{
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),

    Def.Quad{
        OnCommand = function(self)
            self:zoomto(SCREEN_WIDTH, SCREEN_HEIGHT)
            self:Center()
            self:diffuse(1,1,1,1)
            self:blend("InvertDest")
        end
    },

    Def.Quad{
        OnCommand = function(self)
            self:zoomto(SCREEN_WIDTH, SCREEN_HEIGHT)
            self:Center()
            self:diffuse(0,0,0,0.2)
        end
    },

    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2)
}