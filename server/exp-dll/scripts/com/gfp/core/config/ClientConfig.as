package com.gfp.core.config
{
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.config.xml.RoleXMLInfo;
   import com.gfp.core.config.xml.SkillXMLInfo;
   import com.gfp.core.config.xml.TollgateXMLInfo;
   import com.gfp.core.info.TollgateInfo;
   import com.gfp.core.language.CoreLanguageDefine;
   import com.gfp.core.utils.ClientType;
   import com.gfp.core.utils.Logger;
   import com.gfp.core.utils.TimeUtil;
   import com.taomee.plugins.versionManager.TaomeeVersionManager;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.SecurityErrorEvent;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import org.taomee.ds.HashMap;
   
   public class ClientConfig
   {
      
      private static var _version:String;
      
      private static var _serverVersion:int;
      
      private static var _numVersion:Number;
      
      private static var _cdn:String;
      
      private static var _clientXML:XML;
      
      private static var _baseURL:String;
      
      private static var _resURL:String;
      
      private static var _moduleURL:String;
      
      private static var _soundURL:String;
      
      private static var _effectURL:String;
      
      private static var _bitmapEffectURL:String;
      
      private static var _npcURL:String;
      
      private static var _itemURL:String;
      
      private static var _mallIconUrl:String;
      
      private static var _mapURL:String;
      
      private static var _gloryURL:String;
      
      private static var _porxyIP:String;
      
      private static var _porxyPort:int;
      
      private static var _summonHandBookURL:String;
      
      private static var _cardHandbook:String;
      
      private static var _activityIcon:String;
      
      private static var _urlParams:Object;
      
      private static var _clientType:int;
      
      private static var _fromUid:int;
      
      private static var _productName:String = "gf";
      
      private static var _mainURL:String = "";
      
      private static var _isRelease:Boolean = false;
      
      private static var _verMap:Object = {};
      
      private static const QUE:String = "?";
      
      private static var _cdnSpeed:int = 0;
      
      private static var _isAdult:Boolean = false;
      
      private static var _fromGameId:int = 0;
      
      private static const STONE_SKILL_RES:String = "res/skill/stone/";
      
      private static const STUDY_SKILL_RES:String = "res/skill/stone/";
      
      private static const BOSS_ROAD_ICON:String = "res/roadMap/icon/";
      
      private static const JU_DIAN_PATH:String = "res/judian/";
      
      private static var _snMap:HashMap = new HashMap();
      
      private static var _serverRangeArr:Array = new Array();
      
      public function ClientConfig()
      {
         super();
      }
      
      public static function setup(param1:XML, param2:Boolean = false, param3:String = "", param4:uint = 0, param5:Object = null) : void
      {
         _urlParams = param5;
         _isRelease = param2;
         _version = param3;
         _serverVersion = param4;
         getNumVersion();
         _productName = String(param1.@name);
         _clientXML = param1;
         _baseURL = _clientXML.Base[0].@url.toString();
         _resURL = _clientXML.Res[0].@url.toString();
         _moduleURL = _clientXML.Module[0].@url.toString();
         _soundURL = _clientXML.Sound[0].@url.toString();
         _effectURL = _clientXML.Effect[0].@url.toString();
         _bitmapEffectURL = _clientXML.BitmapEffect[0].@url.toString();
         _npcURL = _clientXML.Npc[0].@url.toString();
         _itemURL = _clientXML.Item[0].@url.toString();
         _mallIconUrl = _clientXML.MallIcon[0].@url.toString();
         _mapURL = _clientXML.Map[0].@url.toString();
         _gloryURL = _clientXML.Glory[0].@url.toString();
         _summonHandBookURL = _clientXML.SummonHandBook[0].@url.toString();
         _cardHandbook = _clientXML.cardHandBook[0].@url.toString();
         _activityIcon = _clientXML.activityIcon[0].@url.toString();
         _clientType = int(_clientXML.clientType);
         if(urlParams)
         {
            if(urlParams["client_type"])
            {
               _clientType = int(urlParams["client_type"]);
            }
            _isAdult = _clientType == ClientType.KAIXIN && int(urlParams["auth_v"]) == 1;
            if(urlParams["fromGameId"])
            {
               _fromGameId = int(urlParams["fromGameId"]);
            }
            if(urlParams["uid"])
            {
               _fromUid = int(urlParams["uid"]);
            }
         }
         var _loc6_:int = int(_clientXML.clientType[0]);
         initMainURL();
         loadCdnInfo();
      }
      
      public static function setCdnSpeed(param1:uint) : void
      {
         Logger.debug(null,"CDN速率：" + param1);
         _cdnSpeed = param1;
      }
      
      public static function getCdnSpeed() : int
      {
         return _cdnSpeed;
      }
      
      private static function getNumVersion() : void
      {
         var _loc1_:Array = _version.split(".");
         var _loc2_:String = _loc1_[0];
         var _loc3_:String = _loc1_[1];
         var _loc4_:String = _loc1_[2];
         var _loc5_:String = _loc1_[3];
         var _loc6_:Date = new Date(int(_loc2_),int(_loc3_) - 1,int(_loc4_),int(_loc5_));
         _numVersion = _loc6_.time / 1000 + TimeUtil.getTimeZoneOffsetSeconds();
      }
      
      private static function loadCdnInfo() : void
      {
         var _loc1_:URLLoader = new URLLoader();
         _loc1_.addEventListener(Event.COMPLETE,onCdnInfoLoadComplete);
         _loc1_.addEventListener(IOErrorEvent.IO_ERROR,onLoadError);
         _loc1_.addEventListener(SecurityErrorEvent.SECURITY_ERROR,onLoadError);
         _loc1_.load(new URLRequest(cdnURL + "?" + Math.random()));
      }
      
      private static function onLoadError(param1:Event) : void
      {
         Logger.error(null,"cdn loadError");
      }
      
      private static function onCdnInfoLoadComplete(param1:Event) : void
      {
         var _loc2_:String = param1.target.data;
         setCdn(_loc2_.split("\'")[1]);
      }
      
      public static function productName() : String
      {
         return _productName;
      }
      
      public static function mainURL() : String
      {
         return _mainURL;
      }
      
      public static function isRelease() : Boolean
      {
         return _isRelease;
      }
      
      public static function version() : String
      {
         return _version;
      }
      
      public static function serverVersion() : int
      {
         return _serverVersion;
      }
      
      public static function numVersion() : Number
      {
         return _numVersion;
      }
      
      public static function setCdn(param1:String) : void
      {
         _cdn = param1;
      }
      
      public static function getCdn() : String
      {
         return _cdn;
      }
      
      public static function getConfigPath(param1:String) : String
      {
         return "config/" + _clientXML.XML.elements(param1).@path.toString();
      }
      
      public static function getResPath(param1:String) : String
      {
         return getPandaVersion(_resURL + param1);
      }
      
      public static function getUI(param1:String) : String
      {
         var _loc2_:String = _resURL + "ui/" + param1 + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getSubUI(param1:String) : String
      {
         var _loc2_:String = _resURL + "ui/subui/" + param1 + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getModuleUI(param1:String) : String
      {
         var _loc2_:String = _resURL + "module/" + param1 + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getSkillEffect(param1:String) : String
      {
         var _loc2_:String = _resURL + "skill/effect/" + param1 + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getBetterSummon(param1:int) : String
      {
         var _loc2_:String = _resURL + "bettersummon/" + param1 + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getItemSwf(param1:uint, param2:uint) : String
      {
         var _loc3_:String = _itemURL + "swf/" + param1.toString() + "/" + param2.toString() + ".swf";
         return getPandaVersion(_loc3_);
      }
      
      public static function getItemSwfSize(param1:uint, param2:uint) : uint
      {
         var _loc3_:String = _itemURL + "swf/" + param1.toString() + "/" + param2.toString() + ".swf";
         return getVerSize(_loc3_);
      }
      
      public static function getItemIcon(param1:uint) : String
      {
         var _loc2_:String = ItemXMLInfo.getResID(param1).toString();
         var _loc3_:String = _itemURL + "icon/" + _loc2_ + ".swf";
         return getPandaVersion(_loc3_);
      }
      
      public static function getFeatureIcon(param1:uint) : String
      {
         var _loc2_:String = _resURL + "feature/" + param1 + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getItemMallPic(param1:uint) : String
      {
         var _loc2_:String = _itemURL + "mall/" + param1 + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getHotItemMallPic(param1:uint) : String
      {
         var _loc2_:String = _itemURL + "mall/hot_" + param1 + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getRideMallPic(param1:uint) : String
      {
         var _loc2_:String = _itemURL + "ride/" + param1 + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getMallIcon(param1:uint) : String
      {
         var _loc2_:String = _mallIconUrl + param1.toString() + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getItemTypeIcon(param1:uint) : String
      {
         var _loc2_:String = _itemURL + "icon/types/" + param1.toString() + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getItemPrev(param1:uint) : String
      {
         var _loc2_:String = _itemURL + "prev/" + param1.toString() + ".swf";
         return getNoVersionUrl(_loc2_);
      }
      
      public static function getSummonHandBookIcon(param1:uint) : String
      {
         var _loc2_:String = _summonHandBookURL + "icon/" + param1 + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getCardHandBookIcon(param1:uint) : String
      {
         var _loc2_:String = _cardHandbook + "icon/" + param1 + ".png";
         return getPandaVersion(_loc2_);
      }
      
      public static function getCardHandBookPrev(param1:uint) : String
      {
         var _loc2_:String = _cardHandbook + "prev/" + param1 + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getActivityIcon(param1:uint) : String
      {
         var _loc2_:String = _activityIcon + param1 + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getRolePath(param1:String) : String
      {
         var _loc2_:String = _npcURL + "swf/" + param1 + ".swf";
         return getNoVersionUrl(_loc2_);
      }
      
      public static function getNpcActionPath(param1:String, param2:String) : String
      {
         var _loc3_:String = _npcURL + "swf/" + param2 + "/" + param1 + ".swf";
         return getNoVersionUrl(_loc3_);
      }
      
      public static function getRoleIcon(param1:uint) : String
      {
         var _loc2_:int = int(RoleXMLInfo.getResID(param1));
         var _loc3_:String = _npcURL + "icon/" + _loc2_.toString() + ".swf";
         return getNoVersionUrl(_loc3_);
      }
      
      public static function getRolePrev(param1:uint) : String
      {
         var _loc2_:String = _npcURL + "prev/" + param1.toString() + ".swf";
         return getNoVersionUrl(_loc2_);
      }
      
      public static function getRoleHead(param1:uint) : String
      {
         var _loc2_:String = _npcURL + "head/" + param1.toString() + ".swf";
         return getNoVersionUrl(_loc2_);
      }
      
      public static function getMap(param1:uint) : String
      {
         var _loc2_:String = _mapURL + "swf/" + param1.toString() + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getMapConfig(param1:uint) : String
      {
         var _loc2_:String = _resURL + "map/config/" + param1.toString() + ".xml";
         return getPandaVersion(_loc2_);
      }
      
      public static function getStageConfig(param1:uint) : String
      {
         var _loc2_:String = _resURL + "map/btl/" + param1.toString() + ".xml";
         return getPandaVersion(_loc2_);
      }
      
      public static function getSkillStateIcon(param1:uint) : String
      {
         var _loc2_:String = _resURL + "skill/state/" + param1.toString() + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getSoundMap(param1:String) : String
      {
         var _loc2_:String = _soundURL + "map/" + param1;
         return getPandaVersion(_loc2_);
      }
      
      public static function getSoundSkill(param1:uint) : String
      {
         var _loc2_:String = _soundURL + "skill/" + param1.toString() + ".mp3";
         return getPandaVersion(_loc2_);
      }
      
      public static function getSoundBruise(param1:uint) : String
      {
         var _loc2_:String = _soundURL + "bruise/" + param1.toString() + ".mp3";
         return getPandaVersion(_loc2_);
      }
      
      public static function getSoundDie(param1:uint) : String
      {
         var _loc2_:String = _soundURL + "die/" + param1.toString() + ".mp3";
         return getPandaVersion(_loc2_);
      }
      
      public static function getSoundExplode(param1:uint) : String
      {
         var _loc2_:String = _soundURL + "explode/" + param1.toString() + ".mp3";
         return getPandaVersion(_loc2_);
      }
      
      public static function getSoundHit(param1:uint) : String
      {
         var _loc2_:String = _soundURL + "hit/" + param1.toString() + ".mp3";
         return getPandaVersion(_loc2_);
      }
      
      public static function getSoundHowl(param1:uint) : String
      {
         var _loc2_:String = _soundURL + "howl/" + param1.toString() + ".mp3";
         return getPandaVersion(_loc2_);
      }
      
      public static function getSoundWinner(param1:uint) : String
      {
         var _loc2_:String = _soundURL + "winner/" + param1.toString() + ".mp3";
         return getPandaVersion(_loc2_);
      }
      
      public static function getSoundReason(param1:uint) : String
      {
         var _loc2_:String = _soundURL + "reason/" + param1.toString() + ".mp3";
         return getPandaVersion(_loc2_);
      }
      
      public static function getSoundRemote(param1:uint) : String
      {
         var _loc2_:String = _soundURL + "remote/" + param1.toString() + ".mp3";
         return getPandaVersion(_loc2_);
      }
      
      public static function getSoundGlory(param1:uint) : String
      {
         var _loc2_:String = _soundURL + "glory/" + param1.toString() + ".mp3";
         return getPandaVersion(_loc2_);
      }
      
      public static function getSoundOther(param1:String) : String
      {
         var _loc2_:String = _soundURL + "other/" + param1;
         return getPandaVersion(_loc2_);
      }
      
      public static function getSoundStory(param1:String) : String
      {
         var _loc2_:String = _soundURL + "story/" + param1 + ".mp3";
         return getPandaVersion(_loc2_);
      }
      
      public static function getBuff(param1:String) : String
      {
         var _loc2_:String = _resURL + "buff/" + param1 + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getIconBuff(param1:String) : String
      {
         var _loc2_:String = _resURL + "buff/iconBuff_" + param1 + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getEffect(param1:*) : String
      {
         var _loc2_:String = _effectURL + param1.toString() + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getEffectBmp(param1:*) : String
      {
         var _loc2_:String = "res/effect_bmp/" + param1.toString() + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getBitmapEffect(param1:uint) : String
      {
         var _loc2_:String = _bitmapEffectURL + param1.toString() + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getBitmapEffectByName(param1:String) : String
      {
         var _loc2_:String = _bitmapEffectURL + param1 + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getLoadingPro(param1:uint) : String
      {
         var _loc2_:TollgateInfo = TollgateXMLInfo.getTollgateInfoById(param1);
         var _loc3_:int = 0;
         if(_loc2_)
         {
            _loc3_ = int(_loc2_.loadingResId);
         }
         var _loc4_:String = _resURL + "loading/" + _loc3_.toString() + ".swf";
         return getPandaVersion(_loc4_);
      }
      
      public static function getStageLogo(param1:uint) : String
      {
         var _loc2_:String = _resURL + "logo/tollgate/" + param1.toString() + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getStageLogoNew(param1:uint) : String
      {
         var _loc2_:String = _resURL + "logo/tollgatenew/" + param1.toString() + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getAppModule(param1:String) : String
      {
         var _loc2_:String = _moduleURL + "app/" + param1 + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getAppModuleRes(param1:String, param2:String) : String
      {
         var _loc3_:String = _moduleURL + "app/moduleres/" + param1 + "/" + param2 + ".swf";
         return getPandaVersion(_loc3_);
      }
      
      public static function getAppModuleResFile(param1:String, param2:String) : String
      {
         var _loc3_:String = _moduleURL + "app/moduleres/" + param1 + "/" + param2;
         return getPandaVersion(_loc3_);
      }
      
      public static function getAppModuleXml(param1:String) : String
      {
         var _loc2_:String = _moduleURL + "app/" + "xml/" + param1 + ".xml";
         return getPandaVersion(_loc2_);
      }
      
      public static function getAppModuleByAuthor(param1:String, param2:String) : String
      {
         var _loc3_:String = _moduleURL + "app/" + param2 + "/" + param1 + ".swf";
         return getPandaVersion(_loc3_);
      }
      
      public static function getGameModule(param1:String) : String
      {
         var _loc2_:String = _moduleURL + "game/" + param1 + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getSkillIcon(param1:uint, param2:int = 1) : String
      {
         var _loc3_:uint = SkillXMLInfo.getSkillIconResId(param1,param2);
         var _loc4_:String = _resURL + "skill/icon/" + _loc3_.toString() + ".swf";
         return getPandaVersion(_loc4_);
      }
      
      public static function getSkillView(param1:uint) : String
      {
         var _loc2_:String = _resURL + "skill/view/" + param1.toString() + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getTaskIcon(param1:uint) : String
      {
         var _loc2_:String = _resURL + "task/icon/" + param1.toString() + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getTaskLabel(param1:uint) : String
      {
         var _loc2_:String = _resURL + "task/label/" + param1.toString() + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getNews(param1:int, param2:String) : String
      {
         var _loc3_:String = _resURL + "news/" + param1 + "/" + param2;
         return getPandaVersion(_loc3_);
      }
      
      public static function getRegualarNews(param1:String) : String
      {
         var _loc2_:String = _resURL + "news/regular/" + param1;
         return getPandaVersion(_loc2_);
      }
      
      public static function getADNews(param1:String) : String
      {
         var _loc2_:String = _resURL + "news/ad/" + param1;
         return getPandaVersion(_loc2_);
      }
      
      public static function getSecrteNews(param1:int) : String
      {
         var _loc2_:String = _resURL + "news/secretNews" + param1 + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getCartoon(param1:String) : String
      {
         var _loc2_:String = _resURL + "cartoon/" + param1 + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getSummonPreiview(param1:int) : String
      {
         var _loc2_:String = _resURL + "summonPreview/" + param1 + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getWeather(param1:String) : String
      {
         var _loc2_:String = _resURL + "weather/" + param1 + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getNotePaper(param1:String) : String
      {
         var _loc2_:String = _resURL + "notepapers/" + param1 + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getSubCareerIcon(param1:String) : String
      {
         var _loc2_:String = _resURL + "career/" + param1 + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getLoginUrl(param1:String) : String
      {
         return getPandaVersion(param1);
      }
      
      public static function getStoreAvater(param1:uint) : String
      {
         var _loc2_:String = _resURL + "store/" + param1 + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getStoreDecorate(param1:uint) : String
      {
         var _loc2_:String = _resURL + "store/" + param1 + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getSPTCard(param1:uint) : String
      {
         var _loc2_:String = _resURL + "spt/" + param1 + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getDemonIco(param1:uint) : String
      {
         var _loc2_:String = _resURL + "roadMap/icon/" + param1 + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getRoadMapLand(param1:uint) : String
      {
         var _loc2_:String = _resURL + "roadMap/land_" + param1 + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getRoadMapTollgate(param1:uint) : String
      {
         var _loc2_:String = _resURL + "roadMap/road_" + param1 + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getBadgeIcon(param1:uint) : String
      {
         var _loc2_:String = _gloryURL + "honor/badgeIcon/" + param1 + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getHonorIcon(param1:uint) : String
      {
         var _loc2_:String = _gloryURL + "honor/icon/" + param1 + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getTitleIcon(param1:uint) : String
      {
         var _loc2_:String = _gloryURL + "title/icon/" + param1 + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getHeroSoulScene(param1:int) : String
      {
         var _loc2_:String = "res/herosoul/config/" + param1 + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getHeroSoulBattle(param1:int) : String
      {
         var _loc2_:String = "res/herosoul/battle/10001/" + param1 + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getStoneSkillAnimat(param1:int) : String
      {
         var _loc2_:String = STONE_SKILL_RES + param1 + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getStudySkillAnimat(param1:int) : String
      {
         var _loc2_:String = STUDY_SKILL_RES + param1 + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getBossRoadTollgateIcon(param1:int) : String
      {
         var _loc2_:String = BOSS_ROAD_ICON + "TollgateIcon_" + param1 + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getBossRoadMapIcon(param1:int) : String
      {
         var _loc2_:String = BOSS_ROAD_ICON + "MapIcon_" + param1 + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function getJuDianImage(param1:int) : String
      {
         var _loc2_:String = JU_DIAN_PATH + "" + param1 + ".png";
         return getPandaVersion(_loc2_);
      }
      
      public static function getJuDianXml(param1:int) : String
      {
         var _loc2_:String = JU_DIAN_PATH + "" + param1 + ".xml";
         return getPandaVersion(_loc2_);
      }
      
      public static function getJuDianIcon(param1:int) : String
      {
         var _loc2_:String = JU_DIAN_PATH + "icon/" + param1 + ".swf";
         return getPandaVersion(_loc2_);
      }
      
      public static function get httpURL() : String
      {
         return _clientXML.ipConfig.http.@url;
      }
      
      public static function get ctHttpURL() : String
      {
         return _clientXML.ipConfig.http.@cturl;
      }
      
      public static function get cncHttpURL() : String
      {
         return _clientXML.ipConfig.http.@cncurl;
      }
      
      public static function get cdnURL() : String
      {
         return _clientXML.ipConfig.cdn.@url;
      }
      
      public static function get SUB_SERVER_IP() : String
      {
         return _clientXML.ipConfig.SubServer.@ip;
      }
      
      public static function get SUB_SERVER_PORT() : uint
      {
         return uint(_clientXML.ipConfig.SubServer.@port);
      }
      
      public static function get EMAIL_IP() : String
      {
         return _clientXML.ipConfig.Email.@ip;
      }
      
      public static function get EMAIL_PORT() : uint
      {
         return uint(_clientXML.ipConfig.Email.@port);
      }
      
      public static function get ID_IP() : String
      {
         return _clientXML.ipConfig.DirSer.@ip;
      }
      
      public static function get ID_PORT() : uint
      {
         return uint(_clientXML.ipConfig.DirSer.@port);
      }
      
      public static function get CT_IP() : String
      {
         return _clientXML.ipConfig.Ct.@ip;
      }
      
      public static function get CT_PORT() : uint
      {
         return uint(_clientXML.ipConfig.Ct.@port);
      }
      
      public static function get CNC_IP() : String
      {
         return _clientXML.ipConfig.Cnc.@ip;
      }
      
      public static function get CNC_PORT() : uint
      {
         return uint(_clientXML.ipConfig.Cnc.@port);
      }
      
      public static function get KAIXIN_IP() : String
      {
         return _clientXML.ipConfig.KaiXin.@ip;
      }
      
      public static function get KAIXIN_PORT() : uint
      {
         return uint(_clientXML.ipConfig.KaiXin.@port);
      }
      
      public static function get timeOutProxyIP() : String
      {
         return _clientXML.ipConfig.TimeOutProxy.@ip;
      }
      
      public static function get timeOutProxyPort() : int
      {
         return uint(_clientXML.ipConfig.TimeOutProxy.@port);
      }
      
      public static function get maxPeople() : uint
      {
         return uint(_clientXML.ServerMaxPeople);
      }
      
      public static function get vipMaxPeople() : uint
      {
         return uint(_clientXML.ServerVipMaxPeople);
      }
      
      public static function get newsVersion() : uint
      {
         return uint(_clientXML.newsversion);
      }
      
      public static function get activityTheme() : String
      {
         return _clientXML.ActivityTheme;
      }
      
      public static function get dailyTask() : uint
      {
         return uint(_clientXML.dailyTask);
      }
      
      public static function get regVersion() : String
      {
         return _clientXML.regversion;
      }
      
      public static function setupVersion(param1:Object) : void
      {
         _verMap = param1;
      }
      
      public static function getVersion(param1:String) : String
      {
         var _loc2_:Object = _verMap["time"];
         if(_loc2_[param1] == null)
         {
            return _version;
         }
         return _loc2_[param1];
      }
      
      public static function getPandaVersion(param1:String) : String
      {
         var _loc2_:String = "";
         _loc2_ = TaomeeVersionManager.getInstance().getVerURLByNameSpace(param1);
         if(!isRelease() || clientType == ClientType.TAIWAN)
         {
            _loc2_ += "?empty";
         }
         if(isRelease())
         {
            return _loc2_;
         }
         return _baseURL + _loc2_;
      }
      
      private static function getNoVersionUrl(param1:String) : String
      {
         return getPandaVersion(param1);
      }
      
      public static function getVerSize(param1:String) : uint
      {
         var _loc2_:Object = _verMap["size"];
         if(_loc2_[param1] == null)
         {
            return 0;
         }
         return _loc2_[param1];
      }
      
      public static function setupServer(param1:XML) : void
      {
         var _loc4_:XML = null;
         var _loc5_:XMLList = null;
         var _loc6_:XML = null;
         var _loc2_:uint = 1;
         var _loc3_:XMLList = param1.elements("node");
         for each(_loc4_ in _loc3_)
         {
            _snMap.add(_loc2_,_loc4_.toString());
            _loc2_++;
         }
         _loc5_ = param1.elements("range");
         for each(_loc6_ in _loc5_)
         {
            _serverRangeArr.push(_loc6_);
         }
      }
      
      public static function getServerName(param1:uint) : String
      {
         var _loc2_:int = -1;
         _loc2_ = int(findServerInRange(param1));
         if(_loc2_ != -1)
         {
            return (_serverRangeArr[_loc2_] as XML).toString();
         }
         if(_snMap.containsKey(param1))
         {
            return _snMap.getValue(param1).toString();
         }
         return param1 + CoreLanguageDefine.SERVE_NAME_STR;
      }
      
      public static function getServerRandeMaxMin(param1:int) : Array
      {
         if(param1 > _serverRangeArr.length)
         {
            return null;
         }
         var _loc2_:XML = _serverRangeArr[param1];
         return [int(_loc2_.@down),int(_loc2_.@top)];
      }
      
      private static function findServerInRange(param1:uint) : uint
      {
         var _loc5_:XML = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:int = -1;
         var _loc3_:int = int(_serverRangeArr.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = _serverRangeArr[_loc4_] as XML;
            _loc6_ = int(_loc5_.@down);
            _loc7_ = int(_loc5_.@top);
            if(param1 >= _loc6_ && param1 <= _loc7_)
            {
               _loc2_ = _loc4_;
               break;
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      public static function get urlParams() : Object
      {
         if(_urlParams == null)
         {
            _urlParams = new Object();
         }
         return _urlParams;
      }
      
      public static function get stageWidth() : int
      {
         return 960;
      }
      
      public static function get stageHeight() : int
      {
         return 560;
      }
      
      public static function get clientType() : int
      {
         return _clientType;
      }
      
      public static function get isAdult() : Boolean
      {
         return _isAdult;
      }
      
      private static function initMainURL() : void
      {
         var _loc4_:XML = null;
         var _loc1_:XMLList = _clientXML.MainUrls[0].MainUrl;
         var _loc2_:int = _loc1_.length();
         _mainURL = _loc1_[0].@url;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = _loc1_[_loc3_] as XML;
            if(_loc4_.@clientType == clientType)
            {
               _mainURL = _loc4_.@url;
            }
            _loc3_++;
         }
      }
      
      public static function get fromGameId() : int
      {
         return _fromGameId;
      }
      
      public static function get resURL() : String
      {
         return _resURL;
      }
      
      public static function get fromUid() : int
      {
         return _fromUid;
      }
      
      public static function get soundURL() : String
      {
         return _soundURL;
      }
   }
}

