local PLUGIN = PLUGIN

PLUGIN.name = "Minerva Servers UI Rework"
PLUGIN.description = ""
PLUGIN.author = "Riggs"

ix.util.Include("cl_plugin.lua")

ix.option.Add("youTabInventory", ix.type.bool, true, {
    category = PLUGIN.name,
})
