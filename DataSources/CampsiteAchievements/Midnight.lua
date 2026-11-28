local ADDON_NAME = ...
local KhamulsAchievementFilter = LibStub("AceAddon-3.0"):GetAddon(ADDON_NAME)
local Utilities = KhamulsAchievementFilter:GetModule("Utilities")

local L = LibStub("AceLocale-3.0"):GetLocale(ADDON_NAME)

function GetMNCampsiteList()

    -- Flat achievement list
    local ACMListFlat = KAF_Cat(_G.EXPANSION_NAME11) -- Midnight
        :Ids{
            63776, -- The Final Confrontation
        }

    -- Return flat structure if set
    if KhamulsAchievementFilter.db.profile.campsiteAchievementsSettings.flattenStructure then
        return ACMListFlat
    end

    -- Talebound: The Final Confrontation
    local ACMList_TheFinalConfrontation = KAF_CatChain(Utilities:GetAchievementRewardInfo(63776))
        :Ids{
            63776, -- The Final Confrontation
        }

    local ACMList = KAF_CatChain(_G.EXPANSION_NAME11) -- Midnight
        :Insert(ACMList_TheFinalConfrontation)

    return ACMList
end
