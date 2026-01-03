local PANEL = {}

function PANEL:Init()
    self:SetSize(800, 600)
    self:SetTitle("Cassie Player Menu")
    self:Center()
    self:MakePopup()

    ix.cassie.playerMenuPanel = self
end

function PANEL:SetPlayer(player)
end

vgui.Register("ixCassiePlayerMenu", PANEL, "DFrame")