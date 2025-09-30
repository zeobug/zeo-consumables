
local function UseItem(item, data)
    TriggerCallBack('zeo-consumables:ConsumedItem', function(result)
        if not result then return end
        if data.onUse ~= nil then 
            data.onUse()
        end
    end, item, data)
end

RegisterNetEvent('zeo-consumables:UseItem', function(item, data)     
    if ProgressBar(data.progressBar) then     
        UseItem(item, data)
    else 
        print('cancaled consuming')
    end
end)