-- sudo-lib/client.lua - Simple clipboard utility for FiveM (copytext)
local function copytext(text)
    SendNUIMessage({
        type = 'copyToClipboard',
        text = text
    })
end

exports('copytext', copytext)
