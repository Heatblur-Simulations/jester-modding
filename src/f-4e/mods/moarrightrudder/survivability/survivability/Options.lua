-- Settings from the DCS Special options page (Options > Special > Jester Survivability).
-- Reads Saved Games\<DCS folder>\Config\options.lua, where DCS stores the page, and writes each value over the
-- matching Config entry. A missing file, a missing page or a missing value leaves the Config.lua value alone.
-- Apply runs at every spawn from the launcher in mods\init. It remembers each Config value from Config.lua, so
-- a setting taken off the page goes back to the Config.lua value.
local Options = {}

local NAME_ID = "JesterSurvivability"

-- One row per setting on the page. path = where the value lives in Config. combo values map the stored index to the Config value.
local MAP = {
    { id = "countermeasures", kind = "check", path = { "COUNTERMEASURES" } },
    { id = "ale40Setup", kind = "check", path = { "ALE40_SETUP" } },
    { id = "missileVision", kind = 'combo', path = { "MISSILE_VISION" }, values = { [0] = "plume", [1] = "off" } },
    { id = "feedEnabled", kind = "check", path = { "FEED", "enabled" } },
    { id = "rwrWarn", kind = "check", path = { "RWR", "warn" } },
    { id = "flareCount", kind = "slider", path = { "PROGRAMS", "flare", "count" } },
    { id = "chaffCount", kind = "slider", path = { "PROGRAMS", "chaff", "count" } },
    { id = "bothCount", kind = "slider", path = { "PROGRAMS", "both", "count" } },
    { id = "ale40ChaffBurstCount", kind = 'combo', path = { "ALE40_PANEL", "chaff_burst_count" }, values = { [0] = 1, [1] = 2, [2] = 3, [3] = 4, [4] = 6, [5] = 8 } },
    { id = "ale40ChaffBurstInterval", kind = 'combo', path = { "ALE40_PANEL", "chaff_burst_interval" }, values = { [0] = 0.1, [1] = 0.2, [2] = 0.3, [3] = 0.4 } },
    { id = "ale40ChaffSalvoCount", kind = 'combo', path = { "ALE40_PANEL", "chaff_salvo_count" }, values = { [0] = 1, [1] = 2, [2] = 4, [3] = 8, [4] = "C" } },
    { id = "ale40ChaffSalvoInterval", kind = 'combo', path = { "ALE40_PANEL", "chaff_salvo_interval" }, values = { [0] = 1, [1] = 2, [2] = 3, [3] = 4, [4] = 5, [5] = 8, [6] = "R" } },
    { id = "ale40FlareBurstCount", kind = 'combo', path = { "ALE40_PANEL", "flare_burst_count" }, values = { [0] = 1, [1] = 2, [2] = 4, [3] = 8, [4] = "C" } },
    { id = "ale40FlareBurstInterval", kind = 'combo', path = { "ALE40_PANEL", "flare_burst_interval" }, values = { [0] = 3, [1] = 4, [2] = 6, [3] = 8, [4] = 10 } },
    { id = "chaffOnlyLongRadar", kind = "check", path = { "AIR", "chaff_only_long_radar" } },
    { id = "logToFile", kind = "check", path = { "LOG_TO_FILE" } },
}

local defaults = nil

local function say(msg)
    pcall(Log, '[SURV] options: ' .. msg)
end

local function getp(t, path)
    for i = 1, #path do
        if type(t) ~= 'table' then return nil end
        t = t[path[i]]
    end
    return t
end

local function setp(t, path, v)
    for i = 1, #path - 1 do
        if type(t[path[i]]) ~= 'table' then t[path[i]] = {} end
        t = t[path[i]]
    end
    t[path[#path]] = v
end

-- The DCS folders to try, the one the mod's own paths use first.
local function folders(Config)
    local list, seen = {}, {}
    local function add(f)
        if f and f ~= '' and not seen[f] then seen[f] = true; list[#list + 1] = f end
    end
    add(Config.DCS_SAVED_FOLDER)
    for _, p in ipairs({ Config.PAYLOAD_FEED, Config.AWACS_FILE, getp(Config, { 'FEED', 'path' }) }) do
        if type(p) == 'string' then add(p:match('\\([^\\]+)\\Logs\\')) end
    end
    add('DCS.openbeta')
    add('DCS')
    return list
end

local function load_options(path)
    local f = io.open(path, 'rb')
    if not f then return nil end
    local text = f:read('*a')
    f:close()
    if not text then return nil end
    local chunk = loadstring(text, '=options')
    if not chunk then return nil end
    local env = {}
    setfenv(chunk, env)
    if not pcall(chunk) then return nil end
    local opts = env.options
    if type(opts) ~= 'table' or type(opts.plugins) ~= 'table' then return nil end
    return opts.plugins[NAME_ID], path
end

function Options.Apply(Config)
    if type(Config) ~= 'table' then return 0 end
    if not defaults then
        defaults = {}
        for _, m in ipairs(MAP) do defaults[m.id] = getp(Config, m.path) end
    end
    local saved_games = Config.SAVED_GAMES
    if type(saved_games) ~= 'string' and type(Config.LOG_PATH) == 'string' then
        saved_games = Config.LOG_PATH:match('^(.*)\\DCS_F4E\\')   -- no SAVED_GAMES entry: take it from the log path
    end
    local page, where
    if type(saved_games) == 'string' then
        for _, f in ipairs(folders(Config)) do
            local path = saved_games .. '\\' .. f .. '\\Config\\options.lua'
            local ok, p = pcall(load_options, path)
            if ok and p then page, where = p, path; break end
        end
    end
    local n = 0
    for _, m in ipairs(MAP) do
        local v = page and page[m.id]
        local out = defaults[m.id]
        if v ~= nil then
            if m.kind == 'check' then
                if type(v) == 'boolean' then out = v end
            elseif m.kind == 'slider' then
                if type(v) == 'number' then out = v end
            else
                local mapped = m.values[v]
                if mapped ~= nil then out = mapped end
            end
        end
        if out ~= getp(Config, m.path) then
            setp(Config, m.path, out)
            n = n + 1
        end
    end
    if page then
        say('read ' .. where .. ', changed ' .. n .. ' setting(s) from Config.lua')
    end
    return n
end

return Options
