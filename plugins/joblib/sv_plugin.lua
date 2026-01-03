local PLUGIN = PLUGIN

function PLUGIN:PlayerLoadedCharacter(ply)
    if ( ply:Team() != ix.job.config.defaultJob ) then
        ix.job.FactionBecome(ply, ix.job.config.defaultJob)
    else
        // reset them if they are a citizen but dont wipe inventory..
        ix.job.FactionBecome(ply, ix.job.config.defaultJob, true)
    end
    
    ply:AllowFlashlight(true)
end

function PLUGIN:PlayerDeath(ply, inflicter, attacker)
    if not ( ply:IsBot() ) then
        timer.Simple(0, function()
            ix.job.FactionBecome(ply, ix.job.config.defaultJob, false, true)
        end)
    end
end

function PLUGIN:DoPlayerDeath(ply, inflicter, attacker)
end

util.AddNetworkString("ixFactionMenuBecome")

function ix.job.FactionBecome(ply, factionID, bNoWipeInv, bNoRespawn)
    if not ( IsValid(ply) and ply:GetCharacter() ) then
        return
    end

    local char = ply:GetCharacter()
    
    if not ( char ) then
        return
    end

    local faction = ix.faction.indices[factionID]
    local factionTable = ix.faction.Get(factionID)
    local model = tostring(table.Random(faction.models)) or ply:GetModel()
    if ( string.find(model, "/hl2rp/") ) then
        model = char:GetData("originalModel", table.Random(factionTable.models))
    end

    ply:ResetBodygroups()

    local oldFactionID = char:GetFaction()
    char:SetFaction(factionID)
    char:SetName(char:GetData("originalName", ply:Nick()))
    char:SetModel(model)
    ply:SetSkin(0)
    if not ( bNoRespawn ) then
        ply:Spawn()
    end

    if ( factionTable.bodyGroups ) then
        for k, value in pairs(factionTable.bodyGroups) do
            local index = ply:FindBodygroupByName(k)

            if ( index > -1 ) then
                ply:SetBodygroup(index, value)
            end
        end
    end

    if not ( bNoWipeInv ) then
        for k, v in pairs(char:GetInventory():GetItems()) do
            if ( v:GetData("equip") ) then
                v:SetData("equip", nil)
            end
            v:Remove()
        end
    end
    
    ply.carryWeapons = {}

    ply:StripWeapons()
    ply:StripAmmo()

    ply:SetHealth(100)
    ply:SetMaxHealth(100)
    ply:SetArmor(0)
    ply:SetMaxArmor(0)

    ply:SetModelScale(1)

    for i = 0, 30 do
        ply:SetSubMaterial(i, "")
    end

    for k, v in pairs({"ix_hands", "ix_keys", "weapon_physgun", "gmod_tool"}) do
        ply:Give(v)
    end

    if ( factionTable.weapons ) then
        for k, v in pairs(factionTable.weapons) do
            ply:Give(v)
        end
    end
    
    char:SetData("ixClass", nil)
    char:SetData("ixRank", nil)
    char:SetBol(false)
    char:SetBolReason(nil)
    char:SetDefunct(false)
    char:SetInformant(false)

    ply:SetupHands()
    ply:AllowFlashlight(true)

    ix.log.AddRaw(ply:Nick().." switched from "..ix.faction.Get(oldFactionID).name.." to "..factionTable.name.."!")

    hook.Run("PlayerChangedTeam", ply, oldFactionID, factionID)
end

net.Receive("ixFactionMenuBecome", function(len, ply)
    if not ( IsValid(ply) and ply:Alive() and ply:GetCharacter() ) then
        return
    end

    local char = ply:GetCharacter()

    if not ( char ) then
        return
    end

    if ( timer.Exists("ixNextFactionChange."..ply:SteamID64()) ) then
        ply:Notify("You need to wait "..string.NiceTime(timer.TimeLeft("ixNextFactionChange."..ply:SteamID64())).." before you can change factions!")
        return
    end

    local factionDelay = 300
    
    if ( ply:IsSuperAdmin() ) then
        factionDelay = 3
    elseif ( ply:IsAdmin() ) then
        factionDelay = 60
    end

    local factionID = net.ReadUInt(8)
    local char = ply:GetCharacter()

    ix.job.FactionBecome(ply, factionID)

    timer.Create("ixNextFactionChange."..ply:SteamID64(), factionDelay, 1, function() end)
end)
