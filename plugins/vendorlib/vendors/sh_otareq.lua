local VENDOR = {}

VENDOR.UniqueID = "otareq"
VENDOR.Name = "Overwatch Requisition Supply Officer"
VENDOR.Desc = "Can supply Overwatch units with equipment."

VENDOR.Model = "models/nemez/combine_soldiers/combine_soldier_elite_h.mdl"
VENDOR.Skin = 1
VENDOR.Gender = "cp" -- male, female, cp
VENDOR.Talk = true

VENDOR.Sell = {
    ["healthkit"] = {
        Restricted = true,
        Max = 1,
        Cooldown = 300,
    },
    ["healthvial"] = {
        Restricted = true,
        Max = 1,
    },
    ["ziptie"] = {
        Restricted = true,
        Max = 4,
    },
    ["ammo_smg"] = {
        Desc = "Soldier OWS & Medic only",
        Restricted = true,
        Max = 6,
        CanBuy = function(ply)
            return ( ply:GetTeamClass() == CLASS_OW_SOLDIER and ply:GetTeamRank() == RANK_OW_OWS ) or ply:GetTeamClass() == CLASS_OW_MEDICAL
        end,
    },
    ["ammo_buckshot"] = {
        Desc = "Shotgunner & Medic only",
        Restricted = true,
        Max = 3,
        CanBuy = function(ply)
            return ply:GetTeamClass() == CLASS_OW_SHOTGUNNER or ply:GetCharacter():GetInventory():HasItem("wep_spas12")
        end,
    },
    ["ammo_pulse"] = {
        Desc = "EOW+ only",
        Restricted = true,
        Max = 6,
        CanBuy = function(ply)
            return ( ply:GetTeamClass() == CLASS_OW_SOLDIER or ply:GetTeamClass() == CLASS_OW_SUPER or ply:GetTeamClass() == CLASS_OW_COMMANDER ) and ply:GetTeamRank() >= RANK_OW_EOW
        end,
    },
    ["box_smg"] = {
        Desc = "Supplier only",
        Max = 2,
        Cooldown = 180,
        CanBuy = function(ply)
            return ( ply:GetTeamClass() == CLASS_OW_SUPPLIER )
        end,
    },
    ["box_buckshot"] = {
        Desc = "Supplier only",
        Max = 2,
        Cooldown = 180,
        CanBuy = function(ply)
            return ( ply:GetTeamClass() == CLASS_OW_SUPPLIER )
        end,
    },
    ["box_pulse"] = {
        Desc = "Supplier only",
        Max = 2,
        Cooldown = 180,
        CanBuy = function(ply)
            return ( ply:GetTeamClass() == CLASS_OW_SUPPLIER )
        end,
    },
    ["wep_spas12"] = {
        Desc = "Super & Supplier only",
        Restricted = true,
        Max = 1,
        CanBuy = function(ply)
            return ply:GetTeamClass() == CLASS_OW_SUPPLIER or ply:GetTeamClass() == CLASS_OW_SUPER
        end,
    },
}

VENDOR.Buy = {}

function VENDOR:CanUse(ply)
    return ply:IsOW()
end

function VENDOR:OnItemPurchased(class, ply)
    if ( class == "wep_spas12" and ply:GetCharacter():GetInventory():HasItem("wep_ar2") ) then
        ply:GetCharacter():GetInventory():HasItem("wep_ar2"):Remove()
    end

    if ( class == "wep_spas12" and ply:GetCharacter():GetInventory():HasItem("wep_mp7") ) then
        ply:GetCharacter():GetInventory():HasItem("wep_mp7"):Remove()
    end
end

function VENDOR:Initialize()
    self:Give("ix_ar2")
end

ix.vendor.RegisterVendor(VENDOR)
