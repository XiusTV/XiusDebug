--[[
    Xius Debug — Options
    Registers the Debug page with XiusCore (XiusUISettingsLib).
    Tight checkbox spacing matching other Xius modules.
]]

local addonName, ns = ...

-- XiusCore is required; stay inert if it is missing (see Core.lua).
if ns.coreMissing then
    return
end

local State = ns.State
local Const = ns.Const
local Fn = ns.Fn
local UI = ns.UI

ns.Options = ns.Options or {}
local Options = ns.Options

local type = type
local pairs = pairs
local format = string.format
local pcall = pcall
local wipe = wipe or table.wipe

local function DB()
    return State.db or Fn.EnsureDB()
end

local function SettingsLib()
    return _G.XiusCoreSettingsLib or _G.XiusUISettingsLib
end

local function RefreshPage()
    local Lib = SettingsLib()
    local function Go()
        if Lib and Lib.ShowPage and Lib.page == "Debug" and Lib.frame and Lib.frame:IsShown() then
            Lib:ShowPage("Debug", true)
        elseif Lib and Lib.RefreshPage then
            Lib:RefreshPage()
        end
    end
    if C_Timer and C_Timer.After then
        C_Timer.After(0, Go)
    else
        Go()
    end
end

local function BuildContent(api, db)
    api:AddSection("Capture")
    api:AddCheckbox("Suppress Blizzard Error Popup", function()
        return db.suppressBlizzard ~= false
    end, function(value)
        db.suppressBlizzard = value and true or false
        if ns.Grabber and ns.Grabber.ApplySuppressSetting then
            ns.Grabber.ApplySuppressSetting()
        end
    end, "Owns the Lua error handler so Blizzard's red error frame never pops up. Errors still go into Xius Debug.")

    api:AddCheckbox("Capture Taint / Blocked Actions", function()
        return db.captureTaint ~= false
    end, function(value)
        db.captureTaint = value and true or false
    end, "Records ADDON_ACTION_BLOCKED / FORBIDDEN, MACRO_ACTION_BLOCKED / FORBIDDEN, and LUA_WARNING events.")

    api:AddSection("Alerts")
    api:AddCheckbox("Print Chat Notification", function()
        return db.chatNotify ~= false
    end, function(value)
        db.chatNotify = value and true or false
    end, "Prints a clickable [Xius Debug: N new error] link in chat when a new unique error is captured.")

    api:AddCheckbox("Play Alert Sound", function()
        return db.playSound and true or false
    end, function(value)
        db.playSound = value and true or false
    end, "Plays the raid-warning sound when a new error is captured (throttled).")

    api:AddCheckbox("Auto-Open Viewer on Error (Out of Combat Only)", function()
        return db.autoOpen and true or false
    end, function(value)
        db.autoOpen = value and true or false
    end, "Opens the Xius Debug window when a new error arrives, but never while you are in combat.")

    api:AddSection("Window")
    api:AddCheckbox("Show Minimap Button", function()
        return db.showMinimap and true or false
    end, function(value)
        db.showMinimap = value and true or false
        if UI.ApplyMinimapSetting then
            UI.ApplyMinimapSetting()
        end
    end, "Optional. Off by default. Shows Xius Debug's own minimap button.")

    api:AddCheckbox("Xius Suite filter by default", function()
        return db.filterMode == "xius"
    end, function(value)
        db.filterMode = value and "xius" or "all"
        if UI.Refresh then
            UI.Refresh(true)
        end
    end, "When on, the viewer opens filtered to Xius* addons. You can still toggle All Addons in the window toolbar.")

    api:AddCheckbox("Show Locals by default", function()
        return db.showLocals ~= false
    end, function(value)
        db.showLocals = value and true or false
        if UI then
            UI.showLocals = db.showLocals
            if UI.Refresh then
                UI.Refresh(false)
            end
        end
    end, "Includes the Locals snapshot in the error readout. Toggleable live via the Locals button.")

    if api.AddButtonRow then
        api:AddButtonRow("Open error viewer", "Open Viewer", function()
            if UI.Open then
                UI.Open()
            end
        end, "Shows the dark-charcoal Xius Debug window.")
    else
        api:AddButton("Open Viewer", function()
            if UI.Open then
                UI.Open()
            end
        end)
    end

    api:AddSection("Data")
    local count = 0
    if db.errors then
        count = #db.errors
    end
    api:AddNote(format("Stored errors: %d / %d", count, Const.MAX_ERRORS or 50))

    if api.AddButtonRow then
        api:AddButtonRow("Wipe stored errors", "Wipe Errors", function()
            Fn.WipeErrors()
            RefreshPage()
        end, "Deletes every captured error from XiusDebugDB. Cannot be undone.")
    else
        api:AddButton("Wipe Stored Errors", function()
            Fn.WipeErrors()
            RefreshPage()
        end)
    end
end

function Options.Setup()
    if Options.ready then
        return
    end
    local Lib = SettingsLib()
    if not Lib or not Lib.RegisterModule then
        return
    end
    Lib:RegisterModule({
        id = "Debug",
        title = "Xius Debug",
        menuTitle = "Debug",
        group = "Utilities & System",
        order = 52,
        hidePageTitle = true,
        defaults = Const.DEFAULTS,
        getDB = function()
            return DB()
        end,
        onResetDefaults = function()
            local db = DB()
            if not db then
                return
            end
            local errors = db.errors
            local session = db.session
            wipe(db)
            for k, v in pairs(Const.DEFAULTS) do
                if type(v) == "table" then
                    local copy = {}
                    for ck, cv in pairs(v) do
                        copy[ck] = cv
                    end
                    db[k] = copy
                else
                    db[k] = v
                end
            end
            db.errors = errors or {}
            db.session = session or 1
            if UI.ApplyMinimapSetting then
                UI.ApplyMinimapSetting()
            end
            if ns.Grabber and ns.Grabber.ApplySuppressSetting then
                ns.Grabber.ApplySuppressSetting()
            end
        end,
        buildContent = function(_, api)
            local db = DB()
            if not db then
                api:AddNote("Xius Debug is still loading. Close this window and open it again.")
                return
            end
            BuildContent(api, db)
        end,
    })
    Options.ready = true
end

function Options.Open()
    local function openNow()
        local Lib = SettingsLib()
        if not Lib or not Lib.OpenModule then
            Fn.Print(ns.CORE_REQUIRED_MSG)
            return
        end
        if not Options.ready then
            Options.Setup()
        end
        Lib:OpenModule("Debug")
    end
    if Fn.InCombat() then
        Fn.Print("Options open after combat.")
        local core = _G.XiusCore
        local gate = core and core.UseService and core:UseService("CombatGate")
        if gate and gate.Defer then
            gate:Defer("xdebug-open-options", openNow)
            return
        end
        if not Options._openRegen then
            local regen = CreateFrame("Frame")
            regen:RegisterEvent("PLAYER_REGEN_ENABLED")
            regen:SetScript("OnEvent", function(self)
                if Options._openPending and not Fn.InCombat() then
                    Options._openPending = nil
                    openNow()
                end
                self:UnregisterEvent("PLAYER_REGEN_ENABLED")
            end)
            Options._openRegen = regen
        end
        Options._openPending = true
        Options._openRegen:RegisterEvent("PLAYER_REGEN_ENABLED")
        return
    end
    openNow()
end

-- Settings register exclusively through XiusCore's settings library.
function Options.OnLoaded()
    Options.Setup()
end
