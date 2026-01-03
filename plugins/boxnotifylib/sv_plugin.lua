util.AddNetworkString("ixBoxNotify.NewMessage")

concommand.Add("ix_boxnotify", function(ply, cmd, args)
    if ( args[1] == "" ) then
        return
    end

    net.Start("ixBoxNotify.NewMessage")
        net.WriteString(args[1])
    net.Broadcast()
end)

local PLAYER = FindMetaTable("Player")

function PLAYER:BoxNotify(message)
    net.Start("ixBoxNotify.NewMessage")
        net.WriteString(message)
    net.Send(self)
end

function ix.boxNotify.BoxNotify(message)
    net.Start("ixBoxNotify.NewMessage")
        net.WriteString(message)
    net.Broadcast()
end