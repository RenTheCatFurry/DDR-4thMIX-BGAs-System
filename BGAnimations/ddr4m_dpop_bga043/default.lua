local layer1 = {
    textures = {{}},
    effect = "bgdooropen"
}

local layer2 = {
    textures = {
        {
            img = "dpop/fix002 3x3.png",
            frames = {8,1,7,0,4},
            delay = 1,
            properties = {"framesbeat"}
        }
    },
    effect = "bgdooropen"
}

local layer3 = {
    textures = {
        {
            img = "dpop/fix002 3x3.png",
            frames = {1,7,0,4,8},
            delay = 1,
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
local show_0 = ShowOn(0)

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
            local beat = math.floor((current_beat - start_beat) * 1) % 5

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
        KeyframeMessageCommand = show_0
    },

    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2),
}