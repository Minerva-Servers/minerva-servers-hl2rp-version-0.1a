local PLUGIN = PLUGIN

util.AddNetworkString("ixCombineTerminalOpen")
util.AddNetworkString("ixCombineTerminalSync")
util.AddNetworkString("ixCombineTerminalMarkBOL")
util.AddNetworkString("ixCombineTerminalMarkDefunct")
util.AddNetworkString("ixCombineTerminalMarkInformant")
util.AddNetworkString("ixCombineTerminalUnmarkInformant")

net.Receive("ixCombineTerminalMarkBOL", function(len, ply)
    if not ( ply:IsCombine() and ply:IsCombineCommand() ) then
        return
    end

    local target = net.ReadEntity()
    local reason = net.ReadString()

    target:GetCharacter():SetBol(true)
    target:GetCharacter():SetBolReason(reason)

    ply:Notify("Successfully marked "..target:Nick().." as a BOL.")
end)

net.Receive("ixCombineTerminalMarkDefunct", function(len, ply)
    if not ( ply:IsCombine() and ply:IsCombineCommand() ) then
        return
    end

    local target = net.ReadEntity()

    target:GetCharacter():SetDefunct(true)

    ply:Notify("Successfully marked "..target:Nick().." as Defunct.")
end)

net.Receive("ixCombineTerminalMarkInformant", function(len, ply)
    if not ( ply:IsCombine() and ply:IsCombineCommand() ) then
        return
    end

    local target = net.ReadEntity()

    target:GetCharacter():SetInformant(true)

    ply:Notify("Successfully marked "..target:Nick().." as an Informant.")
end)

net.Receive("ixCombineTerminalUnmarkInformant", function(len, ply)
    if not ( ply:IsCombine() and ply:IsCombineCommand() ) then
        return
    end

    local target = net.ReadEntity()

    target:GetCharacter():SetInformant(false)

    ply:Notify("Successfully unmarked "..target:Nick().." from Informant.")
end)

function ix.combine.bslindex.Sync()
    ix.combine.bslindex.list = {}
    for k, v in pairs(file.Find("helix/"..Schema.folder.."/bslindex/steamids/*", "DATA")) do
        local steamid64 = string.Replace(v, ".txt", "")
        for k2, v2 in pairs(file.Find("helix/"..Schema.folder.."/bslindex/"..steamid64.."/dates/*", "DATA")) do
            ix.combine.bslindex.list[#ix.combine.bslindex.list + 1] = ix.data.Get("bslindex/"..steamid64.."/dates/"..k2, 0, false, true)
        end
    end
    
    net.Start("ixCombineTerminalSync")
        net.WriteTable(ix.combine.bslindex.list)
    net.Broadcast()
end

ix.combine.bslindex.Sync()

function PLUGIN:PlayerSpawn(ply)
    ply.deathCount = ix.data.Get("bslindex/"..ply:SteamID64().."/count", 0, false, true)

    ix.combine.bslindex.Sync()
end

function PLUGIN:DoPlayerDeath(ply, attacker)
    if not ( ply:IsCombine() ) then
        ply:GetCharacter():SetBol(false)
        ply:GetCharacter():SetBolReason(nil)
        ply:GetCharacter():SetDefunct(false)
        ply:GetCharacter():SetInformant(false)
        return
    end

    ply.deathCount = ply.deathCount + 1

    local steamid64 = ply:SteamID64()
    local timeStamp = os.time()
    local timeString = os.date("%H:%M:%S - %d/%m/%Y", timeStamp)
    local info = {
        name = ply:Nick(),
        faction = team.GetName(ply:Team()),
        date = timeString,
    }

    file.CreateDir("helix/"..Schema.folder.."/bslindex")
    file.CreateDir("helix/"..Schema.folder.."/bslindex/steamids")
    file.CreateDir("helix/"..Schema.folder.."/bslindex/"..steamid64)
    file.CreateDir("helix/"..Schema.folder.."/bslindex/"..steamid64.."/dates")

    ix.data.Set("bslindex/steamids/"..steamid64, steamid64, false, true)
    ix.data.Set("bslindex/"..steamid64.."/count", ply.deathCount, false, true)
    ix.data.Set("bslindex/"..steamid64.."/dates/"..ply.deathCount, info, false, true)

    ix.combine.bslindex.Sync()
end