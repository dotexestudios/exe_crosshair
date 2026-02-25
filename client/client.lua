local hasWeapon = false
local threadRunning = false

local function reticleLoop()
    if threadRunning then return end
    threadRunning = true
    while hasWeapon do
        Wait(0)
        HideHudComponentThisFrame(14)
        if IsAimCamActive() or IsAimCamThirdPersonActive() then
            SendNUIMessage({display = "crosshairShow"})
        else
            SendNUIMessage({display = "crosshairHide"})
        end
    end

    threadRunning = false
    SendNUIMessage({display = "crosshairHide"})
end

AddEventHandler('ox_inventory:currentWeapon', function(weapon)
    if weapon then
        hasWeapon = true
        CreateThread(reticleLoop)
    else
        hasWeapon = false
    end
end)
