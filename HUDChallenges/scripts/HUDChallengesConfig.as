package
{
   import flash.utils.*;
   import utils.*;
   
   public class HUDChallengesConfig
   {
      
      private static var _config:Object;
      
      public static const STATE_HIDDEN:String = "hidden";
      
      public static const STATE_SHOWN:String = "shown";
      
      public static const STRING_TEXT:String = "{text}";
      
      public static const DEFAULT_CHALLENGE_FORMAT:String = "{text} [{currentValue}/{thresholdValue}]";
      
      public static const DEFAULT_EVENT_FORMAT:String = "{text} ({time})";
      
      public static const DEFAULT_MUTATED_EVENT_FORMAT:String = "{text} [{mutation}] ({time})";
      
      public static const DEFAULT_SCORE_FORMAT:String = "$$SCORE [{currentRank}] {currentValue}/{thresholdValue} ({progress}%) +{currentBoost}% boost";
      
      public static const DEFAULT_XP_FORMAT:String = "$$XP [{currentLevel}] {currentValue}/{thresholdValue} ({lastChangeValue})";
      
      public static const DEFAULT_PET_XP_FORMAT:String = "$$PETXP [{currentLevel}] {currentValue}/{thresholdValue} ({lastChangeValue}) [bank:{xpBank}]";
      
      public static const DEFAULT_RAID_XP_FORMAT:String = "Raid XP: {xp}";
      
      public static const DEFAULT_HUD_MODE_FORMAT:String = "HUDMode: {HUDMode}";
      
      public static const DEFAULT_RENDER_TIME_FORMAT:String = "RenderTime: {time}ms";
      
      public static const DEFAULT_ELAPSED_TIME_FORMAT:String = "ElapsedTime: {time}";
      
      public static const DEFAULT_LAST_CONFIG_UPDATE_FORMAT:String = "ConfigUpdated: {time} ago";
      
      public static const DEFAULT_LAST_MAP_UPDATE_FORMAT:String = "MapUpdate: {time}ms";
      
      public static const DEFAULT_LAST_CLOUD_UPDATE_FORMAT:String = "CloudUpdate: {time}ms";
      
      public static const DEFAULT_LAST_EVENTS_UPDATE_FORMAT:String = "EventsUpdate: {time}ms";
      
      public static const DEFAULT_LAST_CHALLENGES_UPDATE_FORMAT:String = "ChallengesUpdate: {time}ms";
      
      public static const DEFAULT_TIME_12_FORMAT:String = "Time: {time}";
      
      public static const DEFAULT_TIME_24_FORMAT:String = "Time: {time}";
      
      public static const DEFAULT_UTC_TIME_FORMAT:String = "UTC: {time}";
      
      public static const DEFAULT_MINERVA_AVAILABLE_FORMAT:String = "Minerva is at {location} for {time}";
      
      public static const DEFAULT_MINERVA_NOT_AVAILABLE_FORMAT:String = "Minerva will be at {location} in {time}";
      
      public static const DEFAULT_MINERVA_LOCATIONS:Array = ["Foundation","Crater","Fort Atlas","Whitesprings"];
      
      public static const DEFAULT_MINERVA_LISTS:Array = [1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24];
      
      public static const DEFAULT_NUCLEAR_CODES_TEXT_FORMAT:String = "A:{codeAlpha}  B:{codeBravo}  C:{codeCharlie} ({time})";
      
      public static const DEFAULT_EVENT_TIMER_TEXT_FORMAT:String = "Next public event in: {time}";
      
      public static const DEFAULT_SEASON_END_FORMAT:String = "Season end: {time}";
      
      public static const DEFAULT_MINISEASON_ACTIVE_FORMAT:String = "MiniSeason end: {time} [{currentValue}/{thresholdValue}]";
      
      public static const DEFAULT_MINISEASON_INACTIVE_FORMAT:String = "MiniSeason start: {time}";
      
      public static const DEFAULT_VERDANT_SEASON_ACTIVE_FORMAT:String = "Verdant season active in {region} ({time} ago)";
      
      public static const DEFAULT_VERDANT_SEASON_ENDED_FORMAT:String = "Verdant season ended in {region} ({time} ago)";
      
      public static const DEFAULT_TIME_FORMAT_LONG:String = "{d}:{h}:{m}:{s}";
      
      public static const DEFAULT_TIME_FORMAT_MID:String = "{h}:{m}:{s}";
      
      public static const DEFAULT_TIME_FORMAT_SHORT:String = "{m}:{s}";
      
      public static const DEFAULT_FISHING_SEASON_TEXT1_FORMAT:String = "{month} fishing season ends in {time}";
      
      public static const DEFAULT_FISHING_SEASON_TEXT2_FORMAT:String = "{caught} {fish} - {region1} / {region2}";
      
      public static const DEFAULT_FISHING_SEASON_CAUGHT:Array = ["Ø","¬"];
      
      public static const DEFAULT_EVENT_NOTIFY_SOUND:String = "BabylonUIEndGameOverseerRankGained";
      
      public static const DEFAULT_SILO_COOLDOWNS_FORMAT:String = "Silo cooldowns: {siloCooldowns}";
      
      public static const DEFAULT_SILO_COOLDOWNS_SINGLE_FORMAT:String = "[{siloName}: {time}] ";
      
      public static const DEFAULT_SILO_COOLDOWNS_READY_FORMAT:String = "READY";
      
      public static const DEFAULT_SILO_NAMES:Array = ["A","B","C"];
      
      public static const DEFAULT_SMILEY_VISITED_FORMAT:String = "Smiley visited this week ({gold}g {time} ago)";
      
      public static const DEFAULT_SMILEY_NOT_VISITED_FORMAT:String = "Smiley not visited this week ({time} left)";
      
      public static const DEFAULT_UNINVITED_GUEST_FORMAT:String = "UNINVITED GUEST INCOMING ({time} ago)";
      
      public static const DEFAULT_UNINVITED_GUEST_ARRIVED_FORMAT:String = "UNINVITED GUEST HAS ARRIVED ({time} ago)";
      
      public static const DEFAULT_ACTIVE_INFESTATION_FORMAT:String = "[{amount}] INFESTATION ACTIVE ({time} ago)";
      
      public static const DEFAULT_ACTIVE_INFESTATION_ENDED_FORMAT:String = "INFESTATION ENDED ({time} ago)";
      
      public static const DEFAULT_ACTIVE_INFESTATION_LOCATIONS_FORMAT:String = "{locations} [{participants}] ({time} ago)";
      
      public static const DEFAULT_ACTIVE_INFESTATION_DELIMITER:String = " / ";
      
      public static const DEFAULT_ACTIVE_INFESTATION_NOTIFY_SOUND:String = "QSTMassFusionAlarmAlert";
      
      public function HUDChallengesConfig()
      {
         super();
      }
      
      public static function get() : Object
      {
         return _config;
      }
      
      public static function init(jsonObject:*) : Object
      {
         var config:* = jsonObject;
         config.x = Parser.parseNumber(config.x,0);
         config.y = Parser.parseNumber(config.y,0);
         config.anchor = Boolean(config.anchor) ? config.anchor.toLowerCase() : "top";
         config.ySpacing = Parser.parseNumber(config.ySpacing,0);
         config.width = Parser.parseNumber(config.width,250);
         config.textSize = Parser.parseNumber(config.textSize,18);
         config.textFont = Boolean(config.textFont) ? config.textFont : "$MAIN_Font";
         config.textAlign = Boolean(config.textAlign) ? config.textAlign.toLowerCase() : "left";
         config.textColor = Parser.parseNumber(config.textColor,16777215);
         config.textShadow = Parser.parseBoolean(config.textShadow,true);
         config.background = Parser.parseBoolean(config.background,false);
         config.backgroundColor = Parser.parseNumber(config.backgroundColor,2236962);
         config.alpha = Parser.parseNumber(config.alpha,1);
         config.backgroundAlpha = Parser.parseNumber(config.backgroundAlpha,0.5);
         config.blendMode = Boolean(config.blendMode) ? config.blendMode.toLowerCase() : "normal";
         config.textBlendMode = Boolean(config.textBlendMode) ? config.textBlendMode.toLowerCase() : "normal";
         config.refresh = Parser.parseNumber(config.refresh,1000);
         config.offsetUTC = Parser.parseNumber(config.offsetUTC,0);
         config.toggleVisibilityHotkey = Buttons.parseValue(config.toggleVisibilityHotkey);
         config.forceHideHotkey = Buttons.parseValue(config.forceHideHotkey);
         if(!config.formats)
         {
            config.formats = {};
            config.formats.daily = DEFAULT_CHALLENGE_FORMAT;
            config.formats.weekly = DEFAULT_CHALLENGE_FORMAT;
            config.formats.monthly = DEFAULT_CHALLENGE_FORMAT;
            config.formats.events = DEFAULT_CHALLENGE_FORMAT;
            config.formats.seasonal = DEFAULT_CHALLENGE_FORMAT;
            config.formats.character = DEFAULT_CHALLENGE_FORMAT;
            config.formats.survival = DEFAULT_CHALLENGE_FORMAT;
            config.formats.combat = DEFAULT_CHALLENGE_FORMAT;
            config.formats.social = DEFAULT_CHALLENGE_FORMAT;
            config.formats.appalachia = DEFAULT_CHALLENGE_FORMAT;
            config.formats.fishing = DEFAULT_CHALLENGE_FORMAT;
            config.formats.burning_springs = DEFAULT_CHALLENGE_FORMAT;
            config.formats.pets = DEFAULT_CHALLENGE_FORMAT;
            config.formats.skyline_valley = DEFAULT_CHALLENGE_FORMAT;
            config.formats.mutatedEvent = DEFAULT_MUTATED_EVENT_FORMAT;
            config.formats.publicEvent = DEFAULT_EVENT_FORMAT;
            config.formats.activity = DEFAULT_EVENT_FORMAT;
            config.formats.infestation = DEFAULT_EVENT_FORMAT;
            config.formats.caravan = DEFAULT_EVENT_FORMAT;
            config.formats.hideout = DEFAULT_EVENT_FORMAT;
            config.formats.showSeasonEndTime = DEFAULT_SEASON_END_FORMAT;
            config.formats.showRaidXP = DEFAULT_RAID_XP_FORMAT;
            config.formats.showHUDMode = DEFAULT_HUD_MODE_FORMAT;
            config.formats.showRenderTime = DEFAULT_RENDER_TIME_FORMAT;
            config.formats.showElapsedTime = DEFAULT_ELAPSED_TIME_FORMAT;
            config.formats.showLastConfigUpdate = DEFAULT_LAST_CONFIG_UPDATE_FORMAT;
            config.formats.showLastMapUpdate = DEFAULT_LAST_MAP_UPDATE_FORMAT;
            config.formats.showLastCloudUpdate = DEFAULT_LAST_CLOUD_UPDATE_FORMAT;
            config.formats.showLastEventsUpdate = DEFAULT_LAST_EVENTS_UPDATE_FORMAT;
            config.formats.showLastChallengesUpdate = DEFAULT_LAST_CHALLENGES_UPDATE_FORMAT;
            config.formats.showTime12 = DEFAULT_TIME_12_FORMAT;
            config.formats.showTime24 = DEFAULT_TIME_24_FORMAT;
            config.formats.showUTCTime = DEFAULT_UTC_TIME_FORMAT;
            config.formats.timeLong = DEFAULT_TIME_FORMAT_LONG;
            config.formats.timeMid = DEFAULT_TIME_FORMAT_MID;
            config.formats.timeShort = DEFAULT_TIME_FORMAT_SHORT;
         }
         else
         {
            if(!config.formats.daily)
            {
               config.formats.daily = DEFAULT_CHALLENGE_FORMAT;
            }
            if(!config.formats.weekly)
            {
               config.formats.weekly = DEFAULT_CHALLENGE_FORMAT;
            }
            if(!config.formats.monthly)
            {
               config.formats.monthly = DEFAULT_CHALLENGE_FORMAT;
            }
            if(!config.formats.events)
            {
               config.formats.events = DEFAULT_CHALLENGE_FORMAT;
            }
            if(!config.formats.seasonal)
            {
               config.formats.seasonal = DEFAULT_CHALLENGE_FORMAT;
            }
            if(!config.formats.character)
            {
               config.formats.character = DEFAULT_CHALLENGE_FORMAT;
            }
            if(!config.formats.survival)
            {
               config.formats.survival = DEFAULT_CHALLENGE_FORMAT;
            }
            if(!config.formats.combat)
            {
               config.formats.combat = DEFAULT_CHALLENGE_FORMAT;
            }
            if(!config.formats.social)
            {
               config.formats.social = DEFAULT_CHALLENGE_FORMAT;
            }
            if(!config.formats.appalachia)
            {
               config.formats.appalachia = config.formats.world != null ? config.formats.world : DEFAULT_CHALLENGE_FORMAT;
            }
            if(!config.formats.fishing)
            {
               config.formats.fishing = DEFAULT_CHALLENGE_FORMAT;
            }
            if(!config.formats.burning_springs)
            {
               config.formats.burning_springs = DEFAULT_CHALLENGE_FORMAT;
            }
            if(!config.formats.pets)
            {
               config.formats.pets = DEFAULT_CHALLENGE_FORMAT;
            }
            if(!config.formats.skyline_valley)
            {
               config.formats.skyline_valley = DEFAULT_CHALLENGE_FORMAT;
            }
            if(!config.formats.mutatedEvent)
            {
               config.formats.mutatedEvent = DEFAULT_MUTATED_EVENT_FORMAT;
            }
            if(!config.formats.publicEvent)
            {
               config.formats.publicEvent = DEFAULT_EVENT_FORMAT;
            }
            if(!config.formats.activity)
            {
               config.formats.activity = config.formats.worldEvent != null ? config.formats.worldEvent : DEFAULT_EVENT_FORMAT;
            }
            if(!config.formats.caravan)
            {
               config.formats.caravan = DEFAULT_EVENT_FORMAT;
            }
            if(!config.formats.infestation)
            {
               config.formats.infestation = DEFAULT_EVENT_FORMAT;
            }
            if(!config.formats.hideout)
            {
               config.formats.hideout = DEFAULT_EVENT_FORMAT;
            }
            if(!config.formats.showSeasonEndTime)
            {
               config.formats.showSeasonEndTime = DEFAULT_SEASON_END_FORMAT;
            }
            if(!config.formats.showRaidXP)
            {
               config.formats.showRaidXP = DEFAULT_RAID_XP_FORMAT;
            }
            if(!config.formats.showHUDMode)
            {
               config.formats.showHUDMode = DEFAULT_HUD_MODE_FORMAT;
            }
            if(!config.formats.showRenderTime)
            {
               config.formats.showRenderTime = DEFAULT_RENDER_TIME_FORMAT;
            }
            if(!config.formats.showElapsedTime)
            {
               config.formats.showElapsedTime = DEFAULT_ELAPSED_TIME_FORMAT;
            }
            if(!config.formats.showLastConfigUpdate)
            {
               config.formats.showLastConfigUpdate = DEFAULT_LAST_CONFIG_UPDATE_FORMAT;
            }
            if(!config.formats.showLastMapUpdate)
            {
               config.formats.showLastMapUpdate = DEFAULT_LAST_MAP_UPDATE_FORMAT;
            }
            if(!config.formats.showLastCloudUpdate)
            {
               config.formats.showLastCloudUpdate = DEFAULT_LAST_CLOUD_UPDATE_FORMAT;
            }
            if(!config.formats.showLastEventsUpdate)
            {
               config.formats.showLastEventsUpdate = DEFAULT_LAST_EVENTS_UPDATE_FORMAT;
            }
            if(!config.formats.showLastChallengesUpdate)
            {
               config.formats.showLastChallengesUpdate = DEFAULT_LAST_CHALLENGES_UPDATE_FORMAT;
            }
            if(!config.formats.showTime12)
            {
               config.formats.showTime12 = DEFAULT_TIME_12_FORMAT;
            }
            if(!config.formats.showTime24)
            {
               config.formats.showTime24 = DEFAULT_TIME_24_FORMAT;
            }
            if(!config.formats.showUTCTime)
            {
               config.formats.showUTCTime = DEFAULT_UTC_TIME_FORMAT;
            }
            if(!config.formats.timeLong)
            {
               config.formats.timeLong = DEFAULT_TIME_FORMAT_LONG;
            }
            if(!config.formats.timeMid)
            {
               config.formats.timeMid = DEFAULT_TIME_FORMAT_MID;
            }
            if(!config.formats.timeShort)
            {
               config.formats.timeShort = DEFAULT_TIME_FORMAT_SHORT;
            }
         }
         if(!config.xpBar)
         {
            config.xpBar = {};
            config.xpBar.enabled = true;
            config.xpBar.text = DEFAULT_XP_FORMAT;
            config.xpBar.alignVertical = "bottom";
            config.xpBar.alignHorizontal = "left";
            config.xpBar.height = 4;
            config.xpBar.maxWidth = config.width;
         }
         else
         {
            config.xpBar.enabled = Parser.parseBoolean(config.xpBar.enabled,true);
            config.xpBar.text = Boolean(config.xpBar.text) ? config.xpBar.text.replace(STRING_TEXT,"$$XP") : DEFAULT_XP_FORMAT;
            config.xpBar.alignVertical = Boolean(config.xpBar.alignVertical) ? config.xpBar.alignVertical.toLowerCase() : "bottom";
            config.xpBar.alignHorizontal = Boolean(config.xpBar.alignHorizontal) ? config.xpBar.alignHorizontal.toLowerCase() : "left";
            config.xpBar.height = Parser.parseNumber(config.xpBar.height,4);
            config.xpBar.maxWidth = Parser.parseNumber(config.xpBar.maxWidth,config.width);
         }
         if(!config.petXpBar)
         {
            config.petXpBar = {};
            config.petXpBar.enabled = true;
            config.petXpBar.text = DEFAULT_PET_XP_FORMAT;
            config.petXpBar.alignVertical = "bottom";
            config.petXpBar.alignHorizontal = "left";
            config.petXpBar.height = 4;
            config.petXpBar.maxWidth = config.width;
         }
         else
         {
            config.petXpBar.enabled = Parser.parseBoolean(config.petXpBar.enabled,true);
            config.petXpBar.text = Boolean(config.petXpBar.text) ? config.petXpBar.text.replace(STRING_TEXT,"$$PETXP") : DEFAULT_PET_XP_FORMAT;
            config.petXpBar.alignVertical = Boolean(config.petXpBar.alignVertical) ? config.petXpBar.alignVertical.toLowerCase() : "bottom";
            config.petXpBar.alignHorizontal = Boolean(config.petXpBar.alignHorizontal) ? config.petXpBar.alignHorizontal.toLowerCase() : "left";
            config.petXpBar.height = Parser.parseNumber(config.petXpBar.height,4);
            config.petXpBar.maxWidth = Parser.parseNumber(config.petXpBar.maxWidth,config.width);
         }
         if(!config.scoreBar)
         {
            config.scoreBar = {};
            config.scoreBar.enabled = true;
            config.scoreBar.text = DEFAULT_SCORE_FORMAT;
            config.scoreBar.alignVertical = "bottom";
            config.scoreBar.alignHorizontal = "left";
            config.scoreBar.height = 4;
            config.scoreBar.maxWidth = config.width;
         }
         else
         {
            config.scoreBar.enabled = Parser.parseBoolean(config.scoreBar.enabled,true);
            config.scoreBar.text = Boolean(config.scoreBar.text) ? config.scoreBar.text.replace(STRING_TEXT,"$$SCORE") : DEFAULT_SCORE_FORMAT;
            config.scoreBar.alignVertical = Boolean(config.scoreBar.alignVertical) ? config.scoreBar.alignVertical.toLowerCase() : "bottom";
            config.scoreBar.alignHorizontal = Boolean(config.scoreBar.alignHorizontal) ? config.scoreBar.alignHorizontal.toLowerCase() : "left";
            config.scoreBar.height = Parser.parseNumber(config.scoreBar.height,4);
            config.scoreBar.maxWidth = Parser.parseNumber(config.scoreBar.maxWidth,config.width);
         }
         if(!config.minerva)
         {
            config.minerva = {};
            config.minerva.availableText = DEFAULT_MINERVA_AVAILABLE_FORMAT;
            config.minerva.notAvailableText = DEFAULT_MINERVA_NOT_AVAILABLE_FORMAT;
            config.minerva.offsetHours = 0;
            config.minerva.locations = DEFAULT_MINERVA_LOCATIONS;
            config.minerva.hideIfNotAvailable = false;
            config.minerva.showLists = DEFAULT_MINERVA_LISTS;
         }
         else
         {
            config.minerva.availableText = Boolean(config.minerva.availableText) ? config.minerva.availableText : DEFAULT_MINERVA_AVAILABLE_FORMAT;
            config.minerva.notAvailableText = Boolean(config.minerva.notAvailableText) ? config.minerva.notAvailableText : DEFAULT_MINERVA_NOT_AVAILABLE_FORMAT;
            config.minerva.offsetHours = Parser.parseNumber(config.minerva.offsetHours,0);
            config.minerva.locations = Boolean(config.minerva.locations) && config.minerva.locations.length == 4 ? config.minerva.locations : DEFAULT_MINERVA_LOCATIONS;
            config.minerva.hideIfNotAvailable = Boolean(config.minerva.hideIfNotAvailable);
            config.minerva.showLists = Boolean(config.minerva.showLists) ? config.minerva.showLists : DEFAULT_MINERVA_LISTS;
         }
         if(!config.nuclearCodes)
         {
            config.nuclearCodes = {};
            config.nuclearCodes.offsetHours = Parser.parseNumber(config.nuclearCodes.offsetHours,0);
            config.nuclearCodes.text = DEFAULT_NUCLEAR_CODES_TEXT_FORMAT;
         }
         else
         {
            config.nuclearCodes.offsetHours = Parser.parseNumber(config.nuclearCodes.offsetHours,0);
            config.nuclearCodes.text = Boolean(config.nuclearCodes.text) ? config.nuclearCodes.text : DEFAULT_NUCLEAR_CODES_TEXT_FORMAT;
         }
         if(!config.eventTimer)
         {
            config.eventTimer = {};
            config.eventTimer.showWithDurationBelowMinutes = Parser.parseNumber(config.eventTimer.showWithDurationBelowMinutes,5);
            config.eventTimer.eventTimestamps = [20,40,60];
            config.eventTimer.text = DEFAULT_EVENT_TIMER_TEXT_FORMAT;
         }
         else
         {
            config.eventTimer.showWithDurationBelowMinutes = Parser.parseNumber(config.eventTimer.showWithDurationBelowMinutes,5);
            config.eventTimer.eventTimestamps = Boolean(config.eventTimer.eventTimestamps) ? config.eventTimer.eventTimestamps : [20,40,60];
            config.eventTimer.text = Boolean(config.eventTimer.text) ? config.eventTimer.text : DEFAULT_EVENT_TIMER_TEXT_FORMAT;
         }
         if(!config.miniSeason)
         {
            config.miniSeason = {};
            config.miniSeason.hideIfInactive = false;
            config.miniSeason.hideIfRewardsClaimed = false;
            config.miniSeason.activeText = DEFAULT_MINISEASON_ACTIVE_FORMAT;
            config.miniSeason.inactiveText = DEFAULT_MINISEASON_INACTIVE_FORMAT;
         }
         else
         {
            config.miniSeason.hideIfInactive = Boolean(config.miniSeason.hideIfInactive);
            config.miniSeason.hideIfRewardsClaimed = Boolean(config.miniSeason.hideIfRewardsClaimed);
            config.miniSeason.activeText = Boolean(config.miniSeason.activeText) ? config.miniSeason.activeText : DEFAULT_MINISEASON_ACTIVE_FORMAT;
            config.miniSeason.inactiveText = Boolean(config.miniSeason.inactiveText) ? config.miniSeason.inactiveText : DEFAULT_MINISEASON_INACTIVE_FORMAT;
         }
         if(!config.verdantSeason)
         {
            config.verdantSeason = {};
            config.verdantSeason.hideEndedSeasonAfter = 30;
            config.verdantSeason.activeText = DEFAULT_VERDANT_SEASON_ACTIVE_FORMAT;
            config.verdantSeason.endedText = DEFAULT_VERDANT_SEASON_ENDED_FORMAT;
         }
         else
         {
            config.verdantSeason.hideEndedSeasonAfter = Parser.parseNumber(config.verdantSeason.hideEndedSeasonAfter,30);
            config.verdantSeason.activeText = Boolean(config.verdantSeason.activeText) ? config.verdantSeason.activeText : DEFAULT_VERDANT_SEASON_ACTIVE_FORMAT;
            config.verdantSeason.endedText = Boolean(config.verdantSeason.endedText) ? config.verdantSeason.endedText : DEFAULT_VERDANT_SEASON_ENDED_FORMAT;
         }
         if(!config.fishingSeason)
         {
            config.fishingSeason = {};
            config.fishingSeason.text = DEFAULT_FISHING_SEASON_TEXT1_FORMAT + "\n" + DEFAULT_FISHING_SEASON_TEXT2_FORMAT;
            config.fishingSeason.offsetHours = 0;
            config.fishingSeason.caught = DEFAULT_FISHING_SEASON_CAUGHT;
            config.fishingSeason.hideIfCaught = false;
         }
         else
         {
            var lines:int = 0;
            var fishText:String = "";
            for(var key in config.fishingSeason)
            {
               if(key.indexOf("text") >= 0)
               {
                  if(config.fishingSeason[key])
                  {
                     if(lines > 0)
                     {
                        fishText += "\n";
                     }
                     fishText += config.fishingSeason[key];
                     lines++;
                  }
               }
            }
            if(lines > 0)
            {
               config.fishingSeason.text = fishText;
            }
            else
            {
               config.fishingSeason.text = DEFAULT_FISHING_SEASON_TEXT1_FORMAT + "\n" + DEFAULT_FISHING_SEASON_TEXT2_FORMAT;
            }
            config.fishingSeason.offsetHours = Parser.parseNumber(config.fishingSeason.offsetHours,0);
            config.fishingSeason.caught = Boolean(config.fishingSeason.caught) && config.fishingSeason.caught.length == 2 ? config.fishingSeason.caught : DEFAULT_FISHING_SEASON_CAUGHT;
            config.fishingSeason.hideIfCaught = Boolean(config.fishingSeason.hideIfCaught);
         }
         if(!config.siloCooldowns)
         {
            config.siloCooldowns = {};
            config.siloCooldowns.showReadySilos = false;
            config.siloCooldowns.text = DEFAULT_SILO_COOLDOWNS_FORMAT;
            config.siloCooldowns.textSilo = DEFAULT_SILO_COOLDOWNS_SINGLE_FORMAT;
            config.siloCooldowns.textSiloReady = DEFAULT_SILO_COOLDOWNS_READY_FORMAT;
            config.siloCooldowns.siloNames = DEFAULT_SILO_NAMES;
         }
         else
         {
            config.siloCooldowns.showReadySilos = Boolean(config.siloCooldowns.showReadySilos);
            config.siloCooldowns.text = Boolean(config.siloCooldowns.text) ? config.siloCooldowns.text : DEFAULT_SILO_COOLDOWNS_FORMAT;
            config.siloCooldowns.textSilo = Boolean(config.siloCooldowns.textSilo) ? config.siloCooldowns.textSilo : DEFAULT_SILO_COOLDOWNS_SINGLE_FORMAT;
            config.siloCooldowns.textSiloReady = Boolean(config.siloCooldowns.textSiloReady) ? config.siloCooldowns.textSiloReady : DEFAULT_SILO_COOLDOWNS_READY_FORMAT;
            config.siloCooldowns.siloNames = Boolean(config.siloCooldowns.siloNames) && config.siloCooldowns.siloNames is Array && config.siloCooldowns.siloNames.length == 3 ? config.siloCooldowns.siloNames : DEFAULT_SILO_NAMES;
         }
         if(!config.smiley)
         {
            config.smiley = {};
            config.smiley.offsetHours = 0;
            config.smiley.hideIfVisitedThisWeek = false;
            config.smiley.visitedText = DEFAULT_SMILEY_VISITED_FORMAT;
            config.smiley.notVisitedText = DEFAULT_SMILEY_NOT_VISITED_FORMAT;
         }
         else
         {
            config.smiley.offsetHours = Parser.parseNumber(config.smiley.offsetHours,0);
            config.smiley.hideIfVisitedThisWeek = Boolean(config.smiley.hideIfVisitedThisWeek);
            config.smiley.visitedText = Boolean(config.smiley.visitedText) ? config.smiley.visitedText : DEFAULT_SMILEY_VISITED_FORMAT;
            config.smiley.notVisitedText = Boolean(config.smiley.notVisitedText) ? config.smiley.notVisitedText : DEFAULT_SMILEY_NOT_VISITED_FORMAT;
         }
         if(!config.uninvitedGuest)
         {
            config.uninvitedGuest = {};
            config.uninvitedGuest.hideAfter = 30;
            config.uninvitedGuest.text = DEFAULT_UNINVITED_GUEST_FORMAT;
            config.uninvitedGuest.textArrived = DEFAULT_UNINVITED_GUEST_ARRIVED_FORMAT;
         }
         else
         {
            config.uninvitedGuest.hideAfter = Parser.parseNumber(config.uninvitedGuest.hideAfter,30);
            config.uninvitedGuest.text = Boolean(config.uninvitedGuest.text) ? config.uninvitedGuest.text : DEFAULT_UNINVITED_GUEST_FORMAT;
            config.uninvitedGuest.textArrived = Boolean(config.uninvitedGuest.textArrived) ? config.uninvitedGuest.textArrived : DEFAULT_UNINVITED_GUEST_ARRIVED_FORMAT;
         }
         if(!config.activeInfestation)
         {
            config.activeInfestation = {};
            config.activeInfestation.hideEndedInfestationAfter = 30;
            config.activeInfestation.showPossibleLocations = true;
            config.activeInfestation.showOnlyLocations = false;
            config.activeInfestation.text = DEFAULT_ACTIVE_INFESTATION_FORMAT;
            config.activeInfestation.textEnded = DEFAULT_ACTIVE_INFESTATION_ENDED_FORMAT;
            config.activeInfestation.textLocations = DEFAULT_ACTIVE_INFESTATION_LOCATIONS_FORMAT;
            config.activeInfestation.locationsDelimiter = DEFAULT_ACTIVE_INFESTATION_DELIMITER;
            config.activeInfestation.soundNotify = DEFAULT_ACTIVE_INFESTATION_NOTIFY_SOUND;
         }
         else
         {
            config.activeInfestation.hideEndedInfestationAfter = Parser.parseNumber(config.activeInfestation.hideEndedInfestationAfter,30);
            config.activeInfestation.showPossibleLocations = Boolean(config.activeInfestation.showPossibleLocations);
            config.activeInfestation.showOnlyLocations = Boolean(config.activeInfestation.showOnlyLocations) && config.activeInfestation.showPossibleLocations;
            config.activeInfestation.text = Boolean(config.activeInfestation.text) ? config.activeInfestation.text : DEFAULT_ACTIVE_INFESTATION_FORMAT;
            config.activeInfestation.textEnded = Boolean(config.activeInfestation.textEnded) ? config.activeInfestation.textEnded : DEFAULT_ACTIVE_INFESTATION_ENDED_FORMAT;
            config.activeInfestation.textLocations = Boolean(config.activeInfestation.textLocations) ? config.activeInfestation.textLocations : DEFAULT_ACTIVE_INFESTATION_LOCATIONS_FORMAT;
            config.activeInfestation.locationsDelimiter = Boolean(config.activeInfestation.locationsDelimiter) ? config.activeInfestation.locationsDelimiter : DEFAULT_ACTIVE_INFESTATION_DELIMITER;
            config.activeInfestation.soundNotify = config.activeInfestation.soundNotify === false ? false : (Boolean(config.activeInfestation.soundNotify) ? String(config.activeInfestation.soundNotify) : DEFAULT_ACTIVE_INFESTATION_NOTIFY_SOUND);
         }
         if(!config.showOnlyTrackedChallenges)
         {
            config.showOnlyTrackedChallenges = {};
         }
         else if(config.showOnlyTrackedChallenges.appalachia == null && config.showOnlyTrackedChallenges.world != null)
         {
            config.showOnlyTrackedChallenges.appalachia = config.showOnlyTrackedChallenges.world;
         }
         if(!config.showSubChallenges)
         {
            config.showSubChallenges = {};
         }
         else if(config.showSubChallenges.appalachia == null && config.showSubChallenges.world != null)
         {
            config.showSubChallenges.appalachia = config.showSubChallenges.world;
         }
         if(!config.countdownTimerForEvents)
         {
            config.countdownTimerForEvents = {};
            config.countdownTimerForEvents.enabled = false;
         }
         else
         {
            config.countdownTimerForEvents.enabled = Boolean(config.countdownTimerForEvents.enabled);
            if(!config.countdownTimerForEvents.events)
            {
               config.countdownTimerForEvents.events = {};
            }
         }
         if(!config.eventSoundNotify)
         {
            config.eventSoundNotify = {};
            config.eventSoundNotify.enabled = false;
         }
         else
         {
            config.eventSoundNotify.enabled = Boolean(config.eventSoundNotify.enabled);
            config.eventSoundNotify.defaultSound = Boolean(config.eventSoundNotify.defaultSound) ? String(config.eventSoundNotify.defaultSound) : DEFAULT_EVENT_NOTIFY_SOUND;
            if(!config.eventSoundNotify.events)
            {
               config.eventSoundNotify.events = {};
            }
            else
            {
               for(var event in config.eventSoundNotify.events)
               {
                  if(config.eventSoundNotify.events[event] === true)
                  {
                     config.eventSoundNotify.events[event] = config.eventSoundNotify.defaultSound;
                  }
               }
            }
         }
         if(!config.displayData)
         {
            config.displayData = [];
            config.displayData.push("showVersion");
         }
         else
         {
            for(var i in config.displayData)
            {
               if(config.displayData[i] == "challenges:world")
               {
                  config.displayData[i] = "challenges:appalachia";
               }
               else if(config.displayData[i] == "events:worldEvent")
               {
                  config.displayData[i] = "events:activity";
               }
            }
         }
         if(!config.customColors)
         {
            config.customColors = {};
         }
         config.customColors.xpBar = config.xpBar.barColor != null ? config.xpBar.barColor : config.customColors.xpBar;
         config.customColors.showXPBar = config.xpBar.textColor != null ? config.xpBar.textColor : config.customColors.showXPBar;
         config.customColors.petXpBar = config.petXpBar.barColor != null ? config.petXpBar.barColor : config.customColors.petXpBar;
         config.customColors.showPetXPBar = config.petXpBar.textColor != null ? config.petXpBar.textColor : config.customColors.showPetXPBar;
         config.customColors.scoreBar = config.scoreBar.barColor != null ? config.scoreBar.barColor : config.customColors.scoreBar;
         config.customColors.showScoreBar = config.scoreBar.textColor != null ? config.scoreBar.textColor : config.customColors.showScoreBar;
         config.customColors.minervaAvailable = config.minerva.availableColor != null ? config.minerva.availableColor : config.customColors.minervaAvailable;
         config.customColors.minervaNotAvailable = config.minerva.notAvailableColor != null ? config.minerva.notAvailableColor : config.customColors.minervaNotAvailable;
         config.customColors.showNuclearCodes = config.nuclearCodes.color != null ? config.nuclearCodes.color : config.customColors.showNuclearCodes;
         config.customColors.showEventTimer = config.eventTimer.color != null ? config.eventTimer.color : config.customColors.showEventTimer;
         config.customColors.miniSeasonActive = config.miniSeason.activeColor != null ? config.miniSeason.activeColor : config.customColors.miniSeasonActive;
         config.customColors.miniSeasonInactive = config.miniSeason.inactiveColor != null ? config.miniSeason.inactiveColor : config.customColors.miniSeasonInactive;
         config.customColors.verdantSeasonActive = config.verdantSeason.activeColor != null ? config.verdantSeason.activeColor : config.customColors.verdantSeasonActive;
         config.customColors.verdantSeasonEnded = config.verdantSeason.endedColor != null ? config.verdantSeason.endedColor : config.customColors.verdantSeasonEnded;
         config.customColors.showFishingSeason = config.fishingSeason.color != null ? config.fishingSeason.color : config.customColors.showFishingSeason;
         config.customColors.showSiloCooldowns = config.siloCooldowns.color != null ? config.siloCooldowns.color : config.customColors.showSiloCooldowns;
         config.customColors.smileyVisited = config.smiley.visitedColor != null ? config.smiley.visitedColor : config.customColors.smileyVisited;
         config.customColors.smileyNotVisited = config.smiley.notVisitedColor != null ? config.smiley.notVisitedColor : config.customColors.smileyNotVisited;
         config.customColors.showUninvitedGuest = config.uninvitedGuest.color != null ? config.uninvitedGuest.color : config.customColors.showUninvitedGuest;
         config.customColors.showActiveInfestation = config.activeInfestation.color != null ? config.activeInfestation.color : config.customColors.showActiveInfestation;
         config.customColors.infestationLocations = config.activeInfestation.locationsColor != null ? config.activeInfestation.locationsColor : config.customColors.infestationLocations;
         config.customColors.appalachia = config.customColors.world != null ? config.customColors.world : config.customColors.appalachia;
         config.customColors.activity = config.customColors.worldEvent != null ? config.customColors.worldEvent : config.customColors.activity;
         for(var color in config.customColors)
         {
            config.customColors[color] = Parser.parseNumber(config.customColors[color],config.textColor);
         }
         if(!config.customEventChallengeColors)
         {
            config.customEventChallengeColors = {};
            config.customEventChallengeColors.keys = [];
         }
         else
         {
            var keys:Array = [];
            for(color in config.customEventChallengeColors)
            {
               config.customEventChallengeColors[color] = Parser.parseNumber(config.customEventChallengeColors[color],config.textColor);
               keys.push(color);
            }
            config.customEventChallengeColors.keys = keys;
         }
         config.hideEventsState = getState(config.hideEventsState);
         if(!config.hideEvents)
         {
            config.hideEvents = [];
         }
         else
         {
            for(i in config.hideEvents)
            {
               config.hideEvents[i] = config.hideEvents[i].toLowerCase();
            }
         }
         config.hideChallengesState = getState(config.hideChallengesState);
         if(!config.hideChallenges)
         {
            config.hideChallenges = [];
         }
         else
         {
            for(i in config.hideChallenges)
            {
               config.hideChallenges[i] = config.hideChallenges[i].toLowerCase();
            }
         }
         config.HUDModesState = getState(config.HUDModesState);
         if(!config.HUDModes)
         {
            config.HUDModes = [];
         }
         config.HUDModesMap = new Dictionary();
         for each(var mode in config.HUDModes)
         {
            config.HUDModesMap[mode] = true;
         }
         _config = config;
         return _config;
      }
      
      private static function getState(data:Object) : String
      {
         if(!data)
         {
            return STATE_HIDDEN;
         }
         if(data.toLowerCase() == STATE_SHOWN)
         {
            return STATE_SHOWN;
         }
         return STATE_HIDDEN;
      }
   }
}

