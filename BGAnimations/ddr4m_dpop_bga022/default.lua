local layer1 = {
    textures = {{}},
    scroll = {8,4}
}

local layer2 = {
    textures = {
        {
            img = "dpop/gba_dpop invert 2x2 (stretch).png",
            properties = {"noframes"}
        }
    },
    effect = "bgdistort1",
    fadelength = 8,
    properties = {
        "fadelinearinvert"
    }
}

local layer3 = {
    textures = {
        {
            img = "dpop/a87_dpop 5x4 (stretch).png",
            rgb = {0.5,1,1},
            properties = {"noframes"}
        }
    },
    scroll = {4,4},
    fadelength = 8,
    properties = {
        "fadelinear"
    }
}

local layer4 = {
    textures = {
        {
            img = "dpop/a87_dpop 5x4 (stretch).png",
            rgb = {0.5,1,1},
            properties = {"noframes"}
        }
    },
    scroll = {4,4}
}

local layer5 = {
    textures = {
        {
            img = "dpop/b99_dpop blackbg hsv000 4x3 (stretch).png",
            size = {80,80},
            frames = {0,1,2,3,4,5,6,7},
            delay = 1/15
        }
    },
    fadelength = 8,
    properties = {
        "fadelinearinvert"
    }
}

local layer6 = {
    textures = {{}},
    scroll = {8,4},
    fadelength = 8,
    properties = {
        "fadelinear"
    }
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
local show_1 = ShowOn(1)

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
            local beat = math.floor((current_beat - start_beat) / 8) % 2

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
        LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer3),
        KeyframeMessageCommand = show_0
    },

    Def.ActorFrame{
        LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer4),
        LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer5),
        LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer6),
        KeyframeMessageCommand = show_1
    }
}