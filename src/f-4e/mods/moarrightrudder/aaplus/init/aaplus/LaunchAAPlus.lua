-- Launcher for the Jester A/A+. Delete the mods\init\aaplus folder to disable.
if not mod_init then mod_init = {} end

mod_init[#mod_init + 1] = function(jester)
    -- Settings from Options > Special > Jester A/A+. Runs before the mod loads, so every module sees them.
    local ok_opt, err_opt = pcall(function() require('aaplus.Options').Apply(require('aaplus.Config')) end)
    if not ok_opt then pcall(Log, '[AA+] options not applied: ' .. tostring(err_opt)) end
    local ok, Director = pcall(require, 'aaplus.Director')
    if not ok then
        pcall(Log, '[AA+] failed to load Director: ' .. tostring(Director))
        return
    end
    jester.behaviors[Director] = Director:new()
end
