local layer1 = {
    textures = {
        {
            img = "dpop/gba_dpop 2x2 (stretch).png",
            properties = {"noframes"}
        }
    },
    fadelength = 2,
    properties = {
        "fadergb",
        "fadelinearinvert"
    }
}

local layer2 = {
    textures = {{}},
    fadelength = 2,
    properties = {
        "fadergb",
        "fadelinearinvert"
    }
}

local layer3 = {
    textures = {
        {
            img = "dpop/gba_dpop 2x2 (stretch).png",
            properties = {"noframes"}
        }
    },
    effect = "bgdooropen",
    effectlength = 0.5
}

local layer4 = {
    textures = {{}},
    effect = "bgdooropen"
}

local layer5 = {
    textures = {
        {
            img = "dpop/gba_dpop 2x2 (stretch).png",
            properties = {"noframes"}
        }
    },
    fadelength = 2,
    properties = {
        "fadergb",
        "fadelinear"
    }
}

local layer6 = {
    textures = {{}},
    effect = "bgdooropen",
    effectlength = 0.5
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
local show_0_1 = ShowOn(0,1)
local show_0_1_2_3 = ShowOn(0,1,2,3)
local show_4 = ShowOn(4)
local show_4_5 = ShowOn(4,5)
local show_6 = ShowOn(6)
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

    Def.ActorFrame{
        LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
        KeyframeMessageCommand = show_0_1_2_3
    },

    Def.ActorFrame{
        LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer4),
        KeyframeMessageCommand = show_0_1
    },

    Def.ActorFrame{
        LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2),
        KeyframeMessageCommand = show_4_5
    },

    Def.ActorFrame{
        LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer3),
        KeyframeMessageCommand = show_4
    },

    Def.ActorFrame{
        LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer5),
        KeyframeMessageCommand = show_6_7
    },

    Def.ActorFrame{
        LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer6),
        KeyframeMessageCommand = show_6
    }
}