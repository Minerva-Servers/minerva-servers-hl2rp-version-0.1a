local PLUGIN = PLUGIN

ix.relations.rebelNPCs = {
    ["npc_citizen"] = true,
    ["npc_vortigaunt"] = true,
}

ix.relations.combineNPCs = {
    ["npc_cscanner"] = true,
    ["npc_stalker"] = true,
    ["npc_clawscanner"] = true,
    ["npc_turret_floor"] = true,
    ["npc_combine_camera"] = true,
    ["npc_turret_ceiling"] = true,
    ["npc_metropolice"] = true,
    ["npc_combine_s"] = true,
    ["npc_manhack"] = true,
    ["npc_rollermine"] = true,
    ["npc_strider"] = true,
    ["npc_hunter"] = true,
    ["npc_stalker"] = true,
    ["ix_ranknpc_cp"] = true,
    ["ix_ranknpc_ow"] = true,
}

function ix.relations.UpdateRelationShip(ent)
    for k, v in pairs(player.GetAll()) do
        if ( v:IsCombine() or v:IsAdministrator() ) then
            if ( ix.relations.combineNPCs[ent:GetClass()] and not v:GetCharacter():GetDefunct() ) then
                ent:AddEntityRelationship(v, D_LI, 99)
            elseif ( ix.relations.rebelNPCs[ent:GetClass()] ) then
                ent:AddEntityRelationship(v, D_HT, 99)
            end
        else
            if ( ix.relations.combineNPCs[ent:GetClass()] ) then
                ent:AddEntityRelationship(v, D_HT, 99)
            elseif ( ix.relations.rebelNPCs[ent:GetClass()] ) then
                ent:AddEntityRelationship(v, D_LI, 99)
            end
        end
    end
end

local npcHealthValues = {
    ["npc_antlionguard"] = 1000,
    ["npc_antlion"] = 200,
    ["npc_hunter"] = 400,
    ["npc_combine_s"] = 200,
    ["npc_citizen"] = 100,
}
function PLUGIN:PlayerSpawnedNPC(ply, ent)
    ent:SetKeyValue("spawnflags", "16384")
    ent:SetKeyValue("spawnflags", "2097152")
    ent:SetKeyValue("spawnflags", "8192") -- dont drop weapons

    if ( ent.SetCurrentWeaponProficiency ) then
        ent:SetCurrentWeaponProficiency(WEAPON_PROFICIENCY_PERFECT)
    end

    if ( npcHealthValues[ent:GetClass()] ) then
        ent:SetHealth(npcHealthValues[ent:GetClass()])
    end
end

function PLUGIN:Think()
    for k, v in pairs(ents.GetAll()) do
        if not ( v:IsNPC() or ix.relations.rebelNPCs[v:GetClass()] or ix.relations.combineNPCs[v:GetClass()] ) then
            continue
        end

        ix.relations.UpdateRelationShip(v)
    end
end