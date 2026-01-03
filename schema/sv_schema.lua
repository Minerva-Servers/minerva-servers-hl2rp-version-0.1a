-- Here is where all serverside functions should go.

util.AddNetworkString("ixSurfaceSound")
util.AddNetworkString("ixOpenVGUI")

function Schema:SearchPlayer(ply, target)
    if not ( target:GetCharacter() or target:GetCharacter():GetInventory()) then
        return false
    end

    local name = hook.Run("GetDisplayedName", target) or target:Nick()
    local inventory = target:GetCharacter():GetInventory()

    ix.storage.Open(ply, inventory, {
        entity = target,
        name = name,
    })

    return true
end

local workshop_items = engine.GetAddons()

for i = 1, #workshop_items do
    local addon_id = workshop_items[i].wsid

    resource.AddWorkshop(addon_id)
end

concommand.Add("ix_savedata", function(ply)
    if not ( ply:IsSuperAdmin() ) then
        return
    end

    hook.Run("SaveData")
end)

concommand.Add("ix_loaddata", function(ply)
    if not ( ply:IsSuperAdmin() ) then
        return
    end

    hook.Run("LoadData")
end)