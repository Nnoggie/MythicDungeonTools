local _, MDT = ...

--- AddOn / WeakAura creators can use MythicDungeonToolsAPI to retrieve data from MDT.

do
  local dungeonCountCache = {}

  ---The forces of an NPC in one dungeon, or nil if it has no enemy with that id. Several enemies can share an id
  ---(Millhouse Manastorm fights three times in The Stonecore and only his last fight gives forces), so this is the
  ---highest of their counts.
  ---@param dungeonIdx number
  ---@param npcId number
  ---@return { count: number?, maxCountNormal: number }?
  local function forcesIn(dungeonIdx, npcId)
    local cache = dungeonCountCache[dungeonIdx]
    if cache and cache[npcId] then return cache[npcId] end
    local found
    for _, e in pairs(MDT.dungeonEnemies[dungeonIdx] or {}) do
      if e.id == npcId and (not found or (e.count or 0) > (found.count or 0)) then
        found = { count = e.count, maxCountNormal = MDT.dungeonTotalCount[dungeonIdx].normal }
      end
    end
    if found then
      dungeonCountCache[dungeonIdx] = cache or {}
      dungeonCountCache[dungeonIdx][npcId] = found
    end
    return found
  end

  --- Usage: local count, maxCountNormal = MythicDungeonToolsAPI:GetEnemyForces(npcId)
  --- Prefers to find the npc in the current dungeon of the player
  --- @param npcId number | any
  --- @return number | nil, number | nil, number | nil, number | nil
  function MDT:GetEnemyForces(npcId)
    if not npcId or issecretvalue(npcId) then return end
    npcId = tonumber(npcId)
    if not npcId then return end
    local dungeonIdx = self:GetDungeonIdxForCurrentLocation()
    local found = dungeonIdx and forcesIn(dungeonIdx, npcId)
    if not found then
      for i in pairs(MDT.dungeonList) do
        found = forcesIn(i, npcId)
        if found then break end
      end
    end
    if found then return found.count, found.maxCountNormal end
  end
end
