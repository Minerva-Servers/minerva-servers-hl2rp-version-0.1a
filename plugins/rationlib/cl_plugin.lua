local PLUGIN = PLUGIN

if ( timer.Exists("ixRations.NextGlobalRationsClient") ) then
    return
end

timer.Create("ixRations.NextGlobalRationsClient", 3900, 0, function()
    ix.rations.globalRationsEnabled = true
    
    timer.Simple(300, function()
        ix.rations.globalRationsEnabled = false
    end)
end)

net.Receive("ixRations.UpdateClient", function(len, ply)
    local timeLeft = net.ReadUInt(12)
    
    timer.Adjust("ixRations.NextGlobalRationsClient", timeLeft, 0, function()
        ix.rations.globalRationsEnabled = true
        
        timer.Simple(300, function()
            ix.rations.globalRationsEnabled = false
        end)
    end)
end)