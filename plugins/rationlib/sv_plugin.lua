local PLUGIN = PLUGIN

util.AddNetworkString("ixRations.UpdateClient")

function PLUGIN:SaveRationDispensers()
    local data = {}

    for _, v in ipairs(ents.FindByClass("ix_rationdispenser")) do
        data[#data + 1] = {v:GetPos(), v:GetAngles()}
    end

    ix.data.Set("rationDispensers", data)
end

function PLUGIN:LoadRationDispensers()
    for _, v in ipairs(ix.data.Get("rationDispensers") or {}) do
        local rationDispensers = ents.Create("ix_rationdispenser")

        rationDispensers:SetPos(v[1])
        rationDispensers:SetAngles(v[2])
        rationDispensers:Spawn()
    end
end

function PLUGIN:SaveData()
    self:SaveRationDispensers()
end

function PLUGIN:LoadData()
    self:LoadRationDispensers()
end

function PLUGIN:InitializedPlugins()
    if ( timer.Exists("ixRations.NextGlobalRations") ) then
        return
    end

    timer.Create("ixRations.NextGlobalRations", 3900, 0, function()
        ix.rations.globalRationsEnabled = true
        ix.rations.globalRationsClaimed = {}

        ix.boxNotify.BoxNotify("Rations are now available!")

        ix.event.PlaySoundGlobal({
            sound = "npc/overwatch/cityvoice/f_innactionisconspiracy_spkr.wav",
            volume = 0.5,
        })

        ix.event.PlaySoundGlobal({
            sound = "minerva/global/music/other/rations.mp3",
            volume = 0.5,
        })

        timer.Simple(300, function()
            ix.rations.globalRationsEnabled = false
            ix.rations.globalRationsClaimed = {}

            ix.boxNotify.BoxNotify("Rations are no longer available!")

            ix.event.PlaySoundGlobal({
                sound = "npc/overwatch/cityvoice/f_rationunitsdeduct_3_spkr.wav",
                volume = 0.5,
            })
        end)
    end)

    timer.Create("ixRations.Update", 1, 1, function()
        net.Start("ixRations.UpdateClient")
            net.WriteUInt(timer.TimeLeft("ixRations.NextGlobalRations"), 12)
        net.Broadcast()
    end)
end