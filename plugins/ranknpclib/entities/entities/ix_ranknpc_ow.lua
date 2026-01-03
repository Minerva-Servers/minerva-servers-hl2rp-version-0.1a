local PLUGIN = PLUGIN

AddCSLuaFile()

ENT.Base = "base_ai"
ENT.Type = "ai"
ENT.PrintName = "OW NPC"
ENT.Author = "Riggs"
ENT.Category = "HL2 RP"
ENT.UIName = "Overwatch Vendor"
ENT.UIDesc = "The Overwatch vendor is used to get your rank and division."

ENT.Spawnable = true
ENT.AdminOnly = true

ENT.bNoPersist = true

if ( SERVER ) then
    util.AddNetworkString("ixRankNPC.OpenMenu")
    
    function ENT:Initialize()
        self:SetModel("models/nemez/combine_soldiers/combine_soldier_h.mdl")
        self:SetHullType(HULL_HUMAN)
        self:SetHullSizeNormal()
        self:SetSolid(SOLID_BBOX)
        self:SetUseType(SIMPLE_USE)
        self:DropToFloor()
        self:Give("ix_ar2")
    end

    function ENT:Use(ply)
        if ( ply:Team() == FACTION_OW ) then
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
