local layer1 = {
    textures = {
        {
            img = "feve/aba_feve f00 c06 8x16.png"
        },
        {
            img = "feve/aba_feve f01 c06 8x16.png"
        },
        {
            img = "feve/aba_feve f02 c06 8x16.png"
        },
        {
            img = "feve/aba_feve f03 c06 8x16.png"
        },
    },
    blendmode = "Add",
    alpha = 0.75,
    coloranim = 1,
    properties = {
        "coloramafix"
    }
}

local layer2 = {
    textures = {
        {
        }
    },
    coloranim = 1
}

local layer3 = {
    textures = {
        {
        }
    },
    coloranim = 1,
    properties = {
        "invert"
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
            local beat = math.floor((current_beat - start_beat) * 1) % 2

            if beat ~= lastBeat then
                lastBeat = beat
                msg.beat = beat
                MESSAGEMAN:Broadcast("Keyframe", msg)
            end
        end)
    end,

    Def.ActorFrame{
        LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2),
        KeyframeMessageCommand = show_0
    },

    Def.ActorFrame{
        LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer3),
        KeyframeMessageCommand = show_1
    },

    Def.Quad{
        OnCommand = function(self)
            self:FullScreen()
            self:diffuse(0,0,0,1/3)
        end
    },

    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1)
}
