local addonName, MDT = ...

local contentTypes = {
  LFR = "lfr",
  NORMAL = "normal",
  HEROIC = "heroic",
  MYTHIC = "mythic",
  MYTHIC_DUNGEON = "mythic_dungeon",
  MYTHIC_PLUS = "mythic_plus",
}

local raidDifficultyToContent = {
  [3] = contentTypes.NORMAL,
  [4] = contentTypes.NORMAL,
  [5] = contentTypes.HEROIC,
  [6] = contentTypes.HEROIC,
  [7] = contentTypes.LFR,
  [9] = contentTypes.NORMAL,
  [14] = contentTypes.NORMAL,
  [15] = contentTypes.HEROIC,
  [16] = contentTypes.MYTHIC,
  [17] = contentTypes.LFR,
  [233] = contentTypes.MYTHIC,
}

local partyDifficultyToContent = {
  [8] = contentTypes.MYTHIC_PLUS,
  [23] = contentTypes.MYTHIC_DUNGEON,
}

local eventFrame = CreateFrame("Frame")
local ownsCombatLog = false
local instanceTimer
local writingCombatLog = false

local function writeCombatLogState(enabled)
  writingCombatLog = true
  LoggingCombat(enabled)
  writingCombatLog = false
end

local function getSettings()
  return MDT:GetDB().combatLogging
end

local function registerLoggingEvents()
  eventFrame:RegisterEvent("UPDATE_INSTANCE_INFO")
  eventFrame:RegisterEvent("PLAYER_DIFFICULTY_CHANGED")
  eventFrame:RegisterEvent("ZONE_CHANGED_NEW_AREA")
  eventFrame:RegisterEvent("PLAYER_ENTERING_WORLD")
  eventFrame:RegisterEvent("LOADING_SCREEN_DISABLED")
end

local function unregisterLoggingEvents()
  eventFrame:UnregisterEvent("UPDATE_INSTANCE_INFO")
  eventFrame:UnregisterEvent("PLAYER_DIFFICULTY_CHANGED")
  eventFrame:UnregisterEvent("ZONE_CHANGED_NEW_AREA")
  eventFrame:UnregisterEvent("PLAYER_ENTERING_WORLD")
  eventFrame:UnregisterEvent("LOADING_SCREEN_DISABLED")
end

local function cancelInstanceCheck()
  if instanceTimer then
    instanceTimer:Cancel()
    instanceTimer = nil
  end
end

local function scheduleInstanceCheck()
  cancelInstanceCheck()
  instanceTimer = C_Timer.NewTimer(1, function()
    instanceTimer = nil
    MDT:CombatLogging_EvaluateInstanceLogging()
  end)
end

function MDT:CombatLogging_GetCurrentInstanceContentType()
  local _, instanceType, difficultyID = GetInstanceInfo()
  if instanceType == "raid" then return raidDifficultyToContent[difficultyID] end
  if instanceType == "party" then return partyDifficultyToContent[difficultyID] end
end

function MDT:CombatLogging_IsContentEnabled(contentType)
  return getSettings().content[contentType]
end

function MDT:CombatLogging_SetContentEnabled(contentType, enabled)
  local settings = getSettings()
  settings.content[contentType] = enabled
  if settings.enabled then self:CombatLogging_EvaluateInstanceLogging() end
end

function MDT:CombatLogging_ShouldLogInstance()
  local contentType = self:CombatLogging_GetCurrentInstanceContentType()
  -- Capture the opening combatant info before the keystone changes the difficulty.
  if contentType == contentTypes.MYTHIC_DUNGEON and self:CombatLogging_IsContentEnabled(contentTypes.MYTHIC_PLUS) then
    return true
  end
  return contentType and self:CombatLogging_IsContentEnabled(contentType) or false
end

function MDT:CombatLogging_EvaluateInstanceLogging()
  local shouldLog = getSettings().enabled and self:CombatLogging_ShouldLogInstance()
  local isLogging = LoggingCombat()
  if shouldLog and not isLogging then
    writeCombatLogState(true)
    ownsCombatLog = LoggingCombat()
  elseif not shouldLog and ownsCombatLog and isLogging then
    writeCombatLogState(false)
  end
end

function MDT:CombatLogging_SetEnabled(enabled)
  local settings = getSettings()
  if enabled then
    settings.enabled = true
    SetCVar("advancedCombatLogging", "1")
    registerLoggingEvents()
    scheduleInstanceCheck()
    C_Timer.After(15, function()
      if getSettings().enabled and not instanceTimer then self:CombatLogging_EvaluateInstanceLogging() end
    end)
  else
    local wasEnabled = settings.enabled
    settings.enabled = false
    cancelInstanceCheck()
    unregisterLoggingEvents()
    if wasEnabled then self:CombatLogging_EvaluateInstanceLogging() end
  end
end

local function restoreCombatLog()
  if not getSettings().enabled or not MDT:CombatLogging_ShouldLogInstance() or LoggingCombat() then return end
  MDT:CombatLogging_EvaluateInstanceLogging()
  if not LoggingCombat() then scheduleInstanceCheck() end
end

hooksecurefunc("LoggingCombat", function(state)
  if type(state) ~= "boolean" then return end
  ownsCombatLog = false
  if writingCombatLog or not getSettings().enabled or not MDT:CombatLogging_ShouldLogInstance() then return end

  local caller = debugstack(3):match("[Aa][Dd][Dd][Oo][Nn][Ss][/\\]([^/\\]+)[/\\]")
  if not caller or caller == addonName or caller:match("^Blizzard_") then return end

  local message = state and MDT.L["combatLoggingRequestedOn"] or MDT.L["combatLoggingRequestedOff"]
  print("|cffffd100MDT:|r "..message:format(caller))
  if state or LoggingCombat() then return end
  -- Archon's stop hook restarts unconditionally, even if an earlier hook already did.
  if C_AddOns.IsAddOnLoaded("!ArchonLogger") then
    C_Timer.After(0, restoreCombatLog)
  else
    restoreCombatLog()
  end
end)

eventFrame:SetScript("OnEvent", scheduleInstanceCheck)

if getSettings().enabled then MDT:CombatLogging_SetEnabled(true) end

MDT:ExportAPI("CombatLogging_SetEnabled")
MDT:ExportAPI("CombatLogging_SetContentEnabled")
