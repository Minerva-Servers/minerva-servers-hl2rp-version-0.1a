local PLUGIN = PLUGIN

PLUGIN.name = "Minerva Servers Combine Hud"
PLUGIN.description = ""
PLUGIN.author = "Riggs"

ix.blacklistedWords = ix.blacklistedWords or {}
ix.blacklistedWords.config = {
    "fag",
    "nigg",
}

if ( CLIENT ) then
    return
end

function PLUGIN:PrePlayerMessageSend(ply, chatType, text)
    for k, v in pairs(ix.blacklistedWords.config) do
        if ( string.find(string.upper(text), string.upper(v)) ) then
            for k2, v2 in pairs(player.GetAll()) do
                if not ( v2:IsAdmin() ) then
                    continue
                end

                ix.log.AddRaw("Blacklisted word found from user '"..ply:SteamName().."', with the word '"..tostring(v).."' with the message being '"..text.."'. Prevented from sending!")
            end
            
            return false
        end
    end
end
