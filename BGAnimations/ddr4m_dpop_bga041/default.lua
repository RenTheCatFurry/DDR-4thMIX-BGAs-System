local layer1 = {
    textures = {
        {
            img = "dpop/eba_dpop 2x2 (stretch).png",
            properties = {"noframes"}
        }
    },
    fadelength = 4,
    fadeoffset = 0.5
}

local layer2 = {
    textures = {{}},
    effect = "bgdooropen"
}

local layer3 = {
    textures = {
        {
            img = "dpop/gba_dpop 2x2 (stretch).png",
            properties = {"noframes"}
        }
    },
    fadelength = 2,
}

local layer4 = {
    textures = {
        {
            img = "dpop/eba_dpop 2x2 (stretch).png",
            properties = {"noframes"}
        }
    },
    effect = "bgdooropen"
}

local layer5 = {
    textures = {
        {
            img = "dpop/eba_dpop 2x2 (stretch).png",
            properties = {"noframes"}
        }
    },
    fadelength = 4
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
local show_0 = ShowOn(0)
local show_1_3 = ShowOn(1,3)
local show_2 = ShowOn(2)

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
            local beat = math.floor((current_beat - start_beat) * 1) % 4

            if beat ~= lastBeat then
                lastBeat = beat
                msg.beat = beat
                MESSAGEMAN:Broadcast("Keyframe", msg)
            end
        end)
    end,

    Def.ActorFrame{
        LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
        LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2),
        KeyframeMessageCommand = show_0
    },

    Def.ActorFrame{
        LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer3),
        LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer4),
        KeyframeMessageCommand = show_1_3
    },

    Def.ActorFrame{
        LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer5),
        LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2),
        KeyframeMessageCommand = show_2
    }
}