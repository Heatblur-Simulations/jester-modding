-- Live pod debug messages. Jester writes one line to Logs\pavedebug.txt each time he does something with the Pave Spike
-- ("Debug: JPod Zoom In", "Debug: Holding Track T-90 ...", "Debug: Search for Targets 9 s" ...). The hook
-- Scripts\Hooks\PaveDebugHook.lua picks the line up within a frame and shows it as an on-screen DCS message.
-- Line format: DBG <seq> <mission time> <seconds to show> <text>
-- Say    = an event, shown at once (the same text again within 1.5 s is dropped).
-- Status = a repeating status (hold, countdown); shown only when no event has been shown in the last 2.5 s and at most once a second,
--          so events are never buried by the status line.
-- Config.PAVE_DEBUG = false switches the Debug: lines off (Say and Status); Notice and NoticeStatus are the player messages.
local Config = require('agplus.Config')
local Util = require('agplus.Util')

local D = {}
local FILE = (Config.PAYLOAD_FEED or ''):gsub('agplus_payload%.txt$', 'pavedebug.txt')
local seq, last_text, last_t, last_event_t, last_status_t = 0, nil, -100, -100, -100

local function put(text, dur, plain)
    local ok = pcall(function()
        seq = seq + 1
        local f = io.open(FILE, 'w')
        if f then
            f:write(string.format('DBG %d %.2f %.1f %s%s\n', seq, Util.Now(), dur, plain and '' or 'Debug: ', (tostring(text):gsub('[\r\n]', ' '))))
            f:close()
        end
    end)
    return ok
end

function D.Enabled() return Config.PAVE_DEBUG ~= false end

-- Text messages (Config.PAVE_TEXT): 'all' shows every message, 'nonspoken' (the default) hides the messages of events that Jester also
-- says aloud, 'off' hides every message except failure reasons, prompts, menus and the messages of INS Update and WRCS.
-- Notice(text, dur, kind): kind 'spoken' = Jester says the event aloud, 'keep' = always shown, nil = any other message.
local function text_shown(kind, text)
    if kind == 'keep' or tostring(text):sub(1, 5) == 'MENU|' then return true end
    local m = Config.PAVE_TEXT
    if m == 'all' then return true end
    if m == 'off' then return false end
    return kind ~= 'spoken'
end

-- Jester's spoken calls (phrases of the Lantirn voice folder). The same phrase twice within 1 s is dropped.
local voice_t = {}
function D.Voice(phrase)
    if not phrase then return end
    local now = Util.Now()
    if voice_t[phrase] and now - voice_t[phrase] < 1.0 then return end
    voice_t[phrase] = now
    pcall(function() require('agplus.Log').Info('voice: %s', phrase) end)
    pcall(function()
        local Task = require('base.Task')
        GetJester():AddTask(Task:new():Say(phrase))
    end)
end

-- Player messages (Oct 19 2026): shown with no "Debug:" prefix and whether or not PAVE_DEBUG is on, so the player always sees
-- that the search is finding something. Config.PAVE_SEARCH_MESSAGES = false switches them off.
-- Notice = an event, shown at once. NoticeStatus = a repeating line (the running count), at most once a second.
local last_notice_t, last_notice_status_t = -100, -100
function D.Notice(text, dur, kind)
    if Config.PAVE_SEARCH_MESSAGES == false then return end
    if not text_shown(kind, text) then return end
    last_notice_t = Util.Now()
    put(text, dur or 4, true)
end

function D.Keep(text, dur) return D.Notice(text, dur, 'keep') end
function D.Spoken(text, dur) return D.Notice(text, dur, 'spoken') end

function D.NoticeStatus(text)
    if Config.PAVE_SEARCH_MESSAGES == false then return end
    if not text_shown(nil, text) then return end
    local now = Util.Now()
    if now - last_notice_status_t < 1.0 or now - last_notice_t < 2.5 then return end
    last_notice_status_t = now
    put(text, 2.0, true)
end

function D.Say(text, dur)
    if Config.PAVE_DEBUG == false then return end
    local now = Util.Now()
    if text == last_text and now - last_t < 1.5 then return end
    last_text, last_t, last_event_t = text, now, now
    put(text, dur or 2.5)
end

function D.Status(text)
    if Config.PAVE_DEBUG == false then return end
    local now = Util.Now()
    if now - last_event_t < 2.5 or now - last_status_t < 1.0 then return end
    last_text, last_t, last_status_t = text, now, now
    put(text, 2.0)
end

return D
