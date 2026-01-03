local PLUGIN = PLUGIN

PLUGIN.name = "Minerva Servers Combine Library"
PLUGIN.description = ""
PLUGIN.author = "Riggs"

ix.combine = ix.combine or {}
ix.combine.terminal = ix.combine.terminal or {}
ix.combine.bslindex = ix.combine.bslindex or {}
ix.combine.bslindex.list = ix.combine.bslindex.list or {}

ix.util.Include("cl_plugin.lua")
ix.util.Include("sv_plugin.lua")

ix.char.RegisterVar("bol", {
    default = false,
    bNoDisplay = true,
    field = "bol",
    fieldType = ix.type.bool,
})

ix.char.RegisterVar("bolReason", {
    default = false,
    bNoDisplay = true,
    field = "bolReason",
    fieldType = ix.type.text,
})

ix.char.RegisterVar("defunct", {
    default = false,
    bNoDisplay = true,
    field = "defunct",
    fieldType = ix.type.bool,
})

ix.char.RegisterVar("informant", {
    default = false,
    bNoDisplay = true,
    field = "informant",
    fieldType = ix.type.bool,
})

ix.command.Add("RemoveBOL", {
    description = "",
    adminOnly = true,
    arguments = {
        ix.type.character,
    },
    OnRun = function(self, ply, target)
        if ( target ) then
            target:SetBol(false)
            target:SetBolReason(nil)

            ply:Notify("Successfully removed BOL status.")
        end
    end,
})
