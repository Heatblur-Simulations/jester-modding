-- ALE-40 setup wheel item (moved into the Jester Survivability). Called from Suite.Install(jester).
require('base.Interactions')
local Class = require('base.Class')
local Behavior = require('base.Behavior')
local Config = require 'survivability.Config'

local ALE40Behavior = Class(Behavior)

function ALE40Behavior:Constructor()
    Behavior.Constructor(self)
    self.current_cockpit = nil
    self.menu_settle_ticks = 0
end

local ale40_item = Wheel.Item:new({
    name = "Setup ALE-40", 
    action = "force_ale40_setup",
    reaction = Wheel.Reaction.CLOSE -- Closes the Jester wheel when clicked
})

local function register_ale40_wheel_menu()
    pcall(function()
        Wheel.RemoveItem("Setup ALE-40", {"Systems"})
    end)
    pcall(function()
        Wheel.AddItem(ale40_item, {"Systems"})
    end)
    Log("Jester ALE-40: Wheel menu registered")
end

-- Knob positions (script values, 0 to 1) for each panel setting, in the order printed on the knob.
local KNOBS = {
    chaff_burst_count    = { 3014, 6,    { {1, 0}, {2, 0.2}, {3, 0.4}, {4, 0.6}, {6, 0.8}, {8, 1} } },
    chaff_burst_interval = { 3015, 0.4,  { {0.1, 0}, {0.2, 1 / 3}, {0.3, 2 / 3}, {0.4, 1} } },
    chaff_salvo_count    = { 3016, 1,    { {1, 0}, {2, 0.25}, {4, 0.5}, {8, 0.75}, {'C', 1} } },
    chaff_salvo_interval = { 3017, 1,    { {1, 0}, {2, 1 / 6}, {3, 1 / 3}, {4, 0.5}, {5, 2 / 3}, {8, 5 / 6}, {'R', 1} } },
    flare_burst_count    = { 3018, 1,    { {1, 0}, {2, 0.25}, {4, 0.5}, {8, 0.75}, {'C', 1} } },
    flare_burst_interval = { 3019, 3,    { {3, 0}, {4, 0.25}, {6, 0.5}, {8, 0.75}, {10, 1} } },
}

local function knob_position(key)
    local k = KNOBS[key]
    local panel = Config.ALE40_PANEL
    local want = type(panel) == 'table' and panel[key] or nil
    for pass = 1, 2 do
        for _, e in ipairs(k[3]) do
            local v = e[1]
            if (type(v) == 'number' and type(want) == 'number' and math.abs(v - want) < 1e-6) or v == want then
                return e[2]
            end
        end
        want = k[2]   -- not a value on the knob: use the default
    end
    return 0
end

-- Listen custom action triggered by the Wheel menu
local function ale40_handler(task)
    
    -- 1. Flip switches 
    
    -- The knob settings come from Config.ALE40_PANEL (Options > Special). Default: 6 chaff bundles every 0.4 seconds giving 2.4 seconds total. Pilot is responsible for flares, Jester is responsible for chaff.
    -- Pilot can retake control of the chaff by setting the Dispense Program switch to Normal (Note: Flares will only be available when the Dispense Program switch is set to Flares)

    -- (Cockpit Value / Script Value)

    ClickRaw(5, 3014, knob_position('chaff_burst_count'))     -- Chaff Burst Count: 1, 2, 3, 4, 6, 8 - default 6
    ClickRaw(5, 3015, knob_position('chaff_burst_interval'))  -- Chaff Burst Interval: 0.1, 0.2, 0.3, 0.4 s - default 0.4

    ClickRaw(5, 3016, knob_position('chaff_salvo_count'))     -- Chaff Salvo Count: 1, 2, 4, 8, C - default 1
    ClickRaw(5, 3017, knob_position('chaff_salvo_interval'))  -- Chaff Salvo Interval: 1, 2, 3, 4, 5, 8 s, R - default 1

    ClickRaw(5, 3018, knob_position('flare_burst_count'))     -- Flare Burst Count: 1, 2, 4, 8, C - default 1
    ClickRaw(5, 3019, knob_position('flare_burst_interval'))  -- Flare Burst Interval: 3, 4, 6, 8, 10 s - default 3

    ClickRaw(5, 3001, 1)   -- Dispense Program: Flares
    ClickRaw(5, 3021, 0)   -- WSO Seat Flare Mode: OFF
    
    -- 2. Tell Jester he's responsible for dispensing countermeasures
    local jester = GetJester()
    if jester and jester.memory then
        jester.memory:SetJesterCountermeasuresDispensingAllowed(true)
    end
    
    -- 3. Have Jester verbally acknowledge the command
    task:Roger()
end

function ALE40Behavior:Tick()
    local cockpit = nil
    pcall(function()
        local jester = GetJester()
        if jester then
            cockpit = jester:GetCockpit()
        end
    end)

    if not cockpit then
        self.current_cockpit = nil
        self.menu_settle_ticks = 0
        return
    end

    -- Detect initial spawn or respawn into a new cockpit
    if self.current_cockpit ~= cockpit then
        self.current_cockpit = cockpit
        self.menu_settle_ticks = 25
        register_ale40_wheel_menu()
    end

    if self.menu_settle_ticks > 0 then
        self.menu_settle_ticks = self.menu_settle_ticks - 1
        if self.menu_settle_ticks == 0 then
            register_ale40_wheel_menu()
        end
    end
end

local ALE40 = {}

local listening = false

function ALE40.Install(jester)
    if not listening then
        listening = true
        ListenTo("force_ale40_setup", "ALE40_Setup_Handler", ale40_handler)
    end
    jester.behaviors[ALE40Behavior] = ALE40Behavior:new()
end

return ALE40
