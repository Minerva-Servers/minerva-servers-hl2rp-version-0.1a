local PANEL = {}

function PANEL:Init()
    local ply = LocalPlayer()

    self:SetSize(ScrW(), ScrH())
    self:Center()
    self:MakePopup()

    self.leftpanel = self:Add("Panel")
    self.leftpanel:Dock(LEFT)
    self.leftpanel:SetWide(self:GetWide() / 3)
    self.leftpanel.Paint = function(panel, w, h)
        surface.SetDrawColor(Color(0, 0, 0, 66))
        surface.DrawRect(0, 0, w, h)
    end

    self.ranks = self.leftpanel:Add("Panel")
    self.ranks:Dock(TOP)
    self.ranks:SetTall(self:GetTall() / 2)

    self.classes = self.leftpanel:Add("Panel")
    self.classes:Dock(TOP)
    self.classes:SetTall(self:GetTall() / 2)

    self.rightpanel = self:Add("Panel")
    self.rightpanel:Dock(RIGHT)
    self.rightpanel:SetWide(self:GetWide() / 3)
    self.rightpanel.Paint = function(panel, w, h)
        surface.SetDrawColor(Color(0, 0, 0, 66))
        surface.DrawRect(0, 0, w, h)
    end

    self.ranksDescription = self.rightpanel:Add("Panel")
    self.ranksDescription:Dock(TOP)
    self.ranksDescription:SetTall(self:GetTall() / 2)

    self.classesDescription = self.rightpanel:Add("Panel")
    self.classesDescription:Dock(TOP)
    self.classesDescription:SetTall(self:GetTall() / 2)

    self.model = self:Add("DModelPanel")
    self.model:SetModel(ply:GetModel())
    self.model:Dock(FILL)
    self.model:SetWide(self:GetWide() / 3)
    self.model:MoveToFront()
    self.model:SetFOV(ScreenScale(14))

    local ent = self.model.Entity
    if ( IsValid(ent) ) then
        for k, v in pairs(ply:GetBodyGroups()) do
            ent:SetBodygroup(v.id, ply:GetBodygroup(v.id))
        end
        
        local subindexes
        for i = 1, 10 do
            subindexes = ply:GetSubMaterial(i)
            if ( subindexes ) then
                ent:SetSubMaterial(i, subindexes)
            end
        end
    end

    self.close = self:Add("ixMenuButton")
    self.close:Dock(BOTTOM)
    self.close:DockMargin(1, 0, 1, 0)
    self.close:SetTall(40)
    self.close:SetText("Close")
    self.close:SetContentAlignment(5)
    self.close.DoClick = function()
        self:Remove()
    end

    local label = self:Add("DLabel")
    label:Dock(TOP)
    label:DockMargin(8, 8, 8, 0)
    label:SetTextColor(ix.faction.Get(ply:Team()).color)
    label:SetText(ix.faction.Get(ply:Team()).name)
    label:SetFont("ixSubTitleFont")
    label:SetContentAlignment(5)
    label:SizeToContents()

    -- Ranks
    if not ( table.IsEmpty(ix.faction.Get(ply:Team()).ranks) ) then
        local label = self.ranks:Add("Panel")
        label:Dock(TOP)
        label:SetTall(40)
        label.Paint = function(panel, width, height)
            ix.util.DrawBlur(panel, 10)
            draw.RoundedBox(0, 0, 0, width, height, ColorAlpha(ix.config.Get("color"), 25))
            draw.RoundedBox(0, 0, 0, width, height, Color(20, 20, 20, 200))
    
            draw.SimpleText("Ranks", "ixMedium2Font", width / 2, height / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end

        local label = self.ranksDescription:Add("Panel")
        label:Dock(TOP)
        label:SetTall(40)
        label.Paint = function(panel, width, height)
            ix.util.DrawBlur(panel, 10)
            draw.RoundedBox(0, 0, 0, width, height, ColorAlpha(ix.config.Get("color"), 25))
            draw.RoundedBox(0, 0, 0, width, height, Color(20, 20, 20, 200))
    
            draw.SimpleText("Ranks", "ixMedium2Font", width / 2, height / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end

        self.rankDescription = self.ranksDescription:Add("RichText")
        self.rankDescription:Dock(FILL)
        self.rankDescription:DockMargin(ScreenScale(8), ScreenScale(8), ScreenScale(8), ScreenScale(8))
        self.rankDescription:SetTall(self:GetTall() / 3)
        self.rankDescription:SetText("")

        for k, v in SortedPairs(ix.faction.Get(ply:Team()).ranks) do
            local rank = self.ranks:Add("ixMenuButton")
            rank:Dock(TOP)
            rank:DockMargin(1, 0, 1, 0)
            rank:SetText(v.name)
            rank:SizeToContents()
            rank:SetContentAlignment(6)
            rank.DoClick = function()
                self.selectedRank = k
                self.selectedRankData = v.name
    
                local rank = ix.faction.Get(ply:Team()).ranks[self.selectedRank]
    
                if ( rank.description ) then
                    self.rankDescription:SetText(rank.description)
                    self.rankDescription:SetFontInternal("ixMedium2Font")
                end
            end

            -- add a label to the button to show the xp cost of the faction
            if ( v.whitelistUID ) then
                local whitelistLabel = rank:Add("DLabel")
                whitelistLabel:Dock(LEFT)
                whitelistLabel:DockMargin(16, 0, 0, 0)
                whitelistLabel:SetText("Whitelisted")
                whitelistLabel:SetFont("ixMenuButtonFont")
                whitelistLabel:SizeToContents()
            else
                local xpLabel = rank:Add("DLabel")
                xpLabel:Dock(LEFT)
                xpLabel:DockMargin(16, 0, 0, 0)
                xpLabel:SetText(tostring(v.xp))
                if ( ply:GetXP() >= v.xp ) then
                    xpLabel:SetTextColor(Color(0, 200, 0))
                else
                    xpLabel:SetTextColor(Color(200, 0, 0))
                end
                xpLabel:SetFont("ixMenuButtonFont")
                xpLabel:SizeToContents()
            end
        end
    end

    -- Classes
    local label = self.classes:Add("Panel")
    label:Dock(TOP)
    label:SetTall(40)
    label.Paint = function(panel, width, height)
        ix.util.DrawBlur(panel, 10)
        draw.RoundedBox(0, 0, 0, width, height, ColorAlpha(ix.config.Get("color"), 25))
        draw.RoundedBox(0, 0, 0, width, height, Color(20, 20, 20, 200))

        draw.SimpleText("Classes", "ixMedium2Font", width / 2, height / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end

    local label = self.classesDescription:Add("Panel")
    label:Dock(TOP)
    label:SetTall(40)
    label.Paint = function(panel, width, height)
        ix.util.DrawBlur(panel, 10)
        draw.RoundedBox(0, 0, 0, width, height, ColorAlpha(ix.config.Get("color"), 25))
        draw.RoundedBox(0, 0, 0, width, height, Color(20, 20, 20, 200))

        draw.SimpleText("Classes", "ixMedium2Font", width / 2, height / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end

    self.classDescription = self.classesDescription:Add("RichText")
    self.classDescription:Dock(FILL)
    self.classDescription:DockMargin(ScreenScale(8), ScreenScale(8), ScreenScale(8), ScreenScale(8))
    self.classDescription:DockMargin(16, 16, 16, 16)
    self.classDescription:SetTall(self:GetTall() / 3)
    self.classDescription:SetText("")

    for k, v in SortedPairs(ix.faction.Get(ply:Team()).classes) do
        local division = self.classes:Add("ixMenuButton")
        division:Dock(TOP)
        division:DockMargin(1, 0, 1, 0)
        division:SetText(v.name)
        division:SizeToContents()
        division:SetContentAlignment(6)
        division.DoClick = function()
            self.selectedDivision = k
            self.selectedDivisionData = v.name

            local division = ix.faction.Get(ply:Team()).classes[self.selectedDivision]

            if ( division.model ) then
                self.model:SetModel(division.model)
            end
    
            if ( division.skin ) then
                self.model:SetSkin(division.skin)
            end
    
            if ( division.description ) then
                self.classDescription:SetText(division.description)
                self.classDescription:SetFontInternal("ixMedium2Font")
            end
        end

        -- add a label to the button to show the xp cost of the faction
        if ( v.whitelistUID ) then
            local whitelistLabel = division:Add("DLabel")
            whitelistLabel:Dock(LEFT)
            whitelistLabel:DockMargin(16, 0, 0, 0)
            whitelistLabel:SetText("Whitelisted")
            whitelistLabel:SetFont("ixMenuButtonFont")
            whitelistLabel:SizeToContents()
        else
            local xpLabel = division:Add("DLabel")
            xpLabel:Dock(LEFT)
            xpLabel:DockMargin(16, 0, 0, 0)
            xpLabel:SetText(tostring(v.xp))
            if ( ply:GetXP() >= v.xp ) then
                xpLabel:SetTextColor(Color(0, 200, 0))
            else
                xpLabel:SetTextColor(Color(200, 0, 0))
            end
            xpLabel:SetFont("ixMenuButtonFont")
            xpLabel:SizeToContents()
        end
    end

    -- become button
    self.become = self:Add("ixMenuButton")
    self.become:Dock(BOTTOM)
    self.become:DockMargin(1, 0, 1, 0)
    self.become:SetTall(40)
    self.become:SetText("Become")
    self.become:SetContentAlignment(5)
    self.become.DoClick = function()
        if not ( table.IsEmpty(ix.faction.Get(ply:Team()).ranks) ) then
            net.Start("ixRankNPC.Become")
                net.WriteUInt(self.selectedDivision, 8)
                net.WriteUInt(self.selectedRank, 8)
            net.SendToServer()
        else
            net.Start("ixRankNPC.BecomeNoRank")
                net.WriteUInt(self.selectedDivision, 8)
            net.SendToServer()
        end

        self:Remove()
    end

    self.become.Think = function(panel)
        -- if you wanna fix this pyramid, sure go on.
        if not ( table.IsEmpty(ix.faction.Get(ply:Team()).ranks) ) then
            if not ( self.selectedRank and self.selectedDivision ) then
                panel:SetDisabled(true)
                panel:SetText("Select a rank and a division first")
            else
                panel:SetDisabled(false)
                panel:SetText("Become")
            end
        else
            if not ( self.selectedDivision ) then
                panel:SetDisabled(true)
                panel:SetText("Select a division first")
            else
                panel:SetDisabled(false)
                panel:SetText("Become")
            end
        end
    end

    -- refill button
    self.refill = self:Add("ixMenuButton")
    self.refill:Dock(BOTTOM)
    self.refill:DockMargin(1, 0, 1, 0)
    self.refill:SetTall(40)
    self.refill:SetText("Refill")
    self.refill:SetContentAlignment(5)
    self.refill.DoClick = function()
        net.Start("ixRankNPC.Refill")
        net.SendToServer()

        self:Remove()
    end

    self.refill.Think = function(panel)
        if ( ply:GetTeamClass() == 0 ) then
            panel:SetDisabled(true)
        else
            panel:SetDisabled(false)
        end
    end
end

function PANEL:Paint(w, h)
    ix.util.DrawBlur(self, 10)
    draw.RoundedBox(0, 0, 0, w, h, Color(20, 20, 20, 200))
end

vgui.Register("ixRankNPC", PANEL, "DPanel")