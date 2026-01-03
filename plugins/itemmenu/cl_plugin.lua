local PLUGIN = PLUGIN

function PLUGIN:CreateMenuButtons(tabs)
    local ply, char = LocalPlayer(), LocalPlayer():GetCharacter()
    if not ( ply:IsSuperAdmin() or ply:IsGamemaster() ) then
        return
    end

    tabs["items"] = {
        Create = function(info, container)
            local scrollpanel = container:Add("DScrollPanel")
            scrollpanel:Dock(LEFT)
            scrollpanel:SetWide(ScrW() * 0.25)
            scrollpanel.Paint = function(self, width, height)
                surface.SetDrawColor(Color(0, 0, 0, 66))
                surface.DrawRect(0, 0, width, height)
            end

            local categories = {}
            for _, item in pairs(ix.item.list) do
                if ( table.HasValue(categories, item.category) ) then continue end

                if ( item.category ) then
                    table.insert(categories, item.category)
                end
            end

            for k2, v2 in SortedPairs(categories) do
                local button = scrollpanel:Add("ixMenuButton")
                button:Dock(TOP)
                button:SetFont("ixMenuButtonFontSmall")
                button:SetText(v2)
                button:SizeToContents()
                button.DoClick = function()
                    if ( container.itemScrollPanel ) then
                        container.itemScrollPanel:Remove()
                    end
                    
                    container.itemScrollPanel = container:Add("DScrollPanel")
                    container.itemScrollPanel:Dock(FILL)
                    container.itemScrollPanel:DockMargin(8, 0, 0, 0)
                    container.itemScrollPanel.Paint = function(self, width, height)
                        surface.SetDrawColor(Color(0, 0, 0, 66))
                        surface.DrawRect(0, 0, width, height)
                    end

                    local outfitCategories = {}
                    for k, v in SortedPairs(ix.item.list) do
                        if ( v.category == v2 ) then
                            if ( v.outfitCategory ) then
                                if not ( IsValid(container.outfitCategory) and container.outfitCategory:GetText() == string.upper(v.outfitCategory) ) then
                                    container.outfitCategory = container.itemScrollPanel:Add("DLabel")
                                    container.outfitCategory:Dock(TOP)
                                    container.outfitCategory:DockMargin(16, 16, 16, 16)
                                    container.outfitCategory:SetText(string.upper(v.outfitCategory))
                                    container.outfitCategory:SetFont("ixMediumFont")
                                    container.outfitCategory:SetTextColor(Color(255, 255, 255))
                                    container.outfitCategory:SizeToContents()
                                end
                            end

                            local itemButton = container.itemScrollPanel:Add("ixMenuButton")
                            itemButton:Dock(TOP)
                            itemButton:SetText(tostring(v.name))
                            itemButton:SizeToContents()
                            itemButton.DoClick = function(self)
                                net.Start("ixItemMenuSpawn")
                                    net.WriteString(v.uniqueID)
                                    net.WriteString(v.name or "unknown item name")
                                net.SendToServer()
                            end
                            itemButton.DoRightClick = function(self)
                                local menu = DermaMenu(nil, self)
                                menu:AddOption("Copy uniqueID", function()
                                    SetClipboardText(v.uniqueID)
                                end)
                                menu:AddSpacer()
                                menu:AddOption("Spawn (Where you are looking at)", function()
                                    net.Start("ixItemMenuSpawn")
                                        net.WriteString(v.uniqueID)
                                        net.WriteString(v.name or "unknown item name")
                                    net.SendToServer()
                                end)
                                menu:AddSpacer()
                                menu:AddOption("Give", function()
                                    net.Start("ixItemMenuGive")
                                        net.WriteString(v.uniqueID)
                                        net.WriteString(v.name or "unknown item name")
                                        net.WriteUInt(1, 5)
                                    net.SendToServer()
                                end)
                                menu:AddSpacer()
                                for i = 1, 10 do
                                    menu:AddOption("Give "..i.."x", function()
                                        net.Start("ixItemMenuGive")
                                            net.WriteString(v.uniqueID)
                                            net.WriteString(v.name or "unknown item name")
                                            net.WriteUInt(i, 5)
                                        net.SendToServer()
                                    end)
                                end
                                menu:Open()
            
                                for _, v in pairs(menu:GetChildren()[1]:GetChildren()) do
                                    if ( v:GetClassName() == "Label" ) then
                                        v:SetFont("ixMediumFont")
                                    end
                                end
                            end
            
                            local itemButtonModel = itemButton:Add("ixSpawnIcon")
                            itemButtonModel:Dock(LEFT)
                            itemButtonModel:SetWide(itemButton:GetTall())
                            itemButtonModel:SetModel(tostring(v.model))
                            itemButtonModel:SetSkin(v.skin or 0)

                            itemButton:SetTextInset(itemButtonModel:GetWide() + 5, 0)

                            LocalPlayer().selectedTab = v.category
                        end
                    end
                end

                if ( v and v.category and v.category == LocalPlayer().selectedTab ) then
                    button.DoClick()
                end
            end
        end,
    }
end