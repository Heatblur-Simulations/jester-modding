-- Launcher for Jester A/G+. Delete the mods\init\agplus folder to disable it.
if not mod_init then mod_init = {} end

mod_init[#mod_init + 1] = function(jester)
    -- Settings from Options > Special > Jester A/G+. Runs before the mod loads, so every module sees them.
    local ok_opt, err_opt = pcall(function() require('agplus.Options').Apply(require('agplus.Config')) end)
    if not ok_opt then pcall(Log, '[AG+] options not applied: ' .. tostring(err_opt)) end
    local ok, err = pcall(function() require('agplus.Suite').Install(jester) end)
    if not ok then pcall(Log, '[AG+] failed to load: ' .. tostring(err)) end
end
