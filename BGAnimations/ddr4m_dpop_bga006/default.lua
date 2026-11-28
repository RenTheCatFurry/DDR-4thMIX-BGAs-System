local layer1 = {
    textures = {
        {
            img = "dpop/a87_dpop 5x4 (stretch).png",
            properties = {"noframes"}
        }
    },
    effect = "bgdistort8"
}

local layer2 = {
    textures = {
        {
            img = "dpop/c99_dpop 4x3 (stretch).png",
            size = {80,80},
            properties = {"framesanim"}
        },
        {
            img = "dpop/c99_dpop 4x3 (stretch).png",
            size = {80,80},
            frames = {6,7,8,9,10,11,0,1,2,3,4,5},
            properties = {"framesanim"}
        }
    },
    effect = "particlesdown",
    effectlength = 12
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