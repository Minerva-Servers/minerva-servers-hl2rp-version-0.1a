ITEM.name = "Grenade"
ITEM.description = "A small, green colored MK3A2 grenade that explodes a few seconds after it is thrown."
ITEM.model = "models/weapons/w_grenade.mdl"
ITEM.category = "Weapons"
ITEM.class = "ls_grenade"
ITEM.width = 1
ITEM.height = 1

ITEM.functions.Equip = {
	name = "Equip",
	tip = "equipTip",
	icon = "icon16/tick.png",
    OnRun = function(item)
        item.player:Give("ix_grenade")
        item.player:SelectWeapon("ix_grenade")
    end,
}