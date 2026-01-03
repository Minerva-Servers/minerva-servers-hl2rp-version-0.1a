local PLUGIN = PLUGIN

function PLUGIN:CreateMenuButtons(tabs)
    local ply = LocalPlayer()
    
    if not ( IsValid(ply) ) then
        return
    end

    tabs["Factions"] = {
        Create = function(info, container)
            local char = ply:GetCharacter()

            container.selectedFaction = nil

            local leftPanel = container:Add("Panel")
            leftPanel:Dock(LEFT)
            leftPanel:SetWide(container:GetWide() / 1.3)

            local rightPanel = container:Add("DScrollPanel")
            rightPanel:Dock(FILL)
            rightPanel.Paint = function(this, w, h)
            end

            for k, v in pairs(ix.faction.indices) do
                if not ( v.noPopulate ) then
                    if ( not ply:IsAdmin() and v.adminOnly ) then
                        return
                    end
                    
                    local model = tostring(table.Random(v.models)) or ply:GetModel()
                    if ( string.find(model, "/hl2rp/") ) then
                        model = char:GetData("originalModel", table.Random(ix.faction.Get(v.index).models))
                    end

                    local factionButton = leftPanel:Add("ixMenuButton")
                    factionButton:Dock(TOP)
                    factionButton:SetText("     "..tostring(v.name))
                    factionButton:SizeToContents()
                    if ( ply:GetXP() >= v.xp ) then
                        factionButton:SetTextColor(v.color)
                        factionButton:SetBackgroundColor(Color(0, 255, 0))
                    else
                        factionButton:SetTextColor(v.color)
                        factionButton:SetBackgroundColor(Color(255, 0, 0))
                    end
                    factionButton.DoClick = function(self)
                        container.selectedFaction = k
                        container.selectedFactionXP = v.xp

                        rightPanel.factionModel:SetModel(model)

                        if ( v.bodyGroups and IsValid(rightPanel.factionModel.Entity) ) then
                            for k, value in pairs(v.bodyGroups) do
                                local index = rightPanel.factionModel.Entity:FindBodygroupByName(k)

                                if ( index > -1 ) then
                                    rightPanel.factionModel.Entity:SetBodygroup(index, value)
                                end
                            end
                        end

                        rightPanel.text:SetText(v.description)
                        rightPanel.text:SetFontInternal("ixMediumLightFont")
                    end

                    local factionButtonModel = factionButton:Add("ixSpawnIcon")
                    factionButtonModel:Dock(LEFT)
                    factionButtonModel:SetWide(50)
                    factionButtonModel:SetModel(model)
                    
                    -- add a label to the button to show the xp cost of the faction
                    local factionButtonLabel = factionButton:Add("DLabel")
                    factionButtonLabel:Dock(RIGHT)
                    factionButtonLabel:DockMargin(0, 0, 10, 0)
                    factionButtonLabel:SetText(tostring(v.xp))
                    if ( ply:GetXP() >= v.xp ) then
                        factionButtonLabel:SetTextColor(Color(0, 200, 0))
                    else
                        factionButtonLabel:SetTextColor(Color(200, 0, 0))
                    end
                    factionButtonLabel:SetFont("ixMenuButtonFont")
                    factionButtonLabel:SizeToContents()
                end
            end

            local factionBecomeButton = leftPanel:Add("ixMenuButton")
            factionBecomeButton:Dock(BOTTOM)
            factionBecomeButton:SetText("Become Faction")
            factionBecomeButton:SizeToContents()
            factionBecomeButton.DoClick = function(self)
                net.Start("ixFactionMenuBecome")
                    net.WriteUInt(container.selectedFaction, 8)
                net.SendToServer()
            end
            factionBecomeButton.Think = function(self)
                if ( container.selectedFaction and ply:GetXP() >= container.selectedFactionXP ) then
                    factionBecomeButton:SetText("Become Faction")
                    factionBecomeButton:SetEnabled(true)
                else
                    factionBecomeButton:SetText("Select a Faction")
                    factionBecomeButton:SetEnabled(false)
                end
            end

            rightPanel.factionModel = rightPanel:Add("ixModelPanel")
            rightPanel.factionModel:Dock(TOP)
            rightPanel.factionModel:SetTall(container:GetWide() / 3)
            rightPanel.factionModel:SetModel(ply:GetModel())
            rightPanel.factionModel:SetFOV(ScreenScale(16))

            rightPanel.text = rightPanel:Add("RichText")
            rightPanel.text:SetText("")
            rightPanel.text:Dock(FILL)
            rightPanel.text:SetVerticalScrollbarEnabled(false)
            rightPanel.text:SetMouseInputEnabled(false)
            
            timer.Simple(0, function()
                rightPanel.text:SetFontInternal("ixMediumLightFont")
            end)
        end,
    }
end