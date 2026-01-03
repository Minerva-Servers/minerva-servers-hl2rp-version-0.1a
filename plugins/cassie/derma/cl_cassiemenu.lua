local PANEL = {}

function PANEL:Init()
    self:SetSize(800, 600)
    self:SetTitle("Cassie Menu")
    self:Center()
    self:MakePopup()

    local sheet = self:Add("DPropertySheet")
    sheet:Dock(FILL)

    local players = self:Add("DListView")
    players:Dock(FILL)
    players:SetMultiSelect(false)
    players:AddColumn("Steam ID")
    players:AddColumn("Steam Name")
    players:AddColumn("Roleplay Name")
    players:AddColumn("Entity ID")

    for k, v in pairs(player.GetAll()) do
        local playerLine = players:AddLine(v:SteamID(), v:SteamName(), v:Nick(), tostring(v))
        playerLine.player = v
    end

    players.OnRowRightClick = function(this, lineID, line)
        local dmenu = DermaMenu()

        dmenu:AddOption(L("viewProfile"), function()
            line.player:ShowProfile()
        end)

        dmenu:AddOption(L("copySteamID"), function()
            SetClipboardText(line.player:IsBot() and line.player:EntIndex() or line.player:SteamID())
        end)

        hook.Run("PopulateScoreboardPlayerMenu", line.player, dmenu)
        dmenu:Open()
    end

    sheet:AddSheet("Players", players)

    ix.cassie.menuPanel = self
end

vgui.Register("ixCassieMenu", PANEL, "DFrame")