local layer1 = {
    textures = {
        {
            img = "dpop/a87_dpop 5x4 (stretch).png",
            properties = {"noframes"}
        }
    },
    scroll = {4,4}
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
    }
}