--[[
    Xius Debug — Core
    Namespace, defaults, saved variables, slash commands, and shared helpers.
    Forever 16001 / Retail API. Lua 5.1 safe (namespace tables keep file-scope locals low).
]]

local addonName, ns = ...

-- XiusCore is a hard dependency (## Dependencies: XiusCore). If it is somehow absent,
-- stay completely inert: no error grabber, no viewer, no settings window.
ns.CORE_REQUIRED_MSG = "Xius Debug requires Xius Core to be enabled."
if not _G.XiusCore then
    ns.coreMissing = true
    local function CoreMissing()
        if DEFAULT_CHAT_FRAME and DEFAULT_CHAT_FRAME.AddMessage then
            DEFAULT_CHAT_FRAME:AddMessage(ns.CORE_REQUIRED_MSG)
        end
    end
    SlashCmdList.XIUSDEBUG = CoreMissing
    SLASH_XIUSDEBUG1 = "/xbug"
    SLASH_XIUSDEBUG2 = "/xdebug"
    SLASH_XIUSDEBUG3 = "/xiusdebug"
    SlashCmdList.XIUSBUGSACK = CoreMissing
    SLASH_XIUSBUGSACK1 = "/bugsack"
    return
end

ns.State = ns.State or {}
ns.UI = ns.UI or {}
ns.Const = ns.Const or {}
ns.Fn = ns.Fn or {}

local State = ns.State
local Const = ns.Const
local Fn = ns.Fn
local UI = ns.UI

Const.ADDON = addonName
Const.TITLE = "Xius Debug"
Const.VERSION = "1.1.1"
Const.DB_VERSION = 2
-- Cap stored history so XiusDebugDB never bloats reload times.
Const.MAX_ERRORS = 50
Const.WHITE = "Interface\\Buttons\\WHITE8X8"

--[[
    Taint / tooltip policy (Forever 16001):
    - Never call SetAttribute on protected Blizzard frames (especially in combat).
    - Never register TooltipDataProcessor (no tooltip post-call loops).
    - Never SetHyperlink / SetBagItem / C_TooltipInfo from this addon.
    - Own frames only: StartMoving / UIPanel buttons / GameTooltip owner tips.
]]
Const.GOLD = { 1, 209 / 255, 0, 1 }
Const.CRIMSON = { 196 / 255, 30 / 255, 58 / 255, 1 }
Const.CYAN = { 0, 204 / 255, 1, 1 }
Const.SILVER = { 0.72, 0.74, 0.78, 1 }
Const.OFFWHITE = { 0.92, 0.92, 0.90, 1 }
Const.WINDOW_BG = { 18 / 255, 18 / 255, 20 / 255, 0.96 }
Const.ALERT_SOUND = 8959 -- SOUNDKIT.RAID_WARNING

-- Known Xius suite folder names for the "Xius Suite Only" filter.
Const.XIUS_SUITE = {
    XiusCore = true,
    XiusDebug = true,
    XiusItsDead = true,
    XiusGearSet = true,
    XiusInstances = true,
    XiusXPRepTracker = true,
    XiusThreatMeter = true,
    XiusMaxGraphics = true,
    XiusMarksBar = true,
    XiusKillStreak = true,
    XiusLayer = true,
    XiusSpellUpgrade = true,
}

Const.ERROR_TYPES = {
    lua = { id = "lua", label = "LUA ERROR", color = "|cffff6b6b" },
    secret = { id = "secret", label = "SECRET VALUE", color = "|cffc48cff" },
    taint = { id = "taint", label = "TAINT / BLOCKED", color = "|cffffb347" },
    overflow = { id = "overflow", label = "STACK OVERFLOW", color = "|cffff3355" },
}

Const.DEFAULTS = {
    dbVersion = 2,
    suppressBlizzard = true,
    captureTaint = true,
    chatNotify = true,
    playSound = false,
    autoOpen = false,
    showMinimap = false,
    filterMode = "all", -- "all" | "xius"
    showLocals = true,
    fontSize = "GameFontHighlight",
    point = { "CENTER", "CENTER", 0, 80 },
    width = 780,
    height = 420,
    scale = 1,
}

State.sessionId = 0
State.sessionBumped = false
State.errors = nil
State.db = nil
State.ready = false
State.lastChatAt = 0
State.lastSoundAt = 0
State.sessionNewCount = 0
State.muted = State.muted or {} -- session-only mute map (error _key -> true)

local function CopyDefaults(src, dst)
    if type(dst) ~= "table" then
        dst = {}
    end
    for k, v in pairs(src) do
        if type(v) == "table" then
            dst[k] = CopyDefaults(v, dst[k])
        elseif dst[k] == nil then
            dst[k] = v
        end
    end
    return dst
end

-- Cached once — avoids per-call format + table index churn in chat spam paths.
Const.CHAT_PREFIX = Const.CHAT_PREFIX or "|cffd4a85aXius Debug:|r "

function Fn.Print(msg)
    if DEFAULT_CHAT_FRAME and DEFAULT_CHAT_FRAME.AddMessage then
        DEFAULT_CHAT_FRAME:AddMessage(Const.CHAT_PREFIX .. tostring(msg or ""))
    end
end

function Fn.GetDB()
    return State.db
end

function Fn.EnsureDB()
    if type(XiusDebugDB) ~= "table" then
        XiusDebugDB = {}
    end
    local db = CopyDefaults(Const.DEFAULTS, XiusDebugDB)
    if type(db.errors) ~= "table" then
        db.errors = {}
    end
    if type(db.session) ~= "number" then
        db.session = 0
    end
    -- Only normalize unknown filter modes; never clobber a valid "xius"/"all" choice.
    if db.filterMode ~= "xius" and db.filterMode ~= "all" then
        db.filterMode = "all"
    end
    if type(db.showLocals) ~= "boolean" then
        db.showLocals = true
    end
    db.dbVersion = Const.DB_VERSION
    XiusDebugDB = db
    State.db = db
    State.errors = db.errors
    -- Trim any pre-1.1.1 saves that still hold > MAX_ERRORS entries.
    if ns.Grabber and ns.Grabber.PruneNow then
        ns.Grabber.PruneNow()
    else
        local maxErr = Const.MAX_ERRORS or 50
        while #db.errors > maxErr do
            local old = table.remove(db.errors, 1)
            if type(old) == "table" and wipe then
                wipe(old)
            end
        end
    end
    return db
end

function Fn.BumpSession()
    if State.sessionBumped then
        return State.sessionId
    end
    local db = Fn.EnsureDB()
    db.session = (tonumber(db.session) or 0) + 1
    State.sessionId = db.session
    State.sessionBumped = true
    State.sessionNewCount = 0
    State.muted = State.muted or {}
    wipe(State.muted)
    return State.sessionId
end

-- True while XiusCore is present (it always is when this addon is loaded).
function Fn.CoreReady()
    return _G.XiusCore ~= nil
end

-- Secret-value checks always go through XiusCore's SecretValue service.
function Fn.SecretSvc()
    if not State.secretSvc then
        local core = _G.XiusCore
        if core and core.UseService then
            local ok, svc = pcall(core.UseService, core, "SecretValue")
            if ok and svc then
                State.secretSvc = svc
            end
        end
    end
    return State.secretSvc
end

function Fn.IsSecret(value)
    if value == nil then
        return false
    end
    local svc = Fn.SecretSvc()
    if svc then
        return svc:IsSecret(value)
    end
    -- Service momentarily unavailable: fail closed so a hidden value is never read.
    return true
end

function Fn.InCombat()
    if type(InCombatLockdown) ~= "function" then
        return false
    end
    local ok, locked = pcall(InCombatLockdown)
    if not ok then
        return true -- fail closed: treat secret/error as in-combat
    end
    if Fn.IsSecret(locked) or locked == true then
        return true
    end
    return false
end

function Fn.PlayAlert()
    local db = State.db
    if not db or not db.playSound then
        return
    end
    local now = GetTime and GetTime() or 0
    if now - (State.lastSoundAt or 0) < 3 then
        return
    end
    State.lastSoundAt = now
    if PlaySound then
        pcall(PlaySound, Const.ALERT_SOUND, "Master")
    end
end

function Fn.ChatNotify(errorObject)
    local db = State.db
    if not db or not db.chatNotify then
        return
    end
    local now = GetTime and GetTime() or 0
    if now - (State.lastChatAt or 0) < 3 then
        return
    end
    State.lastChatAt = now
    State.sessionNewCount = (State.sessionNewCount or 0) + 1
    local n = State.sessionNewCount
    local label = n == 1 and "1 new error" or (tostring(n) .. " new errors")
    local id = errorObject and errorObject.id or 0
    Fn.Print(("|Haddon:xiusdebug:%d|h|cff00ccff[Xius Debug: %s]|r|h"):format(id, label))
end

function Fn.OpenConfig()
    if not Fn.CoreReady() then
        Fn.Print(ns.CORE_REQUIRED_MSG)
        return
    end
    if ns.Options and ns.Options.Open then
        ns.Options.Open()
        return
    end
    Fn.Print("Xius Debug settings are still loading.")
end

function Fn.ToggleViewer()
    if UI.Toggle then
        UI.Toggle()
        return
    end
    Fn.Print("Viewer is still loading.")
end

function Fn.WipeErrors()
    if ns.Grabber and ns.Grabber.Reset then
        ns.Grabber.Reset()
    elseif State.errors then
        wipe(State.errors)
    end
    State.sessionNewCount = 0
    if UI.Refresh then
        UI.Refresh(true)
    end
    Fn.Print("All stored errors wiped.")
end

function Fn.IsXiusAddon(name)
    if type(name) ~= "string" or name == "" then
        return false
    end
    if Const.XIUS_SUITE[name] then
        return true
    end
    return string.sub(name, 1, 4) == "Xius"
end

local function SlashHandler(msg)
    if not Fn.CoreReady() then
        Fn.Print(ns.CORE_REQUIRED_MSG)
        return
    end
    if Fn.IsSecret(msg) or type(msg) ~= "string" then
        msg = ""
    else
        msg = msg:match("^%s*(.-)%s*$") or ""
    end
    local lower = string.lower(msg)
    if lower == "config" or lower == "options" or lower == "opt" or lower == "settings" then
        Fn.OpenConfig()
        return
    end
    if lower == "wipe" or lower == "reset" or lower == "clear" then
        Fn.WipeErrors()
        return
    end
    if lower == "help" then
        Fn.Print("/xbug — toggle error viewer")
        Fn.Print("/xbug config — open Debug settings in XiusCore")
        Fn.Print("/xbug wipe — clear stored errors")
        return
    end
    Fn.ToggleViewer()
end

SlashCmdList.XIUSDEBUG = SlashHandler
SLASH_XIUSDEBUG1 = "/xbug"
-- Legacy aliases stay bound silently so old macros keep working.
SLASH_XIUSDEBUG2 = "/xdebug"
SLASH_XIUSDEBUG3 = "/xiusdebug"

SlashCmdList.XIUSBUGSACK = function()
    if not Fn.CoreReady() then
        Fn.Print(ns.CORE_REQUIRED_MSG)
        return
    end
    Fn.ToggleViewer()
end
SLASH_XIUSBUGSACK1 = "/bugsack"

local boot = CreateFrame("Frame")
boot:RegisterEvent("ADDON_LOADED")
boot:RegisterEvent("PLAYER_LOGIN")
boot:SetScript("OnEvent", function(self, event, name)
    if event == "ADDON_LOADED" and name == addonName then
        Fn.EnsureDB()
        Fn.BumpSession()
        State.ready = true
        if ns.Grabber and ns.Grabber.OnDBReady then
            ns.Grabber.OnDBReady()
        end
        if ns.Options and ns.Options.OnLoaded then
            ns.Options.OnLoaded()
        end
    elseif event == "PLAYER_LOGIN" then
        if not State.ready then
            Fn.EnsureDB()
            Fn.BumpSession()
            State.ready = true
            if ns.Grabber and ns.Grabber.OnDBReady then
                ns.Grabber.OnDBReady()
            end
        end
        if ns.Grabber and ns.Grabber.OnLogin then
            ns.Grabber.OnLogin()
        end
        if ns.Options and ns.Options.OnLoaded then
            ns.Options.OnLoaded()
        end
        if ns.UI and ns.UI.EnsureMinimap then
            ns.UI.EnsureMinimap()
        end
        self:UnregisterEvent("PLAYER_LOGIN")
    end
end)

-- SavedVariables are available (LoadSavedVariablesFirst). Do NOT bump session here.
Fn.EnsureDB()
if State.db and type(State.db.session) == "number" and State.sessionId == 0 then
    State.sessionId = State.db.session
end

_G.XiusDebug = ns
