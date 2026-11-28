local layer1 = {
    textures = {
        {
        }
    },
    alpha = 7/8,
    effect = "bgdistort8"
}

local layer2 = {
    textures = {
        {
        }
    },
    alpha = 7/8,
    effect = "bgdistort8",
    properties = {"invert"}
}

local layer3 = {
    textures = {
        {
            img = "dpop/fix000 12x16.png",
            size = {80,80},
            properties = {"colorama"}
        }
    },
    blendmode = "Add",
    coloranim = 3,
    alpha = 7/8
}

return Def.ActorFrame{
    OnCommand = function(self)
        local start_beat = GAMESTATE:GetSongPosition():GetSongBeat()

        self:SetUpdateFunction(function(self)
            local beat = GAMESTATE:GetSongPosition():GetSongBeat()
            beat = beat - start_beat
            MESSAGEMAN:Broadcast("Beat", {beat = beat})
        end)
    end,

    Def.ActorFrame{
        LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
        BeatMessageCommand = function(self, params)
            local beat = params.beat
            beat = 1 - math.floor(beat % 2)
            self:diffusealpha(beat)
        end
    },

    Def.ActorFrame{
        LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2),
        BeatMessageCommand = function(self, params)
            local beat = params.beat
            beat = math.floor(beat % 2)
            self:diffusealpha(beat)
        end
    },

    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer3)
}