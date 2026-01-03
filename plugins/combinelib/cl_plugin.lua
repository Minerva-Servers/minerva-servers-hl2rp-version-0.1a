local PLUGIN = PLUGIN

surface.CreateFont("ixCombineButtonFont", {
    font = "Roboto",
    size = 64,
    weight = 1000,
    scanlines = 3,
})

surface.CreateFont("ixCombineButtonMediumFont", {
    font = "Roboto",
    size = 32,
    weight = 1000,
    scanlines = 3,
})

surface.CreateFont("ixCombineButtonSmallFont", {
    font = "Roboto",
    size = 16,
    weight = 1000,
    scanlines = 3,
})

net.Receive("ixCombineTerminalOpen", function()
    if not ( LocalPlayer():IsCombine() ) then
        return
    end

    vgui.Create("ixCombineTerminalMenu")
end)

--RunConsoleCommand("disconnect")

net.Receive("ixCombineTerminalSync", function()
    local newTableList = net.ReadTable()

    ix.combine.bslindex.list = newTableList
end)

function PLUGIN:HUDPaintAlternate(client, character)
    local width, height = ScrW(), ScrH()
    if ( character:GetInformant() ) then
        draw.DrawText("You are an Informant!", "ixSmallFont", width / 2, height - 10, Color(0, 200, 0), TEXT_ALIGN_CENTER)
    end
end