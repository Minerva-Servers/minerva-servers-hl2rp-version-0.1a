local PLUGIN = PLUGIN

local function boxNotify(message)
    ix.boxNotify.message = message or "INVALID INPUT"
    ix.boxNotify.notified = true

    timer.Simple(ix.option.Get("noticeDuration", 8), function()
        ix.boxNotify.notified = nil
    end)

    surface.PlaySound("buttons/bell1.wav")
end

function ix.boxNotify.BoxNotify(message)
    boxNotify(message)
end

net.Receive("ixBoxNotify.NewMessage", function()
    boxNotify(net.ReadString() or "INVALID INPUT")
end)

local newY = -51
function PLUGIN:HUDPaintAlternate(client, character)
    local text = ix.boxNotify.message or "INVALID INPUT"

    surface.SetFont("ixMediumFont")
    local w, h = surface.GetTextSize(text)

    local width = w + 100
    local height = 50
    local alpha = math.Clamp(math.abs(math.cos(RealTime() * 2) * 255), 100, 250)

    ix.util.DrawBlurAt(ScrW() / 2 - width / 2, newY, width, height, 5)
    
    surface.SetDrawColor(ColorAlpha(ix.config.Get("color"), alpha))
    surface.DrawRect(ScrW() / 2 - width / 2, newY, width, height)
    
    surface.SetDrawColor(ColorAlpha(ix.config.Get("color"), alpha))
    surface.DrawOutlinedRect(ScrW() / 2 - width / 2, -1, width, newY + height + 1)

    draw.SimpleText(text, "ixMediumFont", ScrW() / 2, newY + height / 2 - 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

    if ( ix.boxNotify.notified ) then
        newY = Lerp(0.1, newY, 0)
    else
        newY = Lerp(0.1, newY, -51)
    end
end