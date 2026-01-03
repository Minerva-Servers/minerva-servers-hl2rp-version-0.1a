-- Here is where all clientside hooks should go.

function GAMEMODE:PopulateImportantCharacterInfo(client, character, container)
    local color = team.GetColor(client:Team())
    container:SetArrowColor(color)

    -- name
    local name = container:AddRow("name")
    name:SetImportant()
    name:SetText(hook.Run("GetCharacterName", client) or character:GetName())
    name:SetBackgroundColor(color)
    name:SizeToContents()

    -- injured text
    local injureText, injureTextColor = hook.Run("GetInjuredText", client)

    if (injureText) then
        local injure = container:AddRow("injureText")

        injure:SetText(L(injureText))
        injure:SetBackgroundColor(injureTextColor)
        injure:SizeToContents()
    end
end

function Schema:PopulateCharacterInfo(client, character, container)
    return false
end

surface.CreateFont("ixWatermarkTitleFont", {
    font = ix.config.Get("font"),
    size = ScreenScale(12),
    antialias = true,
    additive = true,
    outline = true,
    shadow = true,
})

surface.CreateFont("ixWatermarkSubTitleFont", {
    font = ix.config.Get("font"),
    size = ScreenScale(9),
    antialias = true,
    additive = true,
    outline = true,
    shadow = true,
})

local scrW, scrH = ScrW(), ScrH()
function Schema:HUDPaintBackground()
    local ply, char = LocalPlayer(), LocalPlayer():GetCharacter()
    
    if ( IsValid(ix.gui.characterMenu) and not ix.gui.characterMenu:IsClosing() ) then return end
    if not ( IsValid(ply) and ply:Alive() and char ) then
        return
    end

    local timeProcrastinating = os.date("%H:%M:%S", os.clock())

    draw.DrawText(Schema.author.." - "..Schema.name.." | User: "..ply:SteamName(), "ixWatermarkTitleFont", scrW / 4, scrH / 1.1 - ScreenScale(10), ColorAlpha(ix.config.Get("color"), 120), TEXT_ALIGN_LEFT)
    draw.DrawText("User Group: "..ply:GetUserGroup(), "ixWatermarkSubTitleFont", scrW / 4, scrH / 1.1, ColorAlpha(color_white, 120), TEXT_ALIGN_LEFT)
    draw.DrawText("Time Procrastinating: "..timeProcrastinating, "ixWatermarkSubTitleFont", scrW / 4, scrH / 1.1 + ScreenScale(7), ColorAlpha(color_white, 120), TEXT_ALIGN_LEFT)
end

function Schema:BuildBusinessMenu()
    return false
end

function Schema:PopulateHelpMenu(categories, panel)
    categories["rules"] = function(container)
		local dhtml = container:Add("HTML")
        dhtml:Dock(FILL)
        dhtml:SetTall(ScrH() / 1.3)
        dhtml:OpenURL(ix.config.Get("rulesEmbedURL"))
    end
    categories["content"] = function(container)
		local dhtml = container:Add("HTML")
        dhtml:Dock(FILL)
        dhtml:SetTall(ScrH() / 1.3)
        dhtml:OpenURL(ix.config.Get("contentURL"))
    end
end