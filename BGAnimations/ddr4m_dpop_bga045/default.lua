local layer1 = {
    textures = {
        {
            img = "dpop/fix002 3x3.png",
            frames = {1,2,3,8},
            delay = 1,
            properties = {"framesbeat"}
        }
    },
    effect = "bgdooropen"
}

local layer2 = {
    textures = {
        {
            img = "dpop/fix002 3x3.png",
            frames = {0,1},
            delay = 0.5,
            properties = {"framesbeat"}
        }
    },
    effect = "bgdooropen",
    effectlength = 0.5
}

local layer3 = {
    textures = {
        {
            img = "dpop/fix002 3x3.png",
            frames = {0,0,1,1,2,2,3,8},
            delay = 0.5,
            properties = {"framesbeat"}
        }
    }
}

local layer4 = {
    textures = {{}}
}

-------------------------------------------------------------
-- HELPER DE VISIBILIDAD OPTIMIZADO (Búsqueda en mapa O(1))
-------------------------------------------------------------
local function ShowOn(...)
    local mask = {}
    for _, v in ipairs({...}) do
        mask[v] = true
    end

    return function(self, params)
        self:visible(mask[params.beat] or false)
    end
end

-- Pre-creación de funciones para no regenerarlas
local show_0_1_2_3_4_5 = ShowOn(0,1,2,3,4,5)
local show_6_7 = ShowOn(6,7)

-------------------------------------------------------------
-- BGANIMATION PRINCIPAL
-------------------------------------------------------------
return Def.ActorFrame{
    OnCommand = function(self)
        local start_beat = GAMESTATE:GetSongPosition():GetSongBeat()
        local lastBeat = -1
        local msg = { beat = 0 } -- Reutilizamos la misma tabla (Zero Allocation)

        self:SetUpdateFunction(function(self)
            local current_beat = GAMESTATE:GetSongPosition():GetSongBeat()
            local beat = math.floor((current_beat - start_beat) * 2) % 8

            if beat ~= lastBeat then
                lastBeat = beat
                msg.beat = beat
                MESSAGEMAN:Broadcast("Keyframe", msg)
            end
        end)
    end,

    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer4),
    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer3),

    Def.ActorFrame{
        LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
        KeyframeMessageCommand = show_0_1_2_3_4_5
    },

    Def.ActorFrame{
        LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2),
        KeyframeMessageCommand = show_6_7
    }
}