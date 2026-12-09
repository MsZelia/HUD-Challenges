package
{
   import Shared.*;
   import Shared.AS3.*;
   import Shared.AS3.Data.*;
   import Shared.AS3.Events.*;
   import com.adobe.serialization.json.*;
   import fl.motion.*;
   import flash.display.*;
   import flash.events.*;
   import flash.filters.*;
   import flash.geom.*;
   import flash.net.*;
   import flash.system.*;
   import flash.text.*;
   import flash.ui.*;
   import flash.utils.*;
   import scaleform.gfx.*;
   import utils.*;
   
   public class HUDChallenges extends MovieClip
   {
      
      public static const MOD_NAME:String = "HUDChallenges";
      
      public static const MOD_VERSION:String = "1.7.2";
      
      public static const FULL_MOD_NAME:String = MOD_NAME + " " + MOD_VERSION;
      
      public static const CONFIG_FILE:String = "../HUDChallenges.json";
      
      public static const CHALLENGES_DATA_FILE:String = "../ChallengeData.ini";
      
      public static const CONFIG_RELOAD_TIME:uint = 10100;
      
      public static const DATA_RELOAD_TIME:uint = 30000;
      
      private static const DATA_SEPARATOR:String = "separator";
      
      private static const DATA_EMPTY_SPACE:String = "emptyspace";
      
      private static const DATA_TEXT:String = "text";
      
      private static const DATA_CHALLENGES:String = "challenges";
      
      private static const DATA_EVENTS:String = "events";
      
      private static const DATA_POSITION_X:String = "positionX";
      
      private static const DATA_POSITION_Y:String = "positionY";
      
      private static const DATA_Y_SPACING:String = "ySpacing";
      
      private static const DATA_ALIGN:String = "textAlign";
      
      private static const DATA_SIZE:String = "textSize";
      
      private static const STRING_TEXT:String = "{text}";
      
      private static const STRING_TIME:String = "{time}";
      
      private static const STRING_LOCATION:String = "{location}";
      
      private static const STRING_LOCATIONS:String = "{locations}";
      
      private static const STRING_LIST:String = "{list}";
      
      private static const STRING_MUTATION:String = "{mutation}";
      
      private static const STRING_PARTICIPANTS:String = "{participants}";
      
      private static const STRING_TIME_IN_SECONDS:String = "{timeInSeconds}";
      
      private static const STRING_TIME_IN_MINUTES:String = "{timeInMinutes}";
      
      private static const STRING_CURRENT_VALUE:String = "{currentValue}";
      
      private static const STRING_THRESHOLD_VALUE:String = "{thresholdValue}";
      
      private static const STRING_PROGRESS:String = "{progress}";
      
      private static const STRING_LAST_CHANGE_VALUE:String = "{lastChangeValue}";
      
      private static const STRING_CURRENT_LEVEL:String = "{currentLevel}";
      
      private static const STRING_CURRENT_RANK:String = "{currentRank}";
      
      private static const STRING_CURRENT_BOOST:String = "{currentBoost}";
      
      private static const STRING_DAILY_EXPIRE:String = "{dailyExpireTime}";
      
      private static const STRING_WEEKLY_EXPIRE:String = "{weeklyExpireTime}";
      
      private static const STRING_DAILY_PROGRESS:String = "{dailyProgress}";
      
      private static const STRING_WEEKLY_PROGRESS:String = "{weeklyProgress}";
      
      private static const STRING_MONTHLY_EXPIRE:String = "{monthlyExpireTime}";
      
      private static const STRING_MONTHLY_PROGRESS:String = "{monthlyProgress}";
      
      private static const STRING_EVENTS_EXPIRE:String = "{eventsExpireTime}";
      
      private static const STRING_EVENTS_PROGRESS:String = "{eventsProgress}";
      
      private static const STRING_SEASONAL_EXPIRE:String = "{seasonalExpireTime}";
      
      private static const STRING_SEASONAL_PROGRESS:String = "{seasonalProgress}";
      
      private static const STRING_TIME_ZERO:String = "00:00";
      
      private static const STRING_CODE_ALPHA:String = "{codeAlpha}";
      
      private static const STRING_CODE_BRAVO:String = "{codeBravo}";
      
      private static const STRING_CODE_CHARLIE:String = "{codeCharlie}";
      
      private static const STRING_REGION:String = "{region}";
      
      private static const STRING_XP:String = "{xp}";
      
      private static const STRING_XP_BANK:String = "{xpBank}";
      
      private static const STRING_DAYS:String = "{d}";
      
      private static const STRING_HOURS:String = "{h}";
      
      private static const STRING_MINUTES:String = "{m}";
      
      private static const STRING_SECONDS:String = "{s}";
      
      private static const STRING_MONTH:String = "{month}";
      
      private static const STRING_FISH:String = "{fish}";
      
      private static const STRING_REGION1:String = "{region1}";
      
      private static const STRING_REGION2:String = "{region2}";
      
      private static const STRING_CAUGHT:String = "{caught}";
      
      private static const STRING_END_TIME:String = "{endTime}";
      
      private static const STRING_SILO_NAME:String = "{siloName}";
      
      private static const STRING_SILO_COOLDOWNS:String = "{siloCooldowns}";
      
      private static const STRING_GOLD:String = "{gold}";
      
      private static const STRING_AMOUNT:String = "{amount}";
      
      private static const STRING_HUDMODE:String = "{HUDMode}";
      
      private static const TITLE_HUDMENU:String = "HUDMenu";
      
      private static const MAIN_MENU:String = "MainMenu";
      
      private static const SOCIAL_MENU:String = "SocialMenu";
      
      private static const CHALLENGE_TYPE_DAILY:uint = 0;
      
      private static const CHALLENGE_TYPE_WEEKLY:uint = 1;
      
      private static const CHALLENGE_TYPE_MONTHLY:uint = 3;
      
      private static const CHALLENGE_TYPE_EVENTS:uint = 4;
      
      private static const CHALLENGE_TYPE_SEASONAL:uint = 5;
      
      private static const ACTIVITY_TYPE_PUBLIC_EVENT:uint = 1;
      
      private static const ACTIVITY_TYPE_WORLD_EVENT:uint = 2;
      
      private static const ACTIVITY_TYPE_MUTATED_EVENT:uint = 5;
      
      private static const ACTIVITY_TYPE_INFESTATION:uint = 8;
      
      private static const ACTIVITY_LABEL_MUTATED_EVENT:String = "$DailyOps_Header_Mutation";
      
      private static const ACTIVITY_LABEL_EVENT_STATS:String = "$STATS";
      
      private static const ACTIVITY_LABEL_EVENT_PARTICIPANTS:String = "$Participants";
      
      private static const FILTER_RECENT_ACTIVITY_TYPES:Array = [1,2,5,6,8,9];
      
      private static const FILTER_EVENTS:Object = {
         "publicEvent":1,
         "activity":2,
         "mutatedEvent":5,
         "caravan":6,
         "infestation":8,
         "hideout":9
      };
      
      private static const FILTER_EVENTS_BY_ID:Object = {
         "1":"publicEvent",
         "2":"activity",
         "5":"mutatedEvent",
         "6":"caravan",
         "8":"infestation",
         "9":"hideout"
      };
      
      private static const FILTER_CHALLENGE:Object = [{
         "name":"daily",
         "type":0,
         "category":8
      },{
         "name":"weekly",
         "type":1,
         "category":8
      },{
         "name":"monthly",
         "type":3,
         "category":8
      },{
         "name":"events",
         "type":4,
         "category":8
      },{
         "name":"seasonal",
         "type":5,
         "category":8
      },{
         "name":"character",
         "type":2,
         "category":0
      },{
         "name":"survival",
         "type":2,
         "category":1
      },{
         "name":"combat",
         "type":2,
         "category":4
      },{
         "name":"social",
         "type":2,
         "category":5
      },{
         "name":"appalachia",
         "type":2,
         "category":6
      },{
         "name":"fishing",
         "type":2,
         "category":9
      },{
         "name":"burning_springs",
         "type":2,
         "category":10
      },{
         "name":"pets",
         "type":2,
         "category":11
      },{
         "name":"skyline_valley",
         "type":2,
         "category":12
      }];
      
      private static const STRING_SEASONAL_EVENT:String = "seasonalEvent";
      
      private static const SEASONAL_EVENTS:Object = {
         "papermaphover_mothmancult _1024.dds":true,
         "papermaphover_mischiefnight_reloaded_1024.dds":true,
         "papermaphover_meatweek_1024.dds":true,
         "papermaphover_invaders_1024.dds":true,
         "papermaphover_fasnacht_1024.dds":true,
         "papermaphover_bigbloom_1024.dds":true
      };
      
      private static const STRING_NUKE_EVENT:String = "nukeEvent";
      
      private static const NUKE_EVENTS:Object = {
         "papermaphover_scorchedearth_1024.dds":true,
         "papermaphover_colossus_1024.dds":true,
         "papermaphover_seismicactivity_1024.dds":true,
         "papermaphover_neurologicalwarfare_1024.dds":true
      };
      
      private static const HUDTOOLS_MENU_TOGGLE_VISIBILITY:String = MOD_NAME + "_TOGGLE_VISIBILITY";
      
      private static const HUDTOOLS_MENU_HIDE:String = MOD_NAME + "_HIDE";
      
      private static const HUDTOOLS_MENU_RELOAD_CONFIG:String = MOD_NAME + "_RELOAD_CONFIG";
      
      private static const MONTHS_NAMES:Array = ["January","February","March","April","May","June","July","August","September","October","November","December"];
      
      private static const REGION_INITIALS:Array = ["AH","BS","CB","TF","TM","SD","SV","TV"];
      
      private static const REGION_NAMES:Array = ["$REGION_ASH_HEAP","$REGION_BURNING_SPRINGS","$REGION_CRANBERRY_BOG","$REGION_THE_FOREST","$REGION_THE_MIRE","$REGION_SAVAGE_DIVIDE","$REGION_SKYLINE_VALLEY","$REGION_TOXIC_VALLEY"];
      
      private static const FISH_NAMES:Array = ["Banded Axolotl","Charcoal Axolotl","Clay Axolotl","Dotted Axolotl","Pink Axolotl","Purple Axolotl","Scaled Axolotl","Shadow Axolotl","Speckled Axolotl","Spotted Axolotl","Stone Axolotl","Striped Axolotl"];
      
      private static const QUEST_ID_DEATH_FROM_ABOVE:uint = 2953065;
      
      private static const QUEST_ID_MISSION_COUNTDOWN:uint = 4064170;
      
      private static const SILO_POSITIONS:Array = [{
         "x":0.711506,
         "y":0.446575
      },{
         "x":0.63562,
         "y":0.143979
      },{
         "x":0.552305,
         "y":0.65386
      }];
      
      private static const SILO_IDS:Array = ["0","1","2"];
      
      private static const SMILEY_LOCALIZED:* = /(Smiley|Sonrisas|Śmieszek|Sorridente|Смайли|スマイリー|스마일리|诡异微笑|笑臉)/;
      
      private static const SMILEY_TIMESTAMP:Number = 1766361600;
      
      private static const DEFAULT_DATA_FILE_OBJECT:Object = {
         "siloCooldowns":{},
         "smileyTrades":{}
      };
      
      private static const CURRENCY_TYPE_GOLD_BULLION:uint = 4;
      
      private static const MINERVA_TIMESTAMP:Number = 1725897600;
      
      private static const MINERVA_TIMESTAMP_LIST:Number = 12;
      
      private static const SECONDS_IN_DAY:Number = 86400;
      
      private static const SECONDS_IN_WEEK:Number = 604800;
      
      private static const SECONDS_IN_3_HOURS:Number = 10800;
      
      private static const SECONDS_IN_16_HOURS:Number = 57600;
      
      private static const NUCLEAR_CODES_TIMESTAMP:Number = 1788480000;
      
      private static const NUCLEAR_CODE:String = "541637043868811082732426759596495180575192177003190806867939409095473432331647559379360282810778955094715401111443821877916779364691188767941208455967179302025258814269177276827044468110327695103227736576310606400062697672011770547250771475542781784820187394508710628512203928480953520316121881244759217576230732515712821527170860849743383566941210521004030650247271357653739560950161553533035599790677901611816224935501489675767275314376925939786868368012821523123380706842763574955196113891651635036316223724782766254835288444104281553097772821648870563775422057503886394594102506014586374243351039404134580027461199236061903031218888719855527099941619644470636930406084300073370389262887831524870850600071317464224746158610523237625148760102369691000588753006715856385632986324143220526823172149341694997969441377674392568367817123764754380474534236837041387550556910676818592042632824753645717497075391179264053382463838145910561398408079133733215794908016006424983771496054605999511198577971550861719616682197346244081513184600679211054558936209425207196942090930903400898406659852492920791672676850102212076908994429639159931812270360855722162113257066671209529160686528387147275610606607843847076129070436818626587989650402606629849601530614";
      
      private static const NUCLEAR_CODE_COMBINATIONS:int = 99999999;
      
      private static const VERDANT_SEASON_BEGIN:* = /It's a verdant season in .*! Enjoy the abundance!/;
      
      private static const VERDANT_SEASON_END:* = /The verdant season in .* has ended./;
      
      private static const VERDANT_SEASON_BEGIN_LOCALIZED:* = {
         "en":/It's a verdant season in .*! Enjoy the abundance!/,
         "fr":/Une saison verdoyante a commencé dans .* ! Profitez de l'abondance !/,
         "es":/¡Es temporada verde en .*! ¡Disfruta de la abundancia!/,
         "esmx":/¡Es temporada verde en .*! ¡Disfruta de la abundancia!/,
         "de":/In .* hat die fruchtbare Saison begonnen! Genieße den Überfluss!/,
         "it":/Stagione della fioritura iniziata in questa regione: .*! Goditi l'abbondanza!/,
         "pl":/.* świętuje sezon urodzaju! Korzystaj z bogactwa zbiorów!/,
         "ptbr":/Chegou a estação verdejante em .*! Desfrute da abundância!/,
         "ru":/Зеленый сезон в регионе .*! Наслаждайтесь изобилием!/,
         "ja":/.*が緑の季節に入りました！ 豊かな緑をお楽しみください！/,
         "ko":/.*에 푸른 계절이 찾아왔습니다! 풍요를 만끽하세요!/,
         "zhhans":/现在的.*正处于繁茂季节！享受丰收吧！/,
         "zhhant":/.*已經到了繁茂季節！好好享受這片富饒吧！/
      };
      
      private static const VERDANT_SEASON_END_LOCALIZED:* = {
         "en":/The verdant season in .* has ended./,
         "fr":/La saison verdoyante dans .* est terminée./,
         "es":/Ha terminado la temporada verde en .*./,
         "esmx":/Terminó la temporada verde en .*./,
         "de":/Die fruchtbare Saison in .* ist vorüber./,
         "it":/Stagione della fioritura terminata in questa regione: .*./,
         "pl":/.* wita koniec sezonu urodzaju./,
         "ptbr":/A estação verdejante em .* acabou./,
         "ru":/Зеленый сезон в регионе .* закончился./,
         "ja":/.*の緑の季節が終わりました/,
         "ko":/.*의 푸른 계절이 끝났습니다./,
         "zhhans":/.*的繁茂季节结束了。/,
         "zhhant":/.*的繁茂季節結束了。/
      };
      
      private static const UNINVITED_GUEST_MESSAGE_LOCALIZED:* = {
         "en":/A creature from the forest draws near.../,
         "fr":/Une créature de la forêt approche.../,
         "es":/Una criatura del bosque se aproxima.../,
         "esmx":/Una criatura del bosque se aproxima.../,
         "de":/Ein Geschöpf des Waldes ist im Anmarsch .../,
         "it":/Una creatura della foresta si avvicina.../,
         "pl":/Stworzenie z lasu się zbliża.../,
         "ptbr":/Uma criatura da floresta se aproxima.../,
         "ru":/Существо из леса приближается.../,
         "ja":/森の生き物が近づいてくる…/,
         "ko":/숲속의 생물체가 가까이 다가옵니다.../,
         "zhhans":/一只来自森林的生物正在靠近....../,
         "zhhant":/一隻來自森林裡的生物正悄悄靠近....../
      };
      
      private static const UNINVITED_GUEST_ARRIVED_MESSAGE_LOCALIZED:* = {
         "en":/An uninvited guest has arrived.../,
         "fr":/Un invité imprévu est arrivé.../,
         "es":/Ha llegado un invitado sorpresa.../,
         "esmx":/Llegó un invitado sorpresa.../,
         "de":/Ein unerwünschter Gast ist eingetroffen .../,
         "it":/È arrivato un ospite indesiderato.../,
         "pl":/Przybył nieproszony gość.../,
         "ptbr":/Chegou um alguém indesejado.../,
         "ru":/Прибыл незваный гость.../,
         "ja":/招かれざる客が来たようだ…/,
         "ko":/불청객이 도착했습니다.../,
         "zhhans":/某位不速之客已经到来....../,
         "zhhant":/不速之客現身了....../
      };
      
      private static const LANGUAGES:Array = ["en","es","esmx","fr","de","it","pl","ptbr","ru","ja","ko","zhhans","zhhant"];
      
      private static const LOCALE_TEST:* = {
         "Lost":"en",
         "Has perdido":"es",
         "Perdiste":"esmx",
         "Perdu":"fr",
         "Verloren":"de",
         "Persi":"it",
         "Tracisz":"pl",
         "Perdidos":"ptbr",
         "Потеряно":"ru",
         "ロスト":"ja",
         "로스트":"ko",
         "损失":"zhhans",
         "損失":"zhhant"
      };
      
      private var FISHING_SEASONS:Array = [{
         "month":0,
         "fish":1,
         "region1":5,
         "region2":1
      },{
         "month":1,
         "fish":4,
         "region1":2,
         "region2":3
      },{
         "month":2,
         "fish":2,
         "region1":6,
         "region2":7
      },{
         "month":3,
         "fish":3,
         "region1":1,
         "region2":4
      },{
         "month":4,
         "fish":5,
         "region1":2,
         "region2":6
      },{
         "month":5,
         "fish":0,
         "region1":4,
         "region2":7
      },{
         "month":6,
         "fish":6,
         "region1":3,
         "region2":0
      },{
         "month":7,
         "fish":11,
         "region1":4,
         "region2":6
      },{
         "month":8,
         "fish":7,
         "region1":0,
         "region2":7
      },{
         "month":9,
         "fish":9,
         "region1":5,
         "region2":7
      },{
         "month":10,
         "fish":8,
         "region1":2,
         "region2":3
      },{
         "month":11,
         "fish":10,
         "region1":0,
         "region2":7
      }];
      
      private var INFESTATION_LOCATIONS:Array = [{
         "text":"Aaronholt Homestead",
         "x":0.2989081740379333,
         "y":0.0637967437505722,
         "markerID":16741
      },{
         "text":"AMS Testing Site",
         "x":0.2988991737365723,
         "y":0.7119367718696594,
         "markerID":3742198
      },{
         "text":"Appalachian Antiques",
         "x":0.7891989946365356,
         "y":0.675908088684082,
         "markerID":45523
      },{
         "text":"Beckley",
         "x":0.1726222187280655,
         "y":0.6642710566520691,
         "markerID":45623
      },{
         "text":"Berkeley Springs",
         "x":0.806221067905426,
         "y":0.3627200126647949,
         "markerID":396485
      },{
         "text":"Bolton Greens",
         "x":0.5703281760215759,
         "y":0.3018859922885895,
         "markerID":617144
      },{
         "text":"Brim Quarry",
         "x":0.2264306098222733,
         "y":0.5876491665840149,
         "markerID":3959290
      },{
         "text":"Charleston Trainyard",
         "x":0.3159781396389,
         "y":0.5136355757713318,
         "markerID":1100961
      },{
         "text":"Dyer Chemical",
         "x":0.9015149474143982,
         "y":0.2923915386199951,
         "markerID":341971
      },{
         "text":"Fort Defiance",
         "x":0.7633997201919556,
         "y":0.6813845038414,
         "markerID":16738
      },{
         "text":"Grafton Steel",
         "x":0.5861498713493347,
         "y":0.1534660458564758,
         "markerID":447229
      },{
         "text":"Grafton",
         "x":0.4448642432689667,
         "y":0.119108609855175,
         "markerID":450088
      },{
         "text":"Greg\'s Mine Supply",
         "x":0.5050308704376221,
         "y":0.3213384449481964,
         "markerID":597766
      },{
         "text":"Harpers Ferry",
         "x":0.8720114827156067,
         "y":0.41164880990982,
         "markerID":459621
      },{
         "text":"Huntersville",
         "x":0.6806320548057556,
         "y":0.5994973182678223,
         "markerID":466974
      },{
         "text":"Lewisburg",
         "x":0.4291717112064362,
         "y":0.6413661241531372,
         "markerID":591210
      },{
         "text":"Morgantown Trainyard",
         "x":0.487294703722,
         "y":0.2347206473350525,
         "markerID":576849
      },{
         "text":"Morgantown",
         "x":0.5450178384780884,
         "y":0.2413253933191299,
         "markerID":3317063
      },{
         "text":"Mount Blair Trainyard",
         "x":0.2838606536388397,
         "y":0.6613721251487732,
         "markerID":605170
      },{
         "text":"New Appalachian Central Trainyard",
         "x":0.5760658979415894,
         "y":0.4608826041221619,
         "markerID":611124
      },{
         "text":"New Gad",
         "x":0.4322697818279266,
         "y":0.49520057439804,
         "markerID":631368
      },{
         "text":"Palace of the Winding Path",
         "x":0.6643891334533691,
         "y":0.088238701224327,
         "markerID":617056
      },{
         "text":"Pleasant Valley Cabins",
         "x":0.6440085768699646,
         "y":0.36610722541809,
         "markerID":103328
      },{
         "text":"Pleasant Valley Ski Resort",
         "x":0.6439716815948486,
         "y":0.3864994943141937,
         "markerID":102960
      },{
         "text":"Ranger District Office",
         "x":0.8487986326217651,
         "y":0.5988738536834717,
         "markerID":630817
      },{
         "text":"Seneca Rocks Visitor Center",
         "x":0.6607925295829773,
         "y":0.3046977519989014,
         "markerID":3866153
      },{
         "text":"Sons of Dane Compound",
         "x":0.7551337480545044,
         "y":0.2272959053516388,
         "markerID":1089654
      },{
         "text":"Summersville Dam",
         "x":0.3904936015605927,
         "y":0.5408506393432617,
         "markerID":3741247
      },{
         "text":"Summersville Docks",
         "x":0.4073135852813721,
         "y":0.506458044052124,
         "markerID":631316
      },{
         "text":"Sunnytop Ski Lanes",
         "x":0.7205044031143188,
         "y":0.1553768366575241,
         "markerID":1089651
      },{
         "text":"The General\'s Steakhouse",
         "x":0.91383284330368,
         "y":0.5389155745506287,
         "markerID":20585
      },{
         "text":"The Giant Teapot",
         "x":0.2850592136383057,
         "y":0.4777061641216278,
         "markerID":630858
      },{
         "text":"The Whitespring Golf Club",
         "x":0.5238217115402222,
         "y":0.5210681557655334,
         "markerID":631898
      },{
         "text":"Tyler County Fairgrounds",
         "x":0.2545343637466431,
         "y":0.1323051750659943,
         "markerID":662395
      },{
         "text":"Welch",
         "x":0.24394904077053,
         "y":0.6856974363327026,
         "markerID":737068
      }];
      
      private var MONTHS_LOCALIZED:Array = new Array(12);
      
      private var REGION_LOCALIZED:Array = new Array(8);
      
      private var FISH_LOCALIZED:Array = new Array(12);
      
      private var FISH_CAUGHT:Array = new Array(12);
      
      private var _lastRecentActivitiesUpdateTime:Number = 0;
      
      private var _lastChallengeUpdateTime:Number = 0;
      
      private var _lastChallengeUpdateTime2:Number = 0;
      
      private var _lastChallengeUpdateTimestamp:Number = 0;
      
      private var _lastMapUpdateTime:Number = 0;
      
      private var _lastCloudUpdateTime:Number = 0;
      
      private var _lastConfigUpdateTime:Number = 0;
      
      private var _lastRenderTime:Number = 0;
      
      private var _lastXPChange:Number = 0;
      
      private var topLevel:* = null;
      
      private var dummy_tf:TextField;
      
      private var textFormat:TextFormat;
      
      private var textFormatAlignment:TextFormat;
      
      private var timer:Timer;
      
      private var configTimer:Timer;
      
      private var dataTimer:Timer;
      
      private var displayTimer:Timer;
      
      private var lastConfig:String;
      
      private var lastData:String;
      
      private var challengesFileData:Object = DEFAULT_DATA_FILE_OBJECT;
      
      private var HUDModeData:*;
      
      private var AccountInfoData:*;
      
      private var CharacterInfoData:*;
      
      private var CharacterNameData:*;
      
      private var ChallengeData:*;
      
      private var RecentActivitiesData:*;
      
      private var SeasonWidgetData:*;
      
      private var SeasonData:*;
      
      private var HUDMessageProvider:*;
      
      private var UniversalRewardData:*;
      
      private var MapMenuData:*;
      
      private var PetMarkers:*;
      
      private var _challenges:*;
      
      private var _events:Array = [];
      
      private var _eventTimes:* = new Dictionary();
      
      private var challenges_tf:Array = [];
      
      private var challenges_index:int = 0;
      
      private var yOffset:Number = 0;
      
      private var separators:Array = [];
      
      private var daily_secsTilRefresh:Number = 0;
      
      private var weekly_secsTilRefresh:Number = 0;
      
      private var monthly_secsTilRefresh:Number = 0;
      
      private var event_secsTilRefresh:Number = 0;
      
      private var seasonal_secsTilRefresh:Number = 0;
      
      private var daily_TilRefresh:String = "00:00";
      
      private var weekly_TilRefresh:String = "00:00";
      
      private var monthly_TilRefresh:String = "00:00";
      
      private var event_TilRefresh:String = "00:00";
      
      private var seasonal_TilRefresh:String = "00:00";
      
      private var daily_progress:String = "0/0";
      
      private var weekly_progress:String = "0/0";
      
      private var monthly_progress:String = "0/0";
      
      private var event_progress:String = "0/0";
      
      private var seasonal_progress:String = "0/0";
      
      private var scoreBar:Object;
      
      private var xpBar:Object;
      
      private var petXpBar:Object;
      
      private var XPMeter:* = null;
      
      private var isHudMenu:Boolean = true;
      
      private var isInMainMenu:Boolean = true;
      
      private var isSocialMenuShown:Boolean = false;
      
      private var toggleVisibility:Boolean = false;
      
      private var forceHide:Boolean = false;
      
      private var nextY:Number = 0;
      
      private var nextX:Number = 0;
      
      private var nextYSpacing:Number = 0;
      
      private var nextTextSize:Number = 0;
      
      private var nextFormat:TextFormat = null;
      
      private var nextTextAlign:String = "";
      
      private var verdantSeasons:Array = [];
      
      private var _language:String = "";
      
      private var uninvitedGuestTimestamp:Number = 0;
      
      private var uninvitedGuestArrivedTimestamp:Number = 0;
      
      private var hudTools:SharedHUDTools;
      
      private var miniSeasonRewards:int = 0;
      
      private var miniSeasonRewardsClaimed:int = 0;
      
      private var isKeyDownDetected:Object = new Dictionary();
      
      private var regionsLocalized:Boolean = false;
      
      private var inTargetingMode:Boolean = false;
      
      private var lastTargetingModeEnded:Number = 0;
      
      private var isInSilo:int = -1;
      
      private var isDeathFromAboveActive:Boolean = false;
      
      private var isMissionCountdownActive:Boolean = false;
      
      private var nukeTouchdownTimeStarted:Number = 0;
      
      private var isInConversationWithSmiley:Boolean = false;
      
      private var goldBeforeConversationWithSmiley:int = 0;
      
      private var infestationsActive:int = 0;
      
      private var lastInfestationStarted:Number = 0;
      
      private var lastInfestationEnded:Number = 0;
      
      private var lastInfestationEndedFalsePositiveBackup:Number = 0;
      
      private var lastInfestationSoundPlayed:Boolean = false;
      
      private var activeInfestations:Array = [];
      
      private var infestationLocationsLocalized:Boolean = false;
      
      private var players:Array = [];
      
      private var worldEvents:* = new Dictionary();
      
      private var petData:Object = {
         "level":0,
         "currentXP":0,
         "nextLevelXP":1,
         "progress":0
      };
      
      private var requiredLevelUpPetXPMap:* = null;
      
      private var useEndTimeForChallenge:* = null;
      
      private var isLocalPlayerNearSilo:int = -1;
      
      public function HUDChallenges()
      {
         super();
         addEventListener(Event.ADDED_TO_STAGE,this.addedToStageHandler,false,0,true);
         this.HUDModeData = BSUIDataManager.GetDataFromClient("HUDModeData");
         this.AccountInfoData = BSUIDataManager.GetDataFromClient("AccountInfoData");
         this.CharacterInfoData = BSUIDataManager.GetDataFromClient("CharacterInfoData");
         this.CharacterNameData = BSUIDataManager.GetDataFromClient("CharacterNameData");
         this.ChallengeData = BSUIDataManager.GetDataFromClient("ChallengeData");
         this.RecentActivitiesData = BSUIDataManager.GetDataFromClient("RecentActivitiesData");
         this.SeasonWidgetData = BSUIDataManager.GetDataFromClient("SeasonWidgetData");
         this.SeasonData = BSUIDataManager.GetDataFromClient("StaticSeasonData");
         this.HUDMessageProvider = BSUIDataManager.GetDataFromClient("HUDMessageProvider");
         this.UniversalRewardData = BSUIDataManager.GetDataFromClient("UniversalRewardData");
         this.MapMenuData = BSUIDataManager.GetDataFromClient("MapMenuData");
         this.PetMarkers = BSUIDataManager.GetDataFromClient("PetMarkers");
         BSUIDataManager.Subscribe("RecentActivitiesData",this.onRecentActivitiesUpdate);
         BSUIDataManager.Subscribe("MessageEvents",this.onMessageEvent);
         BSUIDataManager.Subscribe("MapMenuData",this.onMapMenuUpdate);
         BSUIDataManager.Subscribe("CloudData",this.onCloudDataUpdate);
         BSUIDataManager.Subscribe("QuestTrackerProvider",this.onQuestTrackerUpdate);
         BSUIDataManager.Subscribe("DialogueData",this.onDialogueUpdate);
         BSUIDataManager.Subscribe("HUDModeData",this.updateVisibility);
         BSUIDataManager.Subscribe("ChallengeData",this.onChallengeDataUpdate);
         BSUIDataManager.Subscribe("SocialMenuData",this.updateIsSocialMenu);
         BSUIDataManager.Subscribe("FanfareData",this.onFanfareDataUpdate);
      }
      
      public static function toString(data:Object) : String
      {
         return new JSONEncoder(data).getString();
      }
      
      public static function ShowHUDMessage(message:String) : void
      {
         GlobalFunc.ShowHUDMessage("[" + FULL_MOD_NAME + "] " + message);
      }
      
      public function ShowOverlayMessage(message:String) : void
      {
         if(this.topLevel && this.topLevel.displayMessage)
         {
            this.topLevel.displayMessage("[" + FULL_MOD_NAME + "] " + message);
         }
      }
      
      public function get language() : String
      {
         if(_language == "")
         {
            var dummy:String = GlobalFunc.LocalizeFormattedString("$LOST");
            _language = LOCALE_TEST[dummy];
            if(_language == null)
            {
               _language = "";
               ShowHUDMessage("Error determining game language!");
            }
         }
         return _language;
      }
      
      public function FormatCountdownTimeString(time:Number) : String
      {
         var timeString:* = "";
         if(time < 0)
         {
            timeString = "T+";
            time = Math.abs(time);
         }
         else
         {
            timeString = "T-";
         }
         return timeString + FormatTimeStringCustom(time);
      }
      
      public function FormatTimeStringCustom(time:Number) : String
      {
         if(!time)
         {
            return STRING_TIME_ZERO;
         }
         var remainingTime:Number = 0;
         var nDays:Number = Math.floor(time / 86400);
         remainingTime = time % 86400;
         var nHours:Number = Math.floor(remainingTime / 3600);
         remainingTime = time % 3600;
         var nMinutes:Number = Math.floor(remainingTime / 60);
         remainingTime = time % 60;
         var nSeconds:Number = Math.floor(remainingTime);
         var timeString:* = "";
         if(nDays > 0)
         {
            timeString = config.formats.timeLong.replace(STRING_DAYS,nDays).replace(STRING_HOURS,GlobalFunc.PadNumber(nHours,2));
         }
         else if(nHours > 0)
         {
            timeString = config.formats.timeMid.replace(STRING_DAYS,"").replace(STRING_HOURS,GlobalFunc.PadNumber(nHours,2));
         }
         else
         {
            timeString = config.formats.timeShort.replace(STRING_DAYS,"").replace(STRING_HOURS,"");
         }
         return timeString.replace(STRING_MINUTES,GlobalFunc.PadNumber(nMinutes,2)).replace(STRING_SECONDS,GlobalFunc.PadNumber(nSeconds,2));
      }
      
      public function addedToStageHandler(event:Event) : *
      {
         this.updateVisibility();
         removeEventListener(Event.ADDED_TO_STAGE,this.addedToStageHandler);
         addEventListener(Event.REMOVED_FROM_STAGE,this.removedFromStageHandler,false,0,true);
         this.topLevel = stage.getChildAt(0);
         if(Boolean(this.topLevel))
         {
            if(getQualifiedClassName(this.topLevel) == TITLE_HUDMENU)
            {
               this.isInMainMenu = false;
               if(this.topLevel.HUDNotificationsGroup_mc != null && this.topLevel.HUDNotificationsGroup_mc.XPMeter_mc != null)
               {
                  this.XPMeter = this.topLevel.HUDNotificationsGroup_mc.XPMeter_mc;
               }
               this.hudTools = new SharedHUDTools(MOD_NAME);
               this.hudTools.RegisterMenu(this.onBuildMenu,this.onSelectMenu);
            }
            else
            {
               this.topLevel = this.topLevel.getChildAt(0);
               this.isHudMenu = false;
               BSUIDataManager.Subscribe("MenuStackData",this.updateIsMainMenu);
               stage.addEventListener(KeyboardEvent.KEY_DOWN,this.keyDownHandler,false,0,true);
               stage.addEventListener(KeyboardEvent.KEY_UP,this.keyUpHandler,false,0,true);
            }
            this.initConfigTimer();
            setTimeout(this.loadConfig,2500);
            setTimeout(this.loadChallengesData,5000);
            trace(MOD_NAME + " added to stage: " + getQualifiedClassName(this.topLevel));
         }
         else
         {
            trace(MOD_NAME + " not added to stage: " + getQualifiedClassName(this.topLevel));
            ShowHUDMessage("Not added to stage: " + getQualifiedClassName(this.topLevel));
         }
      }
      
      public function removedFromStageHandler(event:Event) : *
      {
         BSUIDataManager.Unsubscribe("MenuStackData",this.updateIsMainMenu);
         BSUIDataManager.Unsubscribe("MessageEvents",this.onMessageEvent);
         BSUIDataManager.Unsubscribe("RecentActivitiesData",this.onRecentActivitiesUpdate);
         BSUIDataManager.Unsubscribe("MapMenuData",this.onMapMenuUpdate);
         BSUIDataManager.Unsubscribe("QuestTrackerProvider",this.onQuestTrackerUpdate);
         BSUIDataManager.Unsubscribe("DialogueData",this.onDialogueUpdate);
         BSUIDataManager.Unsubscribe("HUDModeData",this.updateVisibility);
         BSUIDataManager.Unsubscribe("ChallengeData",this.onChallengeDataUpdate);
         BSUIDataManager.Unsubscribe("SocialMenuData",this.updateIsSocialMenu);
         BSUIDataManager.Unsubscribe("FanfareData",this.onFanfareDataUpdate);
         removeEventListener(Event.REMOVED_FROM_STAGE,this.removedFromStageHandler);
         if(stage)
         {
            stage.removeEventListener(KeyboardEvent.KEY_DOWN,this.keyDownHandler);
            stage.removeEventListener(KeyboardEvent.KEY_UP,this.keyUpHandler);
         }
         if(this.configTimer)
         {
            this.configTimer.removeEventListener(TimerEvent.TIMER,this.loadConfig);
         }
         if(this.dataTimer)
         {
            this.dataTimer.removeEventListener(TimerEvent.TIMER,this.loadChallengesData);
         }
         if(this.displayTimer)
         {
            this.displayTimer.removeEventListener(TimerEvent.TIMER,this.displayChallengesLoop);
         }
         if(this.hudTools)
         {
            this.hudTools.Shutdown();
         }
      }
      
      public function initConfigTimer() : void
      {
         this.configTimer = new Timer(CONFIG_RELOAD_TIME);
         this.configTimer.addEventListener(TimerEvent.TIMER,this.loadConfig,false,0,true);
         this.configTimer.start();
         this.dataTimer = new Timer(DATA_RELOAD_TIME);
         this.dataTimer.addEventListener(TimerEvent.TIMER,this.loadChallengesData,false,0,true);
         this.dataTimer.start();
      }
      
      public function onBuildMenu(parentItem:String = null) : *
      {
         try
         {
            if(parentItem == MOD_NAME)
            {
               if(config && config.disableRealTimeEdit)
               {
                  this.hudTools.AddMenuItem(HUDTOOLS_MENU_RELOAD_CONFIG,"Reload Config",true,false,250);
               }
               this.hudTools.AddMenuItem(HUDTOOLS_MENU_TOGGLE_VISIBILITY,"Toggle Visible",true,false,250);
               this.hudTools.AddMenuItem(HUDTOOLS_MENU_HIDE,"Force Hide",true,false,250);
            }
         }
         catch(e:Error)
         {
         }
      }
      
      public function onSelectMenu(selectItem:String) : *
      {
         try
         {
            if(selectItem == HUDTOOLS_MENU_TOGGLE_VISIBILITY)
            {
               this.toggleVisibility = !this.toggleVisibility;
               this.updateVisibility();
            }
            else if(selectItem == HUDTOOLS_MENU_HIDE)
            {
               this.forceHide = !this.forceHide;
               this.updateVisibility();
            }
            else if(selectItem == HUDTOOLS_MENU_RELOAD_CONFIG)
            {
               config.disableRealTimeEdit = false;
               this.loadConfig();
            }
         }
         catch(e:Error)
         {
         }
      }
      
      public function keyDownHandler(event:Event) : void
      {
         try
         {
            this.isKeyDownDetected[event.keyCode] = true;
            if(!config || !challenges_tf)
            {
               return;
            }
            if(config.debugKeys)
            {
               displayMessage("keyDown: " + event.keyCode + " - " + Buttons.getButtonKey(event.keyCode));
            }
            this.handleKey(event);
         }
         catch(e:Error)
         {
            displayMessage("Error keyDownHandler: " + e);
         }
      }
      
      public function keyUpHandler(event:Event) : void
      {
         try
         {
            if(!config || !challenges_tf)
            {
               return;
            }
            if(config.debugKeys)
            {
               displayMessage("keyUp (kd:" + Boolean(this.isKeyDownDetected[event.keyCode]) + "): " + event.keyCode + " - " + Buttons.getButtonKey(event.keyCode));
            }
            if(!this.isKeyDownDetected[event.keyCode])
            {
               this.handleKey(event);
            }
         }
         catch(e:Error)
         {
            displayMessage("Error keyUpHandler: " + e);
         }
      }
      
      private function handleKey(event:Event) : void
      {
         if(event.keyCode == config.toggleVisibilityHotkey)
         {
            this.toggleVisibility = !this.toggleVisibility;
            this.updateVisibility();
         }
         if(event.keyCode == config.forceHideHotkey)
         {
            this.forceHide = !this.forceHide;
            this.updateVisibility();
         }
      }
      
      private function updateIsMainMenu(event:FromClientDataEvent) : void
      {
         try
         {
            this.isInMainMenu = Boolean(event) && Boolean(event.data) && Boolean(event.data.menuStackA) && Boolean(event.data.menuStackA.some(function(x:*):*
            {
               return x.menuName == MAIN_MENU;
            }));
            if(this.isInMainMenu)
            {
               this.activeInfestations = [];
               this.players = [];
               this.worldEvents = new Dictionary();
            }
         }
         catch(e:Error)
         {
         }
      }
      
      private function updateIsSocialMenu(event:FromClientDataEvent) : void
      {
         try
         {
            this.isSocialMenuShown = Boolean(event) && Boolean(event.data) && Boolean(event.data.showMenu);
            this.updateVisibility();
         }
         catch(e:Error)
         {
         }
      }
      
      private function updateVisibility() : void
      {
         try
         {
            this.visible = !this.forceHide && Boolean(this.isValidHUDMode() ^ this.toggleVisibility);
         }
         catch(e:Error)
         {
         }
      }
      
      private function isPlayerNearSilo(player:Object) : int
      {
         var isInSilo:int = -1;
         var i:int = 0;
         while(i < SILO_POSITIONS.length)
         {
            if(Math.sqrt(Math.pow(player.x - SILO_POSITIONS[i].x,2) + Math.pow(player.y - SILO_POSITIONS[i].y,2)) < 0.005)
            {
               isInSilo = i;
               break;
            }
            i++;
         }
         if(i == SILO_POSITIONS.length)
         {
            isInSilo = -1;
         }
         return isInSilo;
      }
      
      private function onMapMenuUpdate(event:FromClientDataEvent) : void
      {
         var i:int;
         var j:int;
         var marker:*;
         var t1:Number;
         var participants:int;
         var _players:Array = [];
         var _worldEvents:* = new Dictionary();
         try
         {
            t1 = Number(getTimer());
            if(MapMenuData.data && MapMenuData.data.inTargetingMode != null)
            {
               if(!this.infestationLocationsLocalized)
               {
                  i = 0;
                  while(i < MapMenuData.data.MarkerData.length)
                  {
                     marker = MapMenuData.data.MarkerData[i];
                     j = 0;
                     while(j < INFESTATION_LOCATIONS.length)
                     {
                        if(marker.markerID == INFESTATION_LOCATIONS[j].markerID)
                        {
                           INFESTATION_LOCATIONS[j].text = marker.text;
                           this.infestationLocationsLocalized = true;
                        }
                        j++;
                     }
                     i++;
                  }
               }
               if(this.inTargetingMode && !MapMenuData.data.inTargetingMode)
               {
                  this.lastTargetingModeEnded = new Date().getTime() / 1000;
                  i = 0;
                  while(i < MapMenuData.data.MarkerData.length)
                  {
                     marker = MapMenuData.data.MarkerData[i];
                     if(!marker.text && marker.markerType == "PlayerLocal")
                     {
                        this.isInSilo = isPlayerNearSilo(marker);
                        break;
                     }
                     i++;
                  }
               }
               this.inTargetingMode = MapMenuData.data.inTargetingMode;
               if(MapMenuData && MapMenuData.data && MapMenuData.data.MarkerData)
               {
                  i = 0;
                  while(i < MapMenuData.data.MarkerData.length)
                  {
                     marker = MapMenuData.data.MarkerData[i];
                     if(marker.playerLevel > 0)
                     {
                        _players.push({
                           "x":marker.x,
                           "y":marker.y
                        });
                     }
                     else if(!marker.text && marker.markerType == "PlayerLocal")
                     {
                        this.isLocalPlayerNearSilo = isPlayerNearSilo(marker);
                     }
                     else if(marker.markerType.indexOf("InWorld") == 0)
                     {
                        _worldEvents[marker.markerID] = {
                           "x":marker.x,
                           "y":marker.y
                        };
                     }
                     i++;
                  }
                  this.players = _players;
                  this.worldEvents = _worldEvents;
                  i = 0;
                  while(i < this.activeInfestations.length)
                  {
                     participants = 0;
                     j = 0;
                     while(j < this.players.length)
                     {
                        if(Math.sqrt(Math.pow(this.activeInfestations[i].x - this.players[j].x,2) + Math.pow(this.activeInfestations[i].y - this.players[j].y,2)) <= 0.07)
                        {
                           participants++;
                        }
                        j++;
                     }
                     this.activeInfestations[i].participants = participants;
                     i++;
                  }
               }
            }
            _lastMapUpdateTime = getTimer() - t1;
         }
         catch(e:*)
         {
            ShowHUDMessage("onMapMenuUpdate error: " + e);
         }
      }
      
      private function onCloudDataUpdate(event:FromClientDataEvent) : void
      {
         var i:int;
         var j:int;
         var previousInfestationsActive:int;
         var infestationMarkers:Array;
         var location:*;
         var distance:Number;
         var newInfestation:*;
         var participants:int;
         var t1:Number;
         try
         {
            if(event && event.data && event.data.CloudList && event.data.CloudList.length)
            {
               t1 = Number(getTimer());
               previousInfestationsActive = this.activeInfestations.length;
               infestationMarkers = event.data.CloudList;
               i = 0;
               while(i < infestationMarkers.length)
               {
                  if(infestationMarkers[i].statusType == "AddMarker")
                  {
                     if(!this.activeInfestations.some(function(infestation:Object):Boolean
                     {
                        return infestation.targetInstanceID == infestationMarkers[i].targetInstanceID;
                     }))
                     {
                        newInfestation = {
                           "x":infestationMarkers[i].x,
                           "y":infestationMarkers[i].y,
                           "targetInstanceID":infestationMarkers[i].targetInstanceID,
                           "possibleLocations":[],
                           "time":new Date().getTime() / 1000,
                           "participants":"?"
                        };
                        j = 0;
                        while(j < INFESTATION_LOCATIONS.length)
                        {
                           location = INFESTATION_LOCATIONS[j];
                           distance = Math.sqrt(Math.pow(newInfestation.x - location.x,2) + Math.pow(newInfestation.y - location.y,2));
                           if(distance <= 0.07)
                           {
                              newInfestation.possibleLocations.push(location.text);
                           }
                           j++;
                        }
                        participants = 0;
                        j = 0;
                        while(j < players.length)
                        {
                           distance = Math.sqrt(Math.pow(newInfestation.x - players[j].x,2) + Math.pow(newInfestation.y - players[j].y,2));
                           if(distance <= 0.07)
                           {
                              participants++;
                           }
                           j++;
                        }
                        newInfestation.participants = participants;
                        this.activeInfestations.push(newInfestation);
                     }
                  }
                  else if(infestationMarkers[i].statusType == "RemoveMarker")
                  {
                     this.activeInfestations = this.activeInfestations.filter(function(infestation:*):Boolean
                     {
                        return infestation.targetInstanceID != infestationMarkers[i].targetInstanceID;
                     });
                  }
                  i++;
               }
               this.infestationsActive = this.activeInfestations.length;
               if(this.infestationsActive != previousInfestationsActive)
               {
                  if(this.infestationsActive > previousInfestationsActive)
                  {
                     this.lastInfestationStarted = new Date().getTime() / 1000;
                  }
                  else
                  {
                     this.lastInfestationEndedFalsePositiveBackup = this.lastInfestationEnded;
                     this.lastInfestationEnded = new Date().getTime() / 1000;
                  }
               }
               if(this.infestationsActive > previousInfestationsActive && config && config.activeInfestation && config.activeInfestation.soundNotify)
               {
                  setTimeout(function():void
                  {
                     if(lastInfestationEnded < lastInfestationStarted)
                     {
                        GlobalFunc.PlayMenuSound(config.activeInfestation.soundNotify);
                     }
                     else
                     {
                        lastInfestationEnded = lastInfestationEndedFalsePositiveBackup;
                     }
                  },2000);
               }
               _lastCloudUpdateTime = getTimer() - t1;
            }
         }
         catch(e:*)
         {
            ShowHUDMessage("onCloudDataUpdate error: " + e);
         }
      }
      
      private function onFanfareDataUpdate(event:FromClientDataEvent) : void
      {
         var ffEvent:*;
         try
         {
            if(event.data && event.data.fanfareEvents)
            {
               if(this.isInSilo == -1)
               {
                  return;
               }
               for each(ffEvent in event.data.fanfareEvents)
               {
                  if(ffEvent.questId == QUEST_ID_DEATH_FROM_ABOVE && ffEvent.fanfareEventType == 4)
                  {
                     this.nukeTouchdownTimeStarted = new Date().getTime() / 1000;
                     if(this.nukeTouchdownTimeStarted - this.lastTargetingModeEnded < 30)
                     {
                        this.saveSiloData();
                        this.isInSilo = -1;
                     }
                  }
               }
            }
         }
         catch(e:*)
         {
            ShowHUDMessage("onFanfareDataUpdate error: " + e);
         }
      }
      
      private function onQuestTrackerUpdate(event:FromClientDataEvent) : void
      {
         var quest:*;
         try
         {
            if(event.data && event.data.quests && event.data.quests.length)
            {
               this.isMissionCountdownActive = false;
               for each(quest in event.data.quests)
               {
                  if(quest.questId == QUEST_ID_MISSION_COUNTDOWN)
                  {
                     this.isMissionCountdownActive = true;
                  }
               }
            }
         }
         catch(e:*)
         {
            ShowHUDMessage("onQuestTrackerUpdate error: " + e);
         }
      }
      
      private function saveSiloData() : void
      {
         if(!this.challengesFileData)
         {
            this.challengesFileData = DEFAULT_DATA_FILE_OBJECT;
         }
         if(!this.challengesFileData.siloCooldowns)
         {
            this.challengesFileData.siloCooldowns = {};
         }
         if(!this.challengesFileData.siloCooldowns[characterName])
         {
            this.challengesFileData.siloCooldowns[characterName] = {};
         }
         this.challengesFileData.siloCooldowns[characterName][isInSilo] = Math.floor(this.lastTargetingModeEnded);
         if(this.isSFEDefined)
         {
            this.topLevel.__SFCodeObj.call("writeChallengeDataFile",toString(this.challengesFileData));
         }
      }
      
      private function saveSmileyData() : void
      {
         if(!this.challengesFileData)
         {
            this.challengesFileData = DEFAULT_DATA_FILE_OBJECT;
         }
         if(!this.challengesFileData.smileyTrades)
         {
            this.challengesFileData.smileyTrades = {};
         }
         if(!this.challengesFileData.smileyTrades[characterName])
         {
            this.challengesFileData.smileyTrades[characterName] = {};
         }
         this.challengesFileData.smileyTrades[characterName].time = Math.floor(new Date().getTime() / 1000);
         this.challengesFileData.smileyTrades[characterName].gold = this.goldBullion - this.goldBeforeConversationWithSmiley;
         if(this.isSFEDefined)
         {
            this.topLevel.__SFCodeObj.call("writeChallengeDataFile",toString(this.challengesFileData));
         }
      }
      
      private function onDialogueUpdate(event:FromClientDataEvent) : void
      {
         try
         {
            if(event.data && event.data.speakerName != null)
            {
               if(SMILEY_LOCALIZED.test(event.data.speakerName))
               {
                  if(!this.isInConversationWithSmiley)
                  {
                     this.isInConversationWithSmiley = true;
                     this.goldBeforeConversationWithSmiley = this.goldBullion;
                  }
               }
               else if(this.isInConversationWithSmiley)
               {
                  this.isInConversationWithSmiley = false;
                  if(this.goldBeforeConversationWithSmiley != this.goldBullion)
                  {
                     this.saveSmileyData();
                  }
               }
            }
         }
         catch(e:*)
         {
            ShowHUDMessage("onDialogueUpdate error: " + e);
         }
      }
      
      private function onMessageEvent(event:FromClientDataEvent) : void
      {
         var messageData:*;
         var messageText:String;
         var startId:int;
         var endId:int;
         var regionName:String;
         var parts:Array;
         var i:int;
         var isBegin:Boolean;
         var lang:String;
         var l:int;
         var vsRegex:*;
         var isVerdantSeasonMessage:Boolean;
         var messageIndex:int = 0;
         var errorCode:String = "init";
         try
         {
            if(this.HUDMessageProvider.data.messages == null)
            {
               return;
            }
            lang = language;
            while(messageIndex < this.HUDMessageProvider.data.messages.length)
            {
               errorCode = "messageData";
               messageData = this.HUDMessageProvider.data.messages[messageIndex];
               errorCode = "messageText";
               if(messageData != null && messageData.messageText != null)
               {
                  messageText = messageData.messageText;
                  errorCode = "LANGUAGE";
                  isBegin = false;
                  isVerdantSeasonMessage = false;
                  if(lang != "")
                  {
                     if(VERDANT_SEASON_BEGIN_LOCALIZED[lang] && VERDANT_SEASON_BEGIN_LOCALIZED[lang].test(messageText))
                     {
                        isBegin = true;
                        isVerdantSeasonMessage = true;
                     }
                     else if(VERDANT_SEASON_END_LOCALIZED[lang] && VERDANT_SEASON_END_LOCALIZED[lang].test(messageText))
                     {
                        isVerdantSeasonMessage = true;
                     }
                     else if(UNINVITED_GUEST_MESSAGE_LOCALIZED[lang] && UNINVITED_GUEST_MESSAGE_LOCALIZED[lang].test(messageText))
                     {
                        uninvitedGuestTimestamp = new Date().getTime() / 1000;
                     }
                     else if(UNINVITED_GUEST_ARRIVED_MESSAGE_LOCALIZED[lang] && UNINVITED_GUEST_ARRIVED_MESSAGE_LOCALIZED[lang].test(messageText))
                     {
                        uninvitedGuestArrivedTimestamp = new Date().getTime() / 1000;
                     }
                  }
                  if(isVerdantSeasonMessage)
                  {
                     errorCode = "VERDANT_SEASON";
                     vsRegex = isBegin ? VERDANT_SEASON_BEGIN_LOCALIZED[lang] : VERDANT_SEASON_END_LOCALIZED[lang];
                     errorCode = "VERDANT_SEASON_MATCH";
                     parts = String(vsRegex).split(".*");
                     errorCode = "VSM ids";
                     startId = Math.max(0,parts[0].length - 1);
                     endId = parts[1].length - 1;
                     errorCode = "VSM regionName";
                     regionName = messageText.substring(startId,messageText.length - endId);
                     errorCode = "VSM splice";
                     i = verdantSeasons.length - 1;
                     while(i >= 0)
                     {
                        if(verdantSeasons[i].region == regionName)
                        {
                           verdantSeasons.splice(i,1);
                        }
                        i--;
                     }
                     errorCode = "VSB push";
                     verdantSeasons.push({
                        "region":regionName,
                        "active":isBegin,
                        "time":new Date().getTime() / 1000
                     });
                  }
               }
               messageIndex++;
            }
         }
         catch(e:*)
         {
         }
      }
      
      public function loadConfig() : void
      {
         var loaderComplete:Function;
         var ioErrorHandler:Function;
         var url:URLRequest = null;
         var loader:URLLoader = null;
         try
         {
            if(config && Boolean(config.disableRealTimeEdit))
            {
               return;
            }
            loaderComplete = function(event:Event):void
            {
               var jsonData:Object;
               var line:uint;
               try
               {
                  if(lastConfig != loader.data)
                  {
                     jsonData = new JSONDecoder(loader.data,false).getValue();
                     HUDChallengesConfig.init(jsonData);
                     initTextField();
                     initTimers();
                     useEndTimeForChallenge = null;
                     onChallengeDataUpdate(ChallengeData);
                     _lastConfigUpdateTime = getTimer();
                     lastConfig = loader.data;
                  }
               }
               catch(e:JSONParseError)
               {
                  line = e.text.substr(0,e.location).match(/\n/g).length + 1;
                  ShowHUDMessage("Error parsing config: " + e.message + " in line " + line);
               }
               catch(e:Error)
               {
                  ShowHUDMessage("Error parsing config: " + e);
               }
            };
            ioErrorHandler = function(e:IOErrorEvent):void
            {
               ShowHUDMessage("Error loading config: " + e.text);
            };
            url = new URLRequest(CONFIG_FILE);
            loader = new URLLoader();
            loader.load(url);
            loader.addEventListener(Event.COMPLETE,loaderComplete,false,0,true);
            loader.addEventListener(IOErrorEvent.IO_ERROR,ioErrorHandler,false,0,true);
         }
         catch(e:Error)
         {
            ShowHUDMessage("Error loading config: " + e);
         }
      }
      
      public function loadChallengesData() : void
      {
         var loaderComplete:Function;
         var url:URLRequest = null;
         var loader:URLLoader = null;
         try
         {
            loaderComplete = function(event:Event):void
            {
               var jsonData:Object;
               try
               {
                  if(lastData != loader.data)
                  {
                     challengesFileData = new JSONDecoder(loader.data,true).getValue();
                     if(!challengesFileData.smileyTrades)
                     {
                        challengesFileData.smileyTrades = {};
                     }
                     if(!challengesFileData.siloCooldowns)
                     {
                        challengesFileData.siloCooldowns = {};
                     }
                     lastData = loader.data;
                  }
               }
               catch(e:Error)
               {
                  ShowHUDMessage("Error parsing challenges data file: " + e);
               }
            };
            url = new URLRequest(CHALLENGES_DATA_FILE);
            loader = new URLLoader();
            loader.load(url);
            loader.addEventListener(Event.COMPLETE,loaderComplete,false,0,true);
         }
         catch(e:Error)
         {
            ShowHUDMessage("Error loading challenges data file: " + e);
         }
      }
      
      private function initTextField() : void
      {
         this.dummy_tf = new TextField();
         this.formatMessage();
      }
      
      private function initTimers() : void
      {
         if(this.displayTimer)
         {
            this.displayTimer.removeEventListener(TimerEvent.TIMER,this.displayChallengesLoop);
         }
         this.displayTimer = new Timer(config.refresh);
         this.displayTimer.addEventListener(TimerEvent.TIMER,this.displayChallengesLoop,false,0,true);
         this.displayTimer.start();
      }
      
      public function get isSFEDefined() : Boolean
      {
         return this.topLevel.__SFCodeObj != null && this.topLevel.__SFCodeObj.call != null;
      }
      
      public function get isReloadable() : Boolean
      {
         return true;
      }
      
      public function get config() : Object
      {
         return HUDChallengesConfig.get();
      }
      
      public function get elapsedTime() : Number
      {
         return getTimer() / 1000;
      }
      
      public function get timeSinceLastConfigUpdate() : Number
      {
         return (getTimer() - this._lastConfigUpdateTime) / 1000;
      }
      
      public function get requiredLevelUpXP() : int
      {
         return Math.min(this.CharacterInfoData.data.level,999) * 160 + 40;
      }
      
      public function get requiredLevelUpPetXP() : int
      {
         var petLevel:int = int(this.petData.level);
         if(isNaN(petLevel))
         {
            return 0;
         }
         if(requiredLevelUpPetXPMap == null)
         {
            requiredLevelUpPetXPMap = new Dictionary();
            requiredLevelUpPetXPMap[1] = 0;
            requiredLevelUpPetXPMap[2] = 1320;
            var i:int = 3;
            while(i <= 200)
            {
               if(i <= 5)
               {
                  requiredLevelUpPetXPMap[i] = 200 * i + 920;
               }
               else if(i <= 50)
               {
                  requiredLevelUpPetXPMap[i] = 276 * i + 540;
               }
               else if(i <= 170)
               {
                  requiredLevelUpPetXPMap[i] = 414 * i - 6360;
               }
               else
               {
                  requiredLevelUpPetXPMap[i] = 540 * i - 27780;
               }
               i++;
            }
         }
         return int(requiredLevelUpPetXPMap[petLevel + 1]) || 0;
      }
      
      public function get characterName() : String
      {
         return this.CharacterNameData.data.characterName;
      }
      
      public function get goldBullion() : int
      {
         if(this.CharacterInfoData.data && this.CharacterInfoData.data.currencies)
         {
            var i:int = 0;
            while(i < this.CharacterInfoData.data.currencies.length)
            {
               if(this.CharacterInfoData.data.currencies[i].currencyType == CURRENCY_TYPE_GOLD_BULLION)
               {
                  return this.CharacterInfoData.data.currencies[i].currencyAmount;
               }
               i++;
            }
         }
         return 0;
      }
      
      public function indexOfCaseSensitiveString(arr:Array, searchingFor:String, fromIndex:uint = 0) : int
      {
         var len:uint = arr.length;
         var index:uint = fromIndex;
         while(index < len)
         {
            if(searchingFor.indexOf(arr[index]) != -1)
            {
               return index;
            }
            index++;
         }
         return -1;
      }
      
      private function onChallengeDataUpdate(event:*) : void
      {
         var challenges:*;
         var fo1st_disabledChallenges:int;
         var challengeType:String;
         var t1:Number;
         var hasSeasonPass:Boolean;
         var category:Object;
         var filter:Object;
         var challenge:Object;
         var now:Number;
         try
         {
            if(!config)
            {
               return;
            }
            if(!this.useEndTimeForChallenge)
            {
               this.useEndTimeForChallenge = new Dictionary();
               for each(filter in FILTER_CHALLENGE)
               {
                  this.useEndTimeForChallenge[filter.name] = config.formats[filter.name].indexOf(STRING_END_TIME) != -1;
               }
            }
            now = new Date().getTime() / 1000;
            t1 = Number(getTimer());
            challenges = new Dictionary();
            hasSeasonPass = this.AccountInfoData && this.AccountInfoData.data && (this.AccountInfoData.data.hasZeus || this.AccountInfoData.data.hasFO1Preview);
            for each(category in event.data.categories)
            {
               if(config && config.debugCats)
               {
                  displayMessage(category.text + ": " + category.type + " " + category.category);
               }
               challengeType = "";
               fo1st_disabledChallenges = 0;
               for each(filter in FILTER_CHALLENGE)
               {
                  if(filter.type == category.type && filter.category == category.category)
                  {
                     challengeType = filter.name;
                     break;
                  }
               }
               if(challengeType != "")
               {
                  challenges[challengeType] = [];
                  for each(challenge in category.challenges)
                  {
                     if(challenge.currentValue < challenge.thresholdValue)
                     {
                        if(hasSeasonPass || !challenge.isFO1st)
                        {
                           challenges[challengeType].push({
                              "text":challenge.text,
                              "currentValue":challenge.currentValue,
                              "thresholdValue":challenge.thresholdValue,
                              "endTime":(challenge.endTime && challenge.endTime.lo > 0 ? challenge.endTime.lo : 0),
                              "isTracked":challenge.isTracked,
                              "subChallenges":(Boolean(config.showSubChallenges[challengeType]) ? challenge.subChallenges.filter(function(sub:Object):Boolean
                              {
                                 return sub.currentValue < sub.thresholdValue;
                              }) : [])
                           });
                        }
                        else
                        {
                           fo1st_disabledChallenges++;
                        }
                     }
                  }
                  if(category.type == CHALLENGE_TYPE_DAILY)
                  {
                     this.daily_progress = category.challenges.length - challenges[challengeType].length - fo1st_disabledChallenges + "/" + category.challenges.length;
                  }
                  else if(category.type == CHALLENGE_TYPE_WEEKLY)
                  {
                     this.weekly_progress = category.challenges.length - challenges[challengeType].length - fo1st_disabledChallenges + "/" + category.challenges.length;
                  }
                  else if(category.type == CHALLENGE_TYPE_MONTHLY)
                  {
                     this.monthly_progress = category.challenges.length - challenges[challengeType].length - fo1st_disabledChallenges + "/" + category.challenges.length;
                  }
                  else if(category.type == CHALLENGE_TYPE_EVENTS)
                  {
                     this.event_progress = category.challenges.length - challenges[challengeType].length - fo1st_disabledChallenges + "/" + category.challenges.length;
                  }
                  else if(category.type == CHALLENGE_TYPE_SEASONAL)
                  {
                     this.seasonal_progress = category.challenges.length - challenges[challengeType].length - fo1st_disabledChallenges + "/" + category.challenges.length;
                  }
               }
            }
            _challenges = challenges;
            _lastChallengeUpdateTime = getTimer() - t1;
            _lastChallengeUpdateTimestamp = getTimer();
         }
         catch(e:*)
         {
            displayMessage("Error onChallengeDataUpdate:" + e);
         }
      }
      
      private function UpdateChallengeTimers() : void
      {
         var filter:Object;
         var challenge:Object;
         var t1:Number;
         var now:Number;
         try
         {
            t1 = Number(getTimer());
            this.daily_secsTilRefresh = this.ChallengeData.data.daily_secsTilRefresh;
            this.weekly_secsTilRefresh = this.ChallengeData.data.weekly_secsTilRefresh;
            this.monthly_secsTilRefresh = this.ChallengeData.data.monthly_secsTilRefresh;
            this.event_secsTilRefresh = this.ChallengeData.data.event_secsTilRefresh;
            this.seasonal_secsTilRefresh = this.ChallengeData.data.seasonal_secsTilRefresh;
            now = new Date().getTime() / 1000;
            for each(filter in FILTER_CHALLENGE)
            {
               if(this.useEndTimeForChallenge[filter.name] && _challenges[filter.name])
               {
                  for each(challenge in _challenges[filter.name])
                  {
                     if(challenge.endTime != 0)
                     {
                        challenge.endTimer = challenge.endTime - now;
                     }
                  }
               }
            }
            _lastChallengeUpdateTime2 = getTimer() - t1;
         }
         catch(e:*)
         {
            displayMessage("Error UpdateChallengeTimers:" + e);
         }
      }
      
      private function isSeasonalEvent(event:Object) : Boolean
      {
         if(event.image && event.image.imageName)
         {
            return SEASONAL_EVENTS[event.image.imageName.toLowerCase()];
         }
         return false;
      }
      
      private function isNukeEvent(event:Object) : Boolean
      {
         if(event.image && event.image.imageName)
         {
            return NUKE_EVENTS[event.image.imageName.toLowerCase()];
         }
         return false;
      }
      
      private function onRecentActivitiesUpdate(event:*) : void
      {
         var activity:*;
         var soundName:String;
         try
         {
            if(!config)
            {
               return;
            }
            for each(activity in event.data.recentActivities)
            {
               if(FILTER_RECENT_ACTIVITY_TYPES.indexOf(activity.type) != -1 && isValidEventName(activity.name))
               {
                  if(_eventTimes[activity.id] == null)
                  {
                     _eventTimes[activity.id] = {
                        "time":activity.time,
                        "timestamp":getTimer()
                     };
                     if(config.eventSoundNotify.enabled)
                     {
                        soundName = "";
                        if(config.eventSoundNotify.events[activity.name])
                        {
                           soundName = config.eventSoundNotify.events[activity.name];
                        }
                        else if(config.eventSoundNotify.events[STRING_SEASONAL_EVENT] && isSeasonalEvent(activity))
                        {
                           soundName = config.eventSoundNotify.events[STRING_SEASONAL_EVENT];
                        }
                        else if(config.eventSoundNotify.events[STRING_NUKE_EVENT] && isNukeEvent(activity))
                        {
                           soundName = config.eventSoundNotify.events[STRING_NUKE_EVENT];
                        }
                        else if(config.eventSoundNotify.events[FILTER_EVENTS_BY_ID[activity.type]])
                        {
                           soundName = config.eventSoundNotify.events[FILTER_EVENTS_BY_ID[activity.type]];
                        }
                        if(soundName)
                        {
                           GlobalFunc.PlayMenuSound(soundName);
                        }
                     }
                  }
                  else if(_eventTimes[activity.id].time != activity.time)
                  {
                     _eventTimes[activity.id] = {
                        "time":activity.time,
                        "timestamp":getTimer()
                     };
                  }
               }
            }
         }
         catch(e:*)
         {
            displayMessage("Error onRecentActivitiesUpdate:" + e);
         }
      }
      
      private function updateRecentActivities(event:*) : void
      {
         var events:Array;
         var t1:Number;
         var activity:Object;
         var eventLocation:Object;
         var detail:Object;
         var eventIndex:int;
         var participants:int;
         var mutation:int;
         var pair:int;
         var player:int;
         try
         {
            t1 = Number(getTimer());
            events = [];
            for each(activity in event.data.recentActivities)
            {
               if(FILTER_RECENT_ACTIVITY_TYPES.indexOf(activity.type) != -1 && isValidEventName(activity.name))
               {
                  events.push({
                     "id":activity.id,
                     "name":activity.name,
                     "type":activity.type
                  });
                  eventIndex = events.length - 1;
                  if(activity.type == ACTIVITY_TYPE_MUTATED_EVENT)
                  {
                     events[eventIndex].mutation = "";
                     events[eventIndex].participants = "?";
                     for each(detail in activity.details)
                     {
                        if(detail.groupLabel == ACTIVITY_LABEL_MUTATED_EVENT && detail.pairList.length > 0)
                        {
                           for(mutation in detail.pairList)
                           {
                              if(mutation == 0)
                              {
                                 events[eventIndex].mutation = detail.pairList[mutation].label;
                              }
                              else
                              {
                                 events[eventIndex].mutation += "|" + detail.pairList[mutation].label;
                              }
                           }
                        }
                        else if(detail.groupLabel == ACTIVITY_LABEL_EVENT_STATS && detail.pairList.length > 0)
                        {
                           for(pair in detail.pairList)
                           {
                              if(detail.pairList[pair].label == ACTIVITY_LABEL_EVENT_PARTICIPANTS)
                              {
                                 events[eventIndex].participants = Number(detail.pairList[pair].description);
                              }
                           }
                        }
                     }
                  }
                  else if(activity.type == ACTIVITY_TYPE_PUBLIC_EVENT)
                  {
                     events[eventIndex].participants = "?";
                     for each(detail in activity.details)
                     {
                        if(detail.groupLabel == ACTIVITY_LABEL_EVENT_STATS && detail.pairList.length > 0)
                        {
                           for(pair in detail.pairList)
                           {
                              if(detail.pairList[pair].label == ACTIVITY_LABEL_EVENT_PARTICIPANTS)
                              {
                                 events[eventIndex].participants = Number(detail.pairList[pair].description);
                              }
                           }
                        }
                     }
                  }
                  else if(activity.type == ACTIVITY_TYPE_WORLD_EVENT)
                  {
                     events[eventIndex].participants = "?";
                  }
                  else if(activity.type == ACTIVITY_TYPE_INFESTATION && events[eventIndex].name == "")
                  {
                     events[eventIndex].name = GlobalFunc.LocalizeFormattedString("$Infestation");
                  }
                  if(events[eventIndex].participants == "?" || events[eventIndex].participants == 0)
                  {
                     eventLocation = worldEvents[activity.mapMarkerId];
                     if(eventLocation != null)
                     {
                        participants = 0;
                        for(player in players)
                        {
                           if(Math.sqrt(Math.pow(players[player].x - eventLocation.x,2) + Math.pow(players[player].y - eventLocation.y,2)) < 0.015)
                           {
                              participants++;
                           }
                        }
                        events[eventIndex].participants = participants;
                     }
                  }
               }
            }
            _events = events;
            _lastRecentActivitiesUpdateTime = getTimer() - t1;
         }
         catch(e:*)
         {
            displayMessage("Error updateRecentActivities:" + e);
         }
      }
      
      public function formatMessage() : void
      {
         this.dummy_tf.htmlText = MOD_VERSION;
         this.dummy_tf.x = config.x;
         this.dummy_tf.y = config.y;
         this.dummy_tf.width = config.width;
         this.dummy_tf.background = false;
         TextFieldEx.setTextAutoSize(this.dummy_tf,TextFieldEx.TEXTAUTOSZ_SHRINK);
         this.dummy_tf.autoSize = TextFieldAutoSize.LEFT;
         this.dummy_tf.wordWrap = false;
         this.dummy_tf.multiline = true;
         this.dummy_tf.visible = true;
         this.textFormat = new TextFormat(config.textFont,config.textSize,config.textColor);
         this.textFormat.align = config.textAlign;
         this.textFormatAlignment = new TextFormat();
         this.textFormatAlignment.align = config.textAlign;
         this.dummy_tf.defaultTextFormat = this.textFormat;
         this.dummy_tf.setTextFormat(this.textFormat);
         this.dummy_tf.filters = [new DropShadowFilter(2,45,0,1,1,1,1,BitmapFilterQuality.HIGH)];
         this.alpha = config.alpha;
         this.blendMode = config.blendMode;
         resetMessages(true);
      }
      
      public function resetMessages(setFormat:Boolean = false) : void
      {
         this.nextY = config.y;
         this.nextX = config.x;
         this.nextYSpacing = config.ySpacing;
         this.nextTextSize = config.textSize;
         this.nextTextAlign = "";
         this.nextFormat = null;
         this.separators = [];
         this.graphics.clear();
         this.challenges_index = 0;
         this.yOffset = 0;
         for each(var challenge_tf in challenges_tf)
         {
            if(challenge_tf != null)
            {
               challenge_tf.visible = false;
               if(setFormat)
               {
                  challenge_tf.defaultTextFormat = this.textFormat;
                  challenge_tf.setTextFormat(this.textFormat);
                  challenge_tf.filters = Boolean(config.textShadow) ? this.dummy_tf.filters : [];
                  challenge_tf.blendMode = config.textBlendMode;
               }
               else
               {
                  challenge_tf.textColor = config.textColor;
                  challenge_tf.defaultTextFormat = this.textFormatAlignment;
                  challenge_tf.setTextFormat(this.textFormatAlignment);
               }
            }
         }
      }
      
      public function createTextfield() : TextField
      {
         tf = new TextField();
         tf.multiline = false;
         tf.wordWrap = false;
         tf.defaultTextFormat = this.textFormat;
         TextFieldEx.setTextAutoSize(tf,TextFieldEx.TEXTAUTOSZ_SHRINK);
         tf.setTextFormat(this.textFormat);
         if(config)
         {
            tf.filters = Boolean(config.textShadow) ? this.dummy_tf.filters : [];
            tf.blendMode = config.textBlendMode;
         }
         addChild(tf);
         return tf;
      }
      
      public function applyConfig(tf:TextField) : void
      {
         tf.x = nextX;
         tf.background = false;
         tf.width = config.width;
         tf.height = this.dummy_tf.height;
         if(challenges_index == 0)
         {
            tf.y = nextY;
         }
         else
         {
            if(config.anchor == "bottom")
            {
               tf.y = nextY - LastDisplayTextfield.height - this.nextYSpacing - yOffset;
            }
            else
            {
               tf.y = nextY + LastDisplayTextfield.height + this.nextYSpacing + yOffset;
            }
            nextY = tf.y;
            yOffset = 0;
         }
         if(this.nextFormat == null && (this.nextTextSize != config.textSize || this.nextTextAlign != ""))
         {
            this.nextFormat = new TextFormat();
            if(this.nextTextSize != config.textSize)
            {
               this.nextFormat.size = this.nextTextSize;
            }
            if(this.nextTextAlign != "")
            {
               this.nextFormat.align = this.nextTextAlign;
            }
         }
         tf.visible = true;
      }
      
      public function displayMessage(text:String) : void
      {
         if(challenges_tf.length < challenges_index || challenges_tf[challenges_index] == null)
         {
            challenges_tf[challenges_index] = createTextfield();
         }
         applyConfig(challenges_tf[challenges_index]);
         challenges_tf[challenges_index].text = text;
         if(this.nextFormat != null)
         {
            challenges_tf[challenges_index].setTextFormat(this.nextFormat);
         }
         ++challenges_index;
      }
      
      public function drawBackground() : void
      {
         if(!config)
         {
            return;
         }
         if(config.background)
         {
            this.graphics.beginFill(config.backgroundColor,config.backgroundAlpha);
            if(config.anchor == "bottom")
            {
               this.graphics.drawRect(config.x,config.y + LastDisplayTextfield.height,config.width,LastDisplayTextfield.y - LastDisplayTextfield.height - config.y);
            }
            else
            {
               this.graphics.drawRect(config.x,config.y,config.width,LastDisplayTextfield.y + LastDisplayTextfield.height - config.y);
            }
            this.graphics.endFill();
         }
         if(config.legacyAnchor)
         {
            if(config.anchor == "bottom")
            {
               this.y = -(LastDisplayTextfield.y + LastDisplayTextfield.height - config.y);
            }
            else if(this.y != 0)
            {
               this.y = 0;
            }
         }
      }
      
      public function get LastDisplayTextfield() : TextField
      {
         if(challenges_index == 0)
         {
            return challenges_tf[challenges_index];
         }
         return challenges_tf[challenges_index - 1];
      }
      
      public function getCustomColor(name:String) : Number
      {
         if(config.customColors[name] != null)
         {
            return config.customColors[name];
         }
         return config.textColor;
      }
      
      public function applyColor(name:String) : Boolean
      {
         if(config.customColors[name] != null)
         {
            LastDisplayTextfield.textColor = config.customColors[name];
            return true;
         }
         return false;
      }
      
      public function applyEventChallengeColor(name:String) : Boolean
      {
         var index:int = int(ArrayUtils.indexOfCaseInsensitiveString(config.customEventChallengeColors.keys,name));
         if(index != -1)
         {
            LastDisplayTextfield.textColor = config.customEventChallengeColors[config.customEventChallengeColors.keys[index]];
            return true;
         }
         return false;
      }
      
      public function addSeparator(data:String) : void
      {
         if(data == null || data.length == 0)
         {
            return;
         }
         data = data.replace(" ","");
         var parts:Array = data.split(":");
         var color:Number = Number(config.textColor);
         if(parts.length > 1)
         {
            var height:Number = Parser.parseNumber(parts[1],0);
            if(parts.length > 2)
            {
               color = Parser.parseNumber(parts[2],getCustomColor(parts[2]));
            }
            if(challenges_index == 0)
            {
               var y:Number = Number(config.y);
            }
            else
            {
               y = LastDisplayTextfield.y + LastDisplayTextfield.height + this.nextYSpacing / 2 + yOffset;
            }
            yOffset += height;
            separators.push({
               "y":y,
               "height":height,
               "color":color
            });
         }
      }
      
      public function addEmptySpace(data:String) : void
      {
         if(data == null || data.length == 0)
         {
            return;
         }
         var parts:Array = data.split(":");
         var space:Number = Parser.parseNumber(parts[1],0);
         yOffset += space;
      }
      
      public function addCustomText(data:String) : void
      {
         if(data == null || data.length == 0)
         {
            return;
         }
         data = data.replace("/:","/COLON/");
         var parts:Array = data.split(":");
         if(parts.length == 3)
         {
            var color:Number = Parser.parseNumber(parts[1],getCustomColor(parts[1]));
            var text:String = parts[2];
            text = text.replace("/COLON/",":");
            var now:Number = new Date().getTime() / 1000;
            if(text.indexOf(STRING_DAILY_EXPIRE) != -1)
            {
               this.daily_TilRefresh = FormatTimeStringCustom(Math.max(this.daily_secsTilRefresh - now,0));
               text = text.replace(STRING_DAILY_EXPIRE,this.daily_TilRefresh);
            }
            if(text.indexOf(STRING_WEEKLY_EXPIRE) != -1)
            {
               this.weekly_TilRefresh = FormatTimeStringCustom(Math.max(this.weekly_secsTilRefresh - now,0));
               text = text.replace(STRING_WEEKLY_EXPIRE,this.weekly_TilRefresh);
            }
            if(text.indexOf(STRING_MONTHLY_EXPIRE) != -1)
            {
               this.monthly_TilRefresh = FormatTimeStringCustom(Math.max(this.monthly_secsTilRefresh - now,0));
               text = text.replace(STRING_MONTHLY_EXPIRE,this.monthly_TilRefresh);
            }
            if(text.indexOf(STRING_EVENTS_EXPIRE) != -1)
            {
               this.event_TilRefresh = FormatTimeStringCustom(Math.max(this.event_secsTilRefresh - now,0));
               text = text.replace(STRING_EVENTS_EXPIRE,this.event_TilRefresh);
            }
            if(text.indexOf(STRING_SEASONAL_EXPIRE) != -1)
            {
               this.seasonal_TilRefresh = FormatTimeStringCustom(Math.max(this.seasonal_secsTilRefresh - now,0));
               text = text.replace(STRING_SEASONAL_EXPIRE,this.seasonal_TilRefresh);
            }
            text = text.replace(STRING_DAILY_PROGRESS,daily_progress).replace(STRING_WEEKLY_PROGRESS,weekly_progress).replace(STRING_MONTHLY_PROGRESS,monthly_progress).replace(STRING_EVENTS_PROGRESS,event_progress).replace(STRING_SEASONAL_PROGRESS,seasonal_progress);
            displayMessage(text);
            LastDisplayTextfield.textColor = color;
         }
      }
      
      public function displayChallenges(groupName:String) : void
      {
         groupName = groupName.toLowerCase();
         if(_challenges != null && _challenges[groupName] != null && _challenges[groupName].length > 0)
         {
            for each(var challenge in _challenges[groupName])
            {
               if(isValidChallengeName(challenge.text) && (!config.showOnlyTrackedChallenges[groupName] || challenge.isTracked))
               {
                  displayMessage(formatChallenge(groupName,challenge));
                  if(!applyEventChallengeColor(challenge.text))
                  {
                     applyColor(groupName);
                  }
                  if(Boolean(config.showSubChallenges[groupName]) && challenge.subChallenges.length > 0)
                  {
                     var challengeColor:uint = LastDisplayTextfield.textColor;
                     for each(var sub in challenge.subChallenges)
                     {
                        displayMessage(formatChallenge(groupName,sub));
                        LastDisplayTextfield.textColor = challengeColor;
                     }
                  }
               }
            }
         }
      }
      
      public function displayEvents(eventType:String) : void
      {
         if(eventType != null && eventType != "" && FILTER_EVENTS[eventType] != null)
         {
            var e:int = 0;
            while(e < _events.length)
            {
               if(FILTER_EVENTS[eventType] == _events[e].type)
               {
                  displayMessage(formatEvent(eventType,_events[e]));
                  if(!applyEventChallengeColor(_events[e].name))
                  {
                     applyColor(eventType);
                  }
               }
               e++;
            }
         }
      }
      
      public function drawSeparators() : void
      {
         for each(var separator in separators)
         {
            this.graphics.beginFill(separator.color);
            this.graphics.drawRect(config.x,separator.y,config.width,separator.height);
            this.graphics.endFill();
         }
      }
      
      public function showHUDChildren() : void
      {
         if(!this.topLevel)
         {
            return;
         }
         var i:int = 0;
         while(i < this.topLevel.numChildren)
         {
            if(this.topLevel.getChildAt(i) is Loader)
            {
               displayMessage(i + ":" + getQualifiedClassName(this.topLevel.getChildAt(i).content));
            }
            else
            {
               displayMessage(i + ":" + getQualifiedClassName(this.topLevel.getChildAt(i)));
            }
            i++;
         }
      }
      
      public function trim(str:String) : String
      {
         return str.replace(/^\s+|\s+$/g,"");
      }
      
      public function setFishLocalized(event:Object) : void
      {
         var filter:Object = {};
         filter.type = 2;
         filter.category = 9;
         var challengeID:int = 8390365;
         if(event && event.data && event.data.categories && event.data.categories.length)
         {
            for each(var category in event.data.categories)
            {
               if(filter.type == category.type && filter.category == category.category)
               {
                  for each(var challenge in category.challenges)
                  {
                     if(challenge.ID == challengeID)
                     {
                        var i:int = 0;
                        var subChallenges:Object = challenge.subChallenges;
                        while(i < subChallenges.length)
                        {
                           var text:String = subChallenges[i].text;
                           var firstIndexOfBracket:int = -1;
                           if(text.indexOf("(") != -1)
                           {
                              text = text.substring(text.indexOf("(") + 1);
                              firstIndexOfBracket = int(text.indexOf(")"));
                           }
                           else
                           {
                              text = text.substring(text.indexOf("（") + 1);
                              firstIndexOfBracket = int(text.indexOf("）"));
                           }
                           MONTHS_LOCALIZED[i] = trim(text.substring(0,firstIndexOfBracket));
                           FISH_LOCALIZED[i] = trim(text.substring(firstIndexOfBracket + 1));
                           FISHING_SEASONS[i].fish = i;
                           FISH_CAUGHT[i] = Boolean(subChallenges[i].currentValue == subChallenges[i].thresholdValue);
                           i++;
                        }
                     }
                  }
               }
            }
            if(!MONTHS_LOCALIZED[0])
            {
               MONTHS_LOCALIZED = MONTHS_NAMES;
            }
         }
      }
      
      public function setRegionsLocalized() : void
      {
         if(!REGION_LOCALIZED[0])
         {
            var i:int = 0;
            while(i < REGION_NAMES.length)
            {
               REGION_LOCALIZED[i] = GlobalFunc.LocalizeFormattedString(REGION_NAMES[i]);
               i++;
            }
         }
      }
      
      public function GetFirstDayOfMonth(dayOfTheWeek:int, month:int, year:int) : Date
      {
         var tzOffset:Number = new Date().getTimezoneOffset() / 60;
         var offset:Number = Number(config.fishingSeason.offsetHours);
         if(config.fishingSeason.debug)
         {
            displayMessage("tzOffset: " + tzOffset);
         }
         var comment:String = "Fishing season reset / First Tuesday of each month at 12PM EST";
         var comment2:String = "(tzOffset -4) UTC 0 / 4PM - EST 4 / 12PM - PST 7 / 9AM";
         var date:Date = new Date(year,month,1,12 - (offset + tzOffset - 4),0);
         date.date += (7 + dayOfTheWeek - date.day) % 7;
         return date;
      }
      
      public function GetFirstNextFirstDayOfTheWeek(currentDate:Date, weekDay:int, n:int = 0) : Date
      {
         var returnValue:Date = GetFirstDayOfMonth(weekDay,currentDate.month,currentDate.fullYear);
         if((returnValue.date < currentDate.date || returnValue <= currentDate) && n < 12)
         {
            return GetFirstNextFirstDayOfTheWeek(new Date(currentDate.fullYear,currentDate.month + 1,1),weekDay,n + 1);
         }
         return returnValue;
      }
      
      public function GetFirstWeekDay(weekDay:int, month:int, year:int) : Date
      {
         return GetFirstDayOfMonth(weekDay,month,year);
      }
      
      public function GetFirstNextFirstWeekDay(weekDay:int, date:Date = null) : Date
      {
         if(date == null)
         {
            date = new Date();
         }
         return GetFirstNextFirstDayOfTheWeek(date,weekDay);
      }
      
      public function splitDisplayLine(text:String, color:String) : void
      {
         var split:Array = text.split("\n");
         for(var line in split)
         {
            displayMessage(split[line]);
            applyColor(color);
         }
      }
      
      public function displayData(ddata:Array) : void
      {
         var date:Date;
         var utcSeconds:Number;
         var utc:Number;
         var eventsTimestampHour:*;
         var seasonData:Object;
         var page:int;
         var pageData:Object;
         var i:int;
         var vSeason:Object;
         var timeDelta:int;
         var fishingNextDate:Date;
         var fishingStartDate:Date;
         var fishingEndDate:Date;
         var dateFormat:String;
         var fishingTime:String;
         var month:int;
         var fishingMonth:String;
         var fishingFish:String;
         var fishingRegion1:String;
         var fishingRegion2:String;
         var fishCaught:String;
         var utcWithOffset:Number;
         var timeSinceMinervaTimestamp:Number;
         var timeThisWeek:Number;
         var thisWeekMondayTimestamp:Number;
         var thisWeekWednesdayTimestamp:Number;
         var thisWeekThursdayTimestamp:Number;
         var daysFromTimestamp:Number;
         var weeksFromTimestamp:Number;
         var nthWeek:int;
         var location:int;
         var list:int;
         var isAvailable:Boolean;
         var arriveLeaveTime:Number;
         var timeSinceCodesTimestamp:Number;
         var iWeeksFromTimeStamp:int;
         var expireTime:Number;
         var codeAlpha:String;
         var codeBravo:String;
         var codeCharlie:String;
         var timeThisHour:Number;
         var timeUntilEvent:Number;
         var siloCooldowns:String;
         var siloId:*;
         var leftCooldown:Number;
         var siloLeft:*;
         var lastTradeTimestamp:Number;
         var gold:int;
         var showPossibleLocations:*;
         var parts:Array;
         var dataField:*;
         var data:Array = ddata.concat();
         if(config.anchor == "bottom")
         {
            data.reverse();
         }
         if(data && data.length > 0)
         {
            date = new Date();
            utcSeconds = date.getTime() / 1000;
            utc = (utcSeconds + config.offsetUTC * 3600) % 86400;
            eventsTimestampHour = utcSeconds - utcSeconds % 3600;
            for each(dataField in data)
            {
               switch(dataField)
               {
                  case "showVersion":
                     displayMessage(FULL_MOD_NAME + (this.isHudMenu ? "" : " (non-HUD)"));
                     applyColor(dataField);
                     break;
                  case "showLang":
                     displayMessage("Language: " + language);
                     applyColor(dataField);
                     break;
                  case "showLastConfigUpdate":
                     displayMessage(config.formats.showLastConfigUpdate.replace(STRING_TIME,FormatTimeStringCustom(this.timeSinceLastConfigUpdate)));
                     applyColor(dataField);
                     break;
                  case "showLastEventsUpdate":
                     displayMessage(config.formats.showLastEventsUpdate.replace(STRING_TIME,this._lastRecentActivitiesUpdateTime));
                     applyColor(dataField);
                     break;
                  case "showLastChallengesUpdate":
                     displayMessage(config.formats.showLastChallengesUpdate.replace(STRING_TIME,this._lastChallengeUpdateTime + "/" + this._lastChallengeUpdateTime2));
                     applyColor(dataField);
                     break;
                  case "showLastMapUpdate":
                     displayMessage(config.formats.showLastMapUpdate.replace(STRING_TIME,this._lastMapUpdateTime));
                     applyColor(dataField);
                     break;
                  case "showLastCloudUpdate":
                     displayMessage(config.formats.showLastCloudUpdate.replace(STRING_TIME,this._lastCloudUpdateTime));
                     applyColor(dataField);
                     break;
                  case "showElapsedTime":
                     displayMessage(config.formats.showElapsedTime.replace(STRING_TIME,FormatTimeStringCustom(this.elapsedTime)));
                     applyColor(dataField);
                     break;
                  case "showHUDMode":
                     displayMessage(config.formats.showHUDMode.replace(STRING_HUDMODE,this.isSocialMenuShown ? SOCIAL_MENU : (this.isInMainMenu ? MAIN_MENU : this.HUDModeData.data.hudMode)));
                     applyColor(dataField);
                     break;
                  case "showRenderTime":
                     displayMessage(config.formats.showRenderTime.replace(STRING_TIME,this._lastRenderTime));
                     applyColor(dataField);
                     break;
                  case "showTime12":
                     displayMessage(config.formats.showTime12.replace(STRING_TIME,(date.hours % 12 || 12) + ":" + (date.minutes < 10 ? "0" + date.minutes : date.minutes) + (date.hours >= 12 ? " PM" : " AM")));
                     applyColor(dataField);
                     break;
                  case "showTime24":
                     displayMessage(config.formats.showTime24.replace(STRING_TIME,date.hours + ":" + (date.minutes < 10 ? "0" + date.minutes : date.minutes)));
                     applyColor(dataField);
                     break;
                  case "showUTCTime":
                     displayMessage(config.formats.showUTCTime.replace(STRING_TIME,FormatTimeStringCustom(utc)));
                     applyColor(dataField);
                     break;
                  case "showSeasonEndTime":
                     if(this.SeasonData && this.SeasonData.data)
                     {
                        displayMessage(config.formats.showSeasonEndTime.replace(STRING_TIME,this.SeasonData.data.uEndTimeSec != 0 ? FormatTimeStringCustom(Number(this.SeasonData.data.uEndTimeSec - date.getTime() / 1000)) : STRING_TIME_ZERO));
                        applyColor(dataField);
                     }
                     break;
                  case "showMiniSeasonTime":
                     if(this.SeasonData && this.SeasonData.data)
                     {
                        seasonData = this.SeasonData.data;
                        if(seasonData.szBeginTime != "")
                        {
                           if(seasonData.iSeasonType == 1)
                           {
                              this.miniSeasonRewards = 0;
                              this.miniSeasonRewardsClaimed = 0;
                              if(seasonData.seasonPageDataA && seasonData.seasonPageDataA.length > 0)
                              {
                                 page = 0;
                                 while(page < seasonData.seasonPageDataA.length)
                                 {
                                    pageData = seasonData.seasonPageDataA[page].pageTileDataA;
                                    if(pageData)
                                    {
                                       this.miniSeasonRewards += int(pageData.length);
                                       i = 0;
                                       while(i < pageData.length)
                                       {
                                          if(pageData[i] && pageData[i].bHasBeenClaimed)
                                          {
                                             ++this.miniSeasonRewardsClaimed;
                                          }
                                          i++;
                                       }
                                    }
                                    page++;
                                 }
                              }
                           }
                           if(!config.miniSeason.hideIfRewardsClaimed || this.miniSeasonRewards == 0 || this.miniSeasonRewards != this.miniSeasonRewardsClaimed)
                           {
                              splitDisplayLine(config.miniSeason.activeText.replace(STRING_TIME,seasonData.szEndTime).replace(STRING_CURRENT_VALUE,this.miniSeasonRewardsClaimed).replace(STRING_THRESHOLD_VALUE,this.miniSeasonRewards),"miniSeasonActive");
                           }
                        }
                        else if(!config.miniSeason.hideIfInactive)
                        {
                           splitDisplayLine(config.miniSeason.inactiveText.replace(STRING_TIME,seasonData.szBeginTime),"miniSeasonInactive");
                        }
                     }
                     break;
                  case "showVerdantSeasons":
                     if(this.verdantSeasons)
                     {
                        if(config.verdantSeason.debug)
                        {
                           displayMessage("vs lang: " + language);
                        }
                        i = this.verdantSeasons.length - 1;
                        while(i >= 0)
                        {
                           vSeason = this.verdantSeasons[i];
                           timeDelta = utcSeconds - vSeason.time;
                           if(vSeason.active)
                           {
                              splitDisplayLine(config.verdantSeason.activeText.replace(STRING_REGION,vSeason.region).replace(STRING_TIME,FormatTimeStringCustom(timeDelta)),"verdantSeasonActive");
                           }
                           else if(timeDelta < config.verdantSeason.hideEndedSeasonAfter)
                           {
                              splitDisplayLine(config.verdantSeason.endedText.replace(STRING_REGION,vSeason.region).replace(STRING_TIME,FormatTimeStringCustom(timeDelta)),"verdantSeasonEnded");
                           }
                           else
                           {
                              this.verdantSeasons.splice(i,1);
                           }
                           i--;
                        }
                     }
                     break;
                  case "showFishingSeason":
                     if(config.fishingSeason)
                     {
                        setRegionsLocalized();
                        setFishLocalized(this.ChallengeData);
                        fishingNextDate = GetFirstNextFirstWeekDay(2,date);
                        fishingStartDate = GetFirstWeekDay(2,fishingNextDate.month - 1,date.fullYear);
                        fishingEndDate = new Date(fishingNextDate.time - 60000);
                        dateFormat = config.fishingSeason.dateFormat;
                        fishingTime = FormatTimeStringCustom(Math.max(fishingNextDate.time / 1000 - date.time / 1000,0));
                        month = fishingStartDate.month;
                        fishingMonth = MONTHS_LOCALIZED[FISHING_SEASONS[month].month];
                        fishingFish = FISH_LOCALIZED[FISHING_SEASONS[month].fish];
                        fishingRegion1 = REGION_LOCALIZED[FISHING_SEASONS[month].region1];
                        fishingRegion2 = REGION_LOCALIZED[FISHING_SEASONS[month].region2];
                        fishCaught = "";
                        fishCaught = Boolean(config.fishingSeason.caught) && Boolean(FISH_CAUGHT[month]) ? config.fishingSeason.caught[1] : config.fishingSeason.caught[0];
                        if(config.fishingSeason.debug)
                        {
                           displayMessage("fishingNextDate: " + fishingNextDate);
                           displayMessage("fishingStartDate: " + fishingStartDate);
                           displayMessage("fishingEndDate: " + fishingEndDate);
                           displayMessage("dateFormat: " + dateFormat);
                           displayMessage("fishingTime: " + fishingTime);
                           displayMessage("month: " + month);
                           displayMessage("fishingMonth: " + fishingMonth);
                           displayMessage("fishingFish: " + fishingFish);
                           displayMessage("fishingRegion1: " + fishingRegion1);
                           displayMessage("fishingRegion2: " + fishingRegion2);
                           displayMessage("fishCaught: " + fishCaught);
                        }
                        if(!config.fishingSeason.hideIfCaught || !Boolean(FISH_CAUGHT[month]))
                        {
                           splitDisplayLine(config.fishingSeason.text.replace(STRING_MONTH,fishingMonth).replace(STRING_FISH,fishingFish).replace(STRING_REGION1,fishingRegion1).replace(STRING_REGION2,fishingRegion2).replace(STRING_TIME,fishingTime).replace(STRING_CAUGHT,fishCaught),dataField);
                        }
                     }
                     break;
                  case "showRaidXP":
                     if(this.UniversalRewardData.data && this.UniversalRewardData.data.xp)
                     {
                        displayMessage(config.formats.showRaidXP.replace(STRING_XP,this.UniversalRewardData.data.xp));
                        applyColor(dataField);
                     }
                     break;
                  case "showXPBar":
                     if(this.XPMeter)
                     {
                        displayMessage(formatXPBarText());
                        applyColor(dataField);
                        if(config.xpBar.enabled)
                        {
                           this.xpBar = {
                              "id":challenges_index - 1,
                              "progress":this.XPMeter.LevelUPBar.Percent
                           };
                        }
                     }
                     break;
                  case "showPetXPBar":
                     if(this.XPMeter && this.XPMeter.PetLevelUPBar)
                     {
                        if(this.PetMarkers.data && this.PetMarkers.data.Markers && this.PetMarkers.data.Markers.length)
                        {
                           petData.level = this.PetMarkers.data.Markers[0].level;
                           petData.progress = this.XPMeter.PetLevelUPBar.Percent == 1 ? 0 : this.XPMeter.PetLevelUPBar.Percent;
                           petData.nextLevelXP = this.requiredLevelUpPetXP;
                           petData.previousXP = petData.currentXP;
                           petData.currentXP = int(petData.progress * petData.nextLevelXP);
                           if(petData.previousXP != petData.currentXP)
                           {
                              this._lastXPChange = getTimer();
                           }
                           displayMessage(formatPetXPBarText());
                           applyColor(dataField);
                           if(config.petXpBar.enabled)
                           {
                              this.petXpBar = {
                                 "id":challenges_index - 1,
                                 "progress":petData.progress
                              };
                           }
                        }
                     }
                     break;
                  case "showScoreBar":
                     if(this.SeasonWidgetData.data && this.SeasonWidgetData.data.currentRank)
                     {
                        displayMessage(formatScoreBarText());
                        applyColor(dataField);
                        if(config.scoreBar.enabled)
                        {
                           this.scoreBar = {
                              "id":challenges_index - 1,
                              "progress":this.SeasonWidgetData.data.currentRank.nValuePosition / this.SeasonWidgetData.data.currentRank.nValueThreshold
                           };
                        }
                     }
                     break;
                  case "showMinerva":
                     if(config.minerva)
                     {
                        utcWithOffset = utcSeconds + config.minerva.offsetHours * 3600;
                        timeSinceMinervaTimestamp = utcWithOffset - MINERVA_TIMESTAMP;
                        timeThisWeek = timeSinceMinervaTimestamp % SECONDS_IN_WEEK;
                        thisWeekMondayTimestamp = utcWithOffset - timeThisWeek;
                        thisWeekWednesdayTimestamp = thisWeekMondayTimestamp + 2 * SECONDS_IN_DAY;
                        thisWeekThursdayTimestamp = thisWeekMondayTimestamp + 3 * SECONDS_IN_DAY;
                        daysFromTimestamp = Math.floor(timeSinceMinervaTimestamp / SECONDS_IN_DAY);
                        weeksFromTimestamp = Math.floor(timeSinceMinervaTimestamp / SECONDS_IN_WEEK);
                        nthWeek = weeksFromTimestamp % 5;
                        location = nthWeek > 2 ? 3 : nthWeek;
                        list = (Math.floor(weeksFromTimestamp / 5) * 4 + location + MINERVA_TIMESTAMP_LIST) % 24 + 1;
                        isAvailable = false;
                        arriveLeaveTime = 0;
                        switch(nthWeek)
                        {
                           case 4:
                              isAvailable = false;
                              arriveLeaveTime = thisWeekMondayTimestamp + SECONDS_IN_WEEK - utcWithOffset;
                              break;
                           case 3:
                              isAvailable = utcWithOffset > thisWeekThursdayTimestamp;
                              if(isAvailable)
                              {
                                 arriveLeaveTime = thisWeekMondayTimestamp + SECONDS_IN_WEEK - utcWithOffset;
                              }
                              else
                              {
                                 arriveLeaveTime = thisWeekThursdayTimestamp - utcWithOffset;
                              }
                              break;
                           case 2:
                              isAvailable = utcWithOffset < thisWeekWednesdayTimestamp;
                              if(isAvailable)
                              {
                                 arriveLeaveTime = thisWeekWednesdayTimestamp - utcWithOffset;
                              }
                              else
                              {
                                 arriveLeaveTime = thisWeekThursdayTimestamp + SECONDS_IN_WEEK - utcWithOffset;
                              }
                              break;
                           case 1:
                           case 0:
                              isAvailable = utcWithOffset < thisWeekWednesdayTimestamp;
                              if(isAvailable)
                              {
                                 arriveLeaveTime = thisWeekWednesdayTimestamp - utcWithOffset;
                              }
                              else
                              {
                                 arriveLeaveTime = thisWeekMondayTimestamp + SECONDS_IN_WEEK - utcWithOffset;
                              }
                        }
                        if(nthWeek != 3 && !isAvailable)
                        {
                           list = list == 24 ? 1 : list + 1;
                        }
                        if(config.minerva.showLists.indexOf(list) != -1)
                        {
                           if(isAvailable)
                           {
                              splitDisplayLine(config.minerva.availableText.replace(STRING_LIST,list).replace(STRING_LOCATION,config.minerva.locations[location]).replace(STRING_TIME,FormatTimeStringCustom(arriveLeaveTime)),"minervaAvailable");
                           }
                           else if(!config.minerva.hideIfNotAvailable)
                           {
                              splitDisplayLine(config.minerva.notAvailableText.replace(STRING_LIST,list).replace(STRING_LOCATION,config.minerva.locations[nthWeek != 3 ? (location + 1) % 4 : location]).replace(STRING_TIME,FormatTimeStringCustom(arriveLeaveTime)),"minervaNotAvailable");
                           }
                        }
                     }
                     break;
                  case "showNuclearCodes":
                     if(config.nuclearCodes)
                     {
                        if(config.nuclearCodes.debug)
                        {
                           displayMessage("NC.debug|terminal:" + Boolean(this.HUDModeData.data.hudMode == HUDModes.TERMINAL_MODE) + ", nearSilo:" + Boolean(this.isLocalPlayerNearSilo != -1) + ", siloQuestA:" + this.isMissionCountdownActive);
                        }
                        if(config.nuclearCodes.showOnlyInSiloAndTerminal && !(this.isMissionCountdownActive || this.isLocalPlayerNearSilo != -1 || this.HUDModeData.data.hudMode == HUDModes.TERMINAL_MODE))
                        {
                           continue;
                        }
                        utcWithOffset = utcSeconds + config.nuclearCodes.offsetHours * 3600;
                        timeSinceCodesTimestamp = utcWithOffset - NUCLEAR_CODES_TIMESTAMP;
                        timeThisWeek = timeSinceCodesTimestamp % SECONDS_IN_WEEK;
                        iWeeksFromTimeStamp = (Math.floor(timeSinceCodesTimestamp / SECONDS_IN_WEEK) - 1) % 52;
                        expireTime = SECONDS_IN_WEEK - timeThisWeek;
                        codeAlpha = GlobalFunc.PadNumber(NUCLEAR_CODE_COMBINATIONS - int(NUCLEAR_CODE.substr(iWeeksFromTimeStamp * 24,8)),8);
                        codeBravo = GlobalFunc.PadNumber(NUCLEAR_CODE_COMBINATIONS - int(NUCLEAR_CODE.substr(iWeeksFromTimeStamp * 24 + 8,8)),8);
                        codeCharlie = GlobalFunc.PadNumber(NUCLEAR_CODE_COMBINATIONS - int(NUCLEAR_CODE.substr(iWeeksFromTimeStamp * 24 + 16,8)),8);
                        splitDisplayLine(config.nuclearCodes.text.replace(STRING_CODE_ALPHA,codeAlpha).replace(STRING_CODE_BRAVO,codeBravo).replace(STRING_CODE_CHARLIE,codeCharlie).replace(STRING_TIME,FormatTimeStringCustom(expireTime)),dataField);
                        if(iWeeksFromTimeStamp == 0)
                        {
                           if(config.anchor == "top")
                           {
                              displayMessage("WARNING: Rollover week, last week\'s codes:");
                              applyColor(dataField);
                           }
                           codeAlpha = GlobalFunc.PadNumber(NUCLEAR_CODE_COMBINATIONS - int(NUCLEAR_CODE.substr(NUCLEAR_CODE.length - 24,8)),8);
                           codeBravo = GlobalFunc.PadNumber(NUCLEAR_CODE_COMBINATIONS - int(NUCLEAR_CODE.substr(NUCLEAR_CODE.length - 16,8)),8);
                           codeCharlie = GlobalFunc.PadNumber(NUCLEAR_CODE_COMBINATIONS - int(NUCLEAR_CODE.substr(NUCLEAR_CODE.length - 8,8)),8);
                           splitDisplayLine(config.nuclearCodes.text.replace(STRING_CODE_ALPHA,codeAlpha).replace(STRING_CODE_BRAVO,codeBravo).replace(STRING_CODE_CHARLIE,codeCharlie).replace(STRING_TIME,STRING_TIME_ZERO),dataField);
                           if(config.anchor == "bottom")
                           {
                              displayMessage("WARNING: Rollover week, last week\'s codes:");
                              applyColor(dataField);
                           }
                        }
                     }
                     break;
                  case "showEventTimer":
                     if(config.eventTimer)
                     {
                        timeThisHour = (utcSeconds - eventsTimestampHour) % 3600;
                        i = 0;
                        while(i < config.eventTimer.eventTimestamps.length)
                        {
                           timeUntilEvent = config.eventTimer.eventTimestamps[i] * 60 - timeThisHour;
                           if(timeThisHour < config.eventTimer.eventTimestamps[i] * 60 && timeUntilEvent < config.eventTimer.showWithDurationBelowMinutes * 60)
                           {
                              displayMessage(config.eventTimer.text.replace(STRING_TIME,FormatTimeStringCustom(timeUntilEvent)));
                              applyColor(dataField);
                           }
                           i++;
                        }
                     }
                     break;
                  case "showSiloCooldowns":
                     if(this.challengesFileData && this.challengesFileData.siloCooldowns)
                     {
                        if(this.challengesFileData.siloCooldowns[characterName] == null)
                        {
                           this.challengesFileData.siloCooldowns[characterName] = {};
                        }
                        if(config.siloCooldowns.debug)
                        {
                           displayMessage("TargetingMode (silo " + (this.isInSilo > -1 ? this.isInSilo + 1 : "?") + "): " + this.inTargetingMode + " / " + int(utcSeconds - this.lastTargetingModeEnded));
                           displayMessage("Last launch: " + int(utcSeconds - this.nukeTouchdownTimeStarted));
                        }
                        siloCooldowns = "";
                        for(siloId in SILO_IDS)
                        {
                           leftCooldown = 0;
                           siloLeft = this.challengesFileData.siloCooldowns[characterName][siloId];
                           if(siloLeft != null)
                           {
                              leftCooldown = Math.max(0,SECONDS_IN_3_HOURS - (utcSeconds - siloLeft));
                           }
                           if(leftCooldown > 0)
                           {
                              siloCooldowns += config.siloCooldowns.textSilo.replace(STRING_SILO_NAME,config.siloCooldowns.siloNames[int(siloId)]).replace(STRING_TIME,FormatTimeStringCustom(leftCooldown));
                           }
                           else if(config.siloCooldowns.showReadySilos)
                           {
                              siloCooldowns += config.siloCooldowns.textSilo.replace(STRING_SILO_NAME,config.siloCooldowns.siloNames[int(siloId)]).replace(STRING_TIME,config.siloCooldowns.textSiloReady);
                           }
                        }
                        if(siloCooldowns)
                        {
                           splitDisplayLine(config.siloCooldowns.text.replace(STRING_SILO_COOLDOWNS,siloCooldowns),dataField);
                        }
                     }
                     break;
                  case "showSmiley":
                     if(this.challengesFileData && this.challengesFileData.smileyTrades)
                     {
                        utcWithOffset = utcSeconds + config.smiley.offsetHours * 3600;
                        timeSinceCodesTimestamp = utcWithOffset - SMILEY_TIMESTAMP;
                        timeThisWeek = timeSinceCodesTimestamp % SECONDS_IN_WEEK;
                        thisWeekMondayTimestamp = utcWithOffset - timeThisWeek;
                        lastTradeTimestamp = 0;
                        gold = 0;
                        if(this.challengesFileData.smileyTrades[characterName] != null)
                        {
                           lastTradeTimestamp = Number(this.challengesFileData.smileyTrades[characterName].time);
                           gold = int(this.challengesFileData.smileyTrades[characterName].gold);
                        }
                        if(thisWeekMondayTimestamp > lastTradeTimestamp)
                        {
                           splitDisplayLine(config.smiley.notVisitedText.replace(STRING_TIME,FormatTimeStringCustom(SECONDS_IN_WEEK - timeThisWeek)),"smileyNotVisited");
                        }
                        else if(!config.smiley.hideIfVisitedThisWeek)
                        {
                           splitDisplayLine(config.smiley.visitedText.replace(STRING_TIME,FormatTimeStringCustom(utcSeconds - lastTradeTimestamp)).replace(STRING_GOLD,gold),"smileyVisited");
                        }
                     }
                     break;
                  case "showUninvitedGuest":
                     if(uninvitedGuestArrivedTimestamp > uninvitedGuestTimestamp && utcSeconds - uninvitedGuestArrivedTimestamp < config.uninvitedGuest.hideAfter)
                     {
                        splitDisplayLine(config.uninvitedGuest.textArrived.replace(STRING_TIME,FormatTimeStringCustom(utcSeconds - uninvitedGuestArrivedTimestamp)),dataField);
                     }
                     else if(utcSeconds - uninvitedGuestTimestamp < config.uninvitedGuest.hideAfter)
                     {
                        splitDisplayLine(config.uninvitedGuest.text.replace(STRING_TIME,FormatTimeStringCustom(utcSeconds - uninvitedGuestTimestamp)),dataField);
                     }
                     break;
                  case "showActiveInfestation":
                     if(infestationsActive)
                     {
                        showPossibleLocations = function():void
                        {
                           var i:int = 0;
                           while(i < activeInfestations.length)
                           {
                              splitDisplayLine(config.activeInfestation.textLocations.replace(STRING_LOCATIONS,activeInfestations[i].possibleLocations.join(config.activeInfestation.locationsDelimiter)).replace(STRING_PARTICIPANTS,activeInfestations[i].participants).replace(STRING_TIME,FormatTimeStringCustom(utcSeconds - activeInfestations[i].time)),"infestationLocations");
                              i++;
                           }
                        };
                        if(config.anchor == "bottom" && config.activeInfestation.showPossibleLocations)
                        {
                           showPossibleLocations();
                        }
                        if(!config.activeInfestation.showOnlyLocations)
                        {
                           splitDisplayLine(config.activeInfestation.text.replace(STRING_TIME,FormatTimeStringCustom(utcSeconds - lastInfestationStarted)).replace(STRING_AMOUNT,activeInfestations.length),dataField);
                        }
                        if(config.anchor == "top" && config.activeInfestation.showPossibleLocations)
                        {
                           showPossibleLocations();
                        }
                     }
                     else if(utcSeconds - lastInfestationEnded < config.activeInfestation.hideEndedInfestationAfter)
                     {
                        splitDisplayLine(config.activeInfestation.textEnded.replace(STRING_TIME,FormatTimeStringCustom(utcSeconds - lastInfestationEnded)),dataField);
                     }
                     break;
                  case "showHUDChildren":
                     showHUDChildren();
                     break;
                  default:
                     parts = dataField.split(":");
                     if(parts.length > 0)
                     {
                        switch(parts[0])
                        {
                           case DATA_SEPARATOR:
                              addSeparator(dataField);
                              break;
                           case DATA_EMPTY_SPACE:
                              addEmptySpace(dataField);
                              break;
                           case DATA_TEXT:
                              addCustomText(dataField);
                              break;
                           case DATA_CHALLENGES:
                              if(parts.length > 1)
                              {
                                 displayChallenges(parts[1]);
                              }
                              break;
                           case DATA_EVENTS:
                              if(parts.length > 1)
                              {
                                 displayEvents(parts[1]);
                              }
                              break;
                           case DATA_POSITION_Y:
                              if(parts.length > 1 && !isNaN(parts[1]))
                              {
                                 nextY = parts[1];
                              }
                              break;
                           case DATA_POSITION_X:
                              if(parts.length > 1 && !isNaN(parts[1]))
                              {
                                 nextX = parts[1];
                              }
                              break;
                           case DATA_Y_SPACING:
                              if(parts.length > 1 && !isNaN(parts[1]))
                              {
                                 nextYSpacing = parts[1];
                              }
                              break;
                           case DATA_SIZE:
                              if(parts.length > 1 && !isNaN(parts[1]))
                              {
                                 nextTextSize = parts[1];
                              }
                              break;
                           case DATA_ALIGN:
                              if(parts.length > 1 && ["left","center","right"].indexOf(parts[1].toLowerCase()) != -1)
                              {
                                 nextTextAlign = parts[1].toLowerCase();
                              }
                              break;
                           case "showHUDChildrenOf":
                              showHUDChildrenOf(parts[1]);
                        }
                     }
                     break;
               }
            }
         }
      }
      
      public function showHUDChildrenOf(item:String) : void
      {
         if(item == null || item == "")
         {
            displayMessage("children not found of: \"\"");
            return;
         }
         var itemProp:* = this.topLevel;
         var parts:Array = item.split(/\./);
         var i:int = 0;
         var len:int = parts.length - 1;
         while(i < parts.length)
         {
            if(itemProp[parts[i]] == null)
            {
               displayMessage(parts[i] + " child not found");
               break;
            }
            itemProp = itemProp[parts[i]];
            i++;
         }
         displayMessage("children: " + itemProp.numChildren);
         getChildrenOf(itemProp);
      }
      
      private function getChildrenOf(item:Object, pref:String = "") : void
      {
         var i:int = 0;
         displayMessage(pref + getQualifiedClassName(item));
         while(i < item.numChildren)
         {
            getChildrenOf(item.getChildAt(i),pref + "\t");
            i++;
         }
      }
      
      public function formatScoreBarText() : String
      {
         return config.scoreBar.text.replace(STRING_CURRENT_VALUE,this.SeasonWidgetData.data.currentRank.nValuePosition).replace(STRING_THRESHOLD_VALUE,this.SeasonWidgetData.data.currentRank.nValueThreshold).replace(STRING_PROGRESS,(100 * (this.SeasonWidgetData.data.currentRank.nValuePosition / this.SeasonWidgetData.data.currentRank.nValueThreshold)).toFixed(1)).replace(STRING_CURRENT_RANK,this.SeasonWidgetData.data.currentRank.nRankNumber).replace(STRING_CURRENT_BOOST,this.SeasonWidgetData.data.uBoostAmount);
      }
      
      public function formatXPBarText() : String
      {
         return config.xpBar.text.replace(STRING_CURRENT_LEVEL,this.CharacterInfoData.data.level).replace(STRING_CURRENT_VALUE,int(this.requiredLevelUpXP * this.XPMeter.LevelUPBar.Percent)).replace(STRING_THRESHOLD_VALUE,this.requiredLevelUpXP).replace(STRING_PROGRESS,(100 * this.XPMeter.LevelUPBar.Percent).toFixed(1)).replace(STRING_LAST_CHANGE_VALUE,this.XPMeter.PlusSign.text + this.XPMeter.NumberText.text);
      }
      
      public function formatPetXPBarText() : String
      {
         return config.petXpBar.text.replace(STRING_CURRENT_LEVEL,this.petData.level).replace(STRING_CURRENT_VALUE,this.petData.currentXP).replace(STRING_THRESHOLD_VALUE,this.petData.nextLevelXP).replace(STRING_PROGRESS,(100 * this.petData.progress).toFixed(1)).replace(STRING_LAST_CHANGE_VALUE,this.XPMeter.PlusSign_pet.text + this.XPMeter.NumberText_pet.text).replace(STRING_XP_BANK,int(Math.min((getTimer() - this._lastXPChange) / 1000,60)));
      }
      
      public function formatChallenge(groupName:String, challenge:Object) : String
      {
         if(!challenge)
         {
            return null;
         }
         if(!config.formats[groupName])
         {
            config.formats[groupName] = HUDChallengesConfig.DEFAULT_CHALLENGE_FORMAT;
         }
         return config.formats[groupName].replace(STRING_TEXT,challenge.text).replace(STRING_THRESHOLD_VALUE,challenge.thresholdValue).replace(STRING_CURRENT_VALUE,challenge.currentValue).replace(STRING_END_TIME,FormatTimeStringCustom(challenge.endTimer));
      }
      
      public function formatEvent(eventType:String, event:Object) : String
      {
         if(!event)
         {
            return null;
         }
         if(!config.formats[eventType])
         {
            config.formats[eventType] = HUDChallengesConfig.DEFAULT_EVENT_FORMAT;
         }
         var isCountdown:Boolean = false;
         var timeSeconds:Number = _eventTimes[event.id] != null ? _eventTimes[event.id].time + (getTimer() - _eventTimes[event.id].timestamp) / 1000 : 0;
         if(config.countdownTimerForEvents.enabled && config.countdownTimerForEvents.events[event.name] != null && config.countdownTimerForEvents.events[event.name] > 0)
         {
            timeSeconds = config.countdownTimerForEvents.events[event.name] - timeSeconds;
            isCountdown = true;
         }
         return config.formats[eventType].replace(STRING_TEXT,event.name).replace(STRING_TIME,isCountdown ? FormatCountdownTimeString(timeSeconds) : FormatTimeStringCustom(timeSeconds)).replace(STRING_TIME_IN_SECONDS,Math.floor(timeSeconds)).replace(STRING_TIME_IN_MINUTES,Math.floor(timeSeconds / 60)).replace(STRING_MUTATION,event.mutation).replace(STRING_PARTICIPANTS,event.participants);
      }
      
      public function drawBar(bar:Object, barConfig:Object, barColorName:String) : void
      {
         if(bar != null && barConfig.enabled)
         {
            var lastCha:Object = challenges_tf[bar.id];
            var barWidth:Number = bar.progress * barConfig.maxWidth;
            switch(barConfig.alignVertical)
            {
               case "top":
                  var barY:Number = Number(lastCha.y);
                  break;
               case "center":
                  barY = lastCha.y + lastCha.height / 2 - barConfig.height / 2;
                  break;
               case "bottom":
               default:
                  barY = lastCha.y + lastCha.height - barConfig.height;
            }
            switch(barConfig.alignHorizontal)
            {
               case "right":
                  var barX:Number = lastCha.x + config.width - barWidth;
                  break;
               case "center":
                  barX = lastCha.x + config.width / 2 - barWidth / 2;
                  break;
               case "left":
               default:
                  barX = Number(lastCha.x);
            }
            var barColor:Number = getCustomColor(barColorName);
            this.graphics.beginFill(barColor);
            this.graphics.drawRect(barX,barY,barWidth,barConfig.height);
            this.graphics.endFill();
         }
      }
      
      public function displayChallengesLoop() : void
      {
         var t1:Number;
         var errorCode:String;
         try
         {
            t1 = Number(getTimer());
            this.scoreBar = null;
            this.xpBar = null;
            this.petXpBar = null;
            if(!this.visible)
            {
               return;
            }
            if(!config)
            {
               return;
            }
            errorCode = "reset";
            this.resetMessages();
            errorCode = "updateRecent";
            this.updateRecentActivities(this.RecentActivitiesData);
            errorCode = "updateChallenge";
            this.UpdateChallengeTimers();
            errorCode = "displayData";
            this.displayData(config.displayData);
            errorCode = "drawBackground";
            drawBackground();
            errorCode = "drawSeparators";
            drawSeparators();
            errorCode = "drawBar";
            drawBar(this.scoreBar,config.scoreBar,"scoreBar");
            errorCode = "drawBar2";
            drawBar(this.xpBar,config.xpBar,"xpBar");
            errorCode = "drawBar3";
            drawBar(this.petXpBar,config.petXpBar,"petXpBar");
            this._lastRenderTime = getTimer() - t1;
         }
         catch(error:*)
         {
            displayMessage("Error displaying (" + errorCode + "): " + error);
            drawBackground();
         }
      }
      
      public function isValidChallengeName(text:String) : Boolean
      {
         var isStateHidden:Boolean = config.hideChallengesState == HUDChallengesConfig.STATE_HIDDEN;
         if(config.hideChallenges.length > 0)
         {
            var index:int = indexOfCaseSensitiveString(config.hideChallenges,text.toLowerCase());
            if(isStateHidden)
            {
               return index == -1;
            }
            return index != -1;
         }
         return isStateHidden;
      }
      
      public function isValidEventName(text:String) : Boolean
      {
         var isStateHidden:Boolean = config.hideEventsState == HUDChallengesConfig.STATE_HIDDEN;
         if(config.hideEvents.length > 0)
         {
            var index:int = indexOfCaseSensitiveString(config.hideEvents,text.toLowerCase());
            if(isStateHidden)
            {
               return index == -1;
            }
            return index != -1;
         }
         return isStateHidden;
      }
      
      public function isValidHUDMode() : Boolean
      {
         if(config)
         {
            if(config.HUDModesState == HUDChallengesConfig.STATE_HIDDEN)
            {
               return this.isSocialMenuShown ? !config.HUDModesMap[SOCIAL_MENU] : (this.isInMainMenu ? !config.HUDModesMap[MAIN_MENU] : !config.HUDModesMap[this.HUDModeData.data.hudMode]);
            }
            return this.isSocialMenuShown ? config.HUDModesMap[SOCIAL_MENU] : (this.isInMainMenu ? config.HUDModesMap[MAIN_MENU] : config.HUDModesMap[this.HUDModeData.data.hudMode]);
         }
         return true;
      }
   }
}

