local layer1 = {
    textures = {
        {
            rgb = {0.6,1,0.6}
        }
    }
}

local layer2 = {
    textures = {
        {
            rgb = {1,0.6,0.6}
        }
    }
}

local layer3 = {
    textures = {
        {
            rgb = {0,0,1}
        }
    },
    blendmode = "Add",
    alpha = 0.4
}

local layer4 = {
    textures = {
        {
            img = "dpop/j99_dpop 4x3 (stretch).png",
            frames = {2},
            size = {80,80}
        }
    },
    scroll = {2,4},
    coloranim = 1,
    alpha = 0.4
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
local show_2_3 = ShowOn(2,3)
local show_1_3 = ShowOn(1,3)

-- song background ActorFrameTexture
local song_bg_tex
local song_bg_aft = Def.ActorFrameTexture{
    InitCommand = function(self)
        song_bg_tex = self

        self:SetWidth(SCREEN_WIDTH)
        self:SetHeight(SCREEN_HEIGHT)
        self:Create()
    end,

    Def.ActorFrame{
        LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer1),
        KeyframeMessageCommand = show_0_1
    },

    Def.ActorFrame{
        LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer2),
        KeyframeMessageCommand = show_2_3
    },

    Def.ActorFrame{
        LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer3),
        KeyframeMessageCommand = show_1_3
    }
}

-------------------------------------------------------------
-- BGANIMATION PRINCIPAL
-------------------------------------------------------------
return Def.ActorFrame{
    song_bg_aft,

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

    LoadActor("../_DDR_4thMIX_BGAs_System/layer.lua", layer4),

    Def.Sprite{
        OnCommand = function(self)
            self:SetTexture(song_bg_tex:GetTexture())
            self:Center()
            self:blend("InvertDest")
        end
    }
}