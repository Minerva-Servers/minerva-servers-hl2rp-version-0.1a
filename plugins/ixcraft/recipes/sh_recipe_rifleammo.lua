RECIPE.name = "Rifle Ammo"
RECIPE.description = "Craft some rifle ammo."
RECIPE.model = "models/Items/BoxMRounds.mdl"
RECIPE.category = "Ammunition"

RECIPE.requirements = {
	["bulletcasing"] = 4,
	["gunpowder"] = 3,
}
RECIPE.results = {
	["ammo_rifle"] = 1,
}

RECIPE.station = "ix_station_workbench"
RECIPE.craftSound = "physics/metal/weapon_impact_hard1.wav"

RECIPE:PostHook("OnCanCraft", function(recipeTable, ply)
    if ( recipeTable.station ) then
        for _, v in pairs(ents.FindByClass(recipeTable.station)) do
            if (ply:GetPos():DistToSqr(v:GetPos()) < 100 * 100) then
                return true
            end
        end

        return false, "You need to be near a workbench."
    end
end)

RECIPE:PostHook("OnCraft", function(recipeTable, ply)
	ply:EmitSound(recipeTable.craftSound or "")
end)