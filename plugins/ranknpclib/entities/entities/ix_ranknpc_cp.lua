local PLUGIN = PLUGIN

AddCSLuaFile()

ENT.Base = "base_ai"
ENT.Type = "ai"
ENT.PrintName = "CP NPC"
ENT.Author = "Riggs"
ENT.Category = "HL2 RP"
ENT.UIName = "Civil Protection Vendor"
ENT.UIDesc = "The Civil Protection vendor is used to get your rank and division."

ENT.Spawnable = true
ENT.AdminOnly = true

ENT.bNoPersist = true

if ( SERVER ) then
    util.AddNetworkString("ixRankNPC.OpenMenu")
    
    function ENT:Initialize()
        self:SetModel("models/cfe_ragdoll/cfe_male_ragdoll/cfe_male_01_ragdoll.mdl")
        self:SetHullType(HULL_HUMAN)
        self:SetHullSizeNormal()
        self:SetSolid(SOLID_BBOX)
        self:SetUseType(SIMPLE_USE)
        self:DropToFloor()
        self:Give("ix_mp7")
    end

    function ENT:Use(ply)
        if ( ply:Team() == FACTION_CP ) then
            net.Start("ixRankNPC.OpenMenu")
            net.Send(ply)
        end
    end

    function ENT:Think()
        local weapon = self:GetActiveWeapon()

        if ( IsValid(weapon) ) then
            weapon:SetClip1(1000)
            weapon:SetNextPrimaryFire(CurTime() + 0.01)
        end
    end
end
