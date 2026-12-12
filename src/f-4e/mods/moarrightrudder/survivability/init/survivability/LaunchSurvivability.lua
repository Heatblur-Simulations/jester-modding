-- Launcher for the Jester Survivability. Delete the mods\init\survivability folder to disable it.
if not mod_init then mod_init = {} end

mod_init[#mod_init + 1] = function(jester)
    -- Settings from Options > Special > Jester Survivability. Runs before the mod loads, so every module sees them.
    local ok_opt, err_opt = pcall(function() require('survivability.Options').Apply(require('survivability.Config')) end)
    if not ok_opt then pcall(Log, '[SURV] options not applied: ' .. tostring(err_opt)) end
    local ok, err = pcall(function() require('survivability.Suite').Install(jester) end)
    if not ok then pcall(Log, '[SURV] failed to load: ' .. tostring(err)) end
end
