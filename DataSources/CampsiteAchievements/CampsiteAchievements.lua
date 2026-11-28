local ADDON_NAME = ...
local Addon = LibStub("AceAddon-3.0"):GetAddon(ADDON_NAME)
local Data = Addon:GetModule("Data")

local TARGET_CATEGORY_ID = 971 -- Specials tab root

---@type KAF_DataSource
local Source = {
  Name = "CampsiteAchievements",
  Items = {},
}

-- V2: a single injection into the Specials tab holding one named collection.
local function BuildInjection(L)
  local injection = KrowiAF.NewInjection(TARGET_CATEGORY_ID)

  local list = KAF_CatPlain(L["Khamul's Campsite Achievement List"])
    :Insert(GetTWWCampsiteList())

  -- 12.1.7: the category name comes from the reward text, which the client
  -- only knows once the achievement exists
  local Utilities = Addon:GetModule("Utilities")
  if Utilities:AchievementExists(63776) then
    list:Insert(GetMNCampsiteList())
  end

  injection:Insert(list)

  return injection
end

function Source:Init(ctx)
  self.Items = BuildInjection(ctx.L)
end

function Source:Rebuild()
  self.Items = BuildInjection(self.ctx.L)
end

function Source:GetItems()
  return self.Items
end

Data:RegisterSource(Source)
