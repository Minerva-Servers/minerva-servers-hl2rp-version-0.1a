local VENDOR = {}

VENDOR.UniqueID = "medical"
VENDOR.Name = "CWU Medical Supplier"
VENDOR.Desc = "Can sell medical supplies to the CWU."

VENDOR.Model = "models/hl2rp/male_08.mdl"
VENDOR.Skin = 2
VENDOR.Bodygroups = {
    ["Torso"] = 13,
    ["Legs"] = 2,
    ["Glasses"] = 1,
    ["Badge"] = 1,
}
VENDOR.Gender = "male" -- male, female, cp
VENDOR.Talk = true

VENDOR.Sell = {
    ["healthkit"] = {
        Cost = 40,
        Max = 3,
        Restricted = true
    },
}

function VENDOR:CanUse(ply)
    return ply:Team() == FACTION_CWU and ply:GetTeamClass() == CLASS_OW_MEDICAL
end

ix.vendor.RegisterVendor(VENDOR)