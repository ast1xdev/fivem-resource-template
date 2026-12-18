-- /coords: prints your position as vector4 (handy for config files)
RegisterCommand('coords', function()
    local ped = PlayerPedId()
    local c = GetEntityCoords(ped)
    local h = GetEntityHeading(ped)
    local text = ('vector4(%.2f, %.2f, %.2f, %.2f)'):format(c.x, c.y, c.z, h)

    print(text)
    TriggerEvent('chat:addMessage', { color = { 120, 200, 255 }, args = { 'Coords', text } })
end, false)

-- Receives announcements from the server
RegisterNetEvent('template:announce', function(message)
    TriggerEvent('chat:addMessage', {
        color = Config.AnnounceColor,
        multiline = true,
        args = { 'Announcement', message },
    })
end)
