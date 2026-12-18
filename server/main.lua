-- /announce <message>: sends a message to all players (needs ACE permission)
RegisterCommand('announce', function(source, args)
    -- source 0 = server console, always allowed
    if source ~= 0 and not IsPlayerAceAllowed(source, Config.AcePermission) then
        TriggerClientEvent('chat:addMessage', source, { color = { 255, 80, 80 }, args = { 'Error', 'No permission.' } })
        return
    end

    local message = table.concat(args, ' ')
    if message == '' then return end

    TriggerClientEvent('template:announce', -1, message)
end, false)
