local PLUGIN = PLUGIN

function PLUGIN:HUDPaintAlternate(ply, char)
	if not ( ply:IsArrested() ) then
		return
	end
	
	draw.DrawText("You have been Arrested!", "ixBigFont", ScrW() / 2, 100, color_white, TEXT_ALIGN_CENTER)
end

net.Receive("ixOpenChargeMenu", function()
	local ply = LocalPlayer()
	local arrestguy = net.ReadEntity()

	if not ( chargemenu ) then
		chargemenu = vgui.Create("ixChargeMenu")
		chargemenu:SetPlayer(arrestguy)
	else
		chargemenu:Remove()
		chargemenu = vgui.Create("ixChargeMenu")
		chargemenu:SetPlayer(arrestguy)
	end
end)