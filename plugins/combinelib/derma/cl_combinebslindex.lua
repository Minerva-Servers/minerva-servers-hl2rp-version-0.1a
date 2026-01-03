local PANEL = {}

function PANEL:Init()
    local ply = LocalPlayer()

    local newTable = ix.combine.bslindex.list
    table.sort(newTable, function(a, b)
        return a.date > b.date
    end)

    for k, v in pairs(newTable) do
        local label = self:Add("Panel")
        label:SetTall(16 + 8)
        label:Dock(TOP)
        label:DockMargin(16, 16, 16, -8)
        label.Paint = function(this, width, height)
            surface.SetDrawColor(0, 0, 0, 66)
            surface.DrawRect(0, 0, width, height)
        
            surface.SetDrawColor(35, 214, 248)
            surface.DrawOutlinedRect(0, 0, width, height, 2)
            
            draw.SimpleText(v.name, "ixCombineButtonSmallFont", 10, height / 2, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
            draw.SimpleText(v.faction, "ixCombineButtonSmallFont", width / 2, height / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            draw.SimpleText(v.date, "ixCombineButtonSmallFont", width - 10, height / 2, color_white, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
        end
    end
end

vgui.Register("ixCombineTerminalBslIndexMenu", PANEL, "DScrollPanel")