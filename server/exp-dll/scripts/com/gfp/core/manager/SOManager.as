package com.gfp.core.manager
{
   import com.gfp.core.config.ClientConfig;
   import flash.net.SharedObject;
   import org.taomee.utils.SOFlushPool;
   
   public class SOManager
   {
      
      private static var _flushPool:SOFlushPool;
      
      public static const INFO:String = "info";
      
      public static const LOGIN:String = "login";
      
      public static const RELATION:String = "relation";
      
      public static const NEW_BOOK:String = "newbook";
      
      public static const VIP_ENTRY:String = "vip_entry";
      
      public static const DAILY_REAP:String = "dailyReap";
      
      public static const DAILY_POINT:String = "dailyPoint";
      
      public static const TRADE:String = "trade";
      
      public static const WHARF_DIALOG:String = "wharfDialog";
      
      public static const YUANXIAO_ACTIVITY:String = "yuanxiaoActivity";
      
      public static const STORY:String = "story";
      
      public static const STORY_ANIMAT:String = "story_animat";
      
      public static const LIFE_TREE:String = "life_tree";
      
      public static const BOSS_ROAD_MAIN_MAP_UNLOCK:String = "bossRoadMainMapUnlock";
      
      public static const ACTIVITY_SUGGESTION:String = "activitySuggestion";
      
      public static const SUMMON_UPDATE_ANIMAT:String = "summonUpdateAnimat";
      
      public static const WINTER_PRIVILEGE_GROUP:String = "WinterPrivilegeGroup";
      
      public static const GF_RES_CACHE:String = "gfResCache";
      
      public static const GF_XML_CACHE:String = "gfXmlCache";
      
      public static const PROMOTE_CODE_CACHE:String = "promoteCodeCache";
      
      public static const RECALL_CODE_CACHE:String = "recallCodeCache";
      
      public static const SHOPPING_CART_CACHE:String = "ShoppingCartCache";
      
      public static const DRAGON_STEP_WIND:String = "dragon_step_wind";
      
      public static const HELP_MIAO_MIAO:String = "help_miao_miao";
      
      public static const RECENT_FRIEND:String = "recent_friend";
      
      public static const CUSTOM_VOTE_ONE:String = "custom_vote_one";
      
      private static const _ACTIVITY_OPEN_INFO:String = "activity_open_info";
      
      private static const _SHOPPING_SLOW:String = "shoppingSlow";
      
      private static const _MAKE_CAKE:String = "makeCake";
      
      public static var HAVE_OPEN_ACTIVITY_INFO:Boolean = false;
      
      public static var HAVE_SHOPPING_SLOW:Boolean = false;
      
      public static var SHOW_ARIES_ANM:String = "show_aries_anm";
      
      public static var SHOW_STARCANDLE_ANM:String = "show_starcandle_anm";
      
      public static var SHOW_CHAOSLORD_ANM:String = "show_chaoslord_anm";
      
      public static var OPEN_GRANTSUM_FLAG:String = "open_grantsum_flag";
      
      public static var GET_SUM_RACE_LIB:String = "get_sum_race_lib";
      
      public static var STAGE_QUALITY:String = "stage_quality";
      
      public static var MAGIC_CHANGE_PRESS_KEY:String = "MAGIC_CHANGE_PRESS_KEY";
      
      private static var _soVer:String = "FFFFFFFFFF";
      
      public function SOManager()
      {
         super();
      }
      
      public static function get MAKE_CAKE() : String
      {
         var _loc1_:Date = new Date();
         var _loc2_:String = MainManager.actorInfo.userID.toString() + _loc1_.fullYear.toString() + _loc1_.month.toString() + _loc1_.date.toString();
         return _MAKE_CAKE + _loc2_;
      }
      
      public static function get ACTIVITY_OPEN_INFO() : String
      {
         var _loc1_:Date = new Date();
         var _loc2_:String = _loc1_.fullYear.toString() + _loc1_.month.toString() + _loc1_.date.toString();
         return _ACTIVITY_OPEN_INFO + _loc2_;
      }
      
      public static function get SHOPPING_SLOW() : String
      {
         var _loc1_:Date = new Date();
         var _loc2_:String = _loc1_.fullYear.toString() + _loc1_.month.toString() + _loc1_.date.toString();
         return _SHOPPING_SLOW + _loc2_;
      }
      
      public static function getCommonSO(param1:String) : SharedObject
      {
         var sharedObject:SharedObject = null;
         var name:String = param1;
         try
         {
            sharedObject = SharedObject.getLocal(ClientConfig.productName() + "/common/" + name,"/");
         }
         catch(e:Error)
         {
         }
         return sharedObject;
      }
      
      public static function getUserSO(param1:String) : SharedObject
      {
         var sharedObject:SharedObject = null;
         var name:String = param1;
         try
         {
            sharedObject = SharedObject.getLocal(ClientConfig.productName() + "/" + MainManager.actorID + "/" + name,"/");
         }
         catch(e:Error)
         {
         }
         return sharedObject;
      }
      
      public static function getActorSO(param1:String) : SharedObject
      {
         var sharedObject:SharedObject = null;
         var name:String = param1;
         try
         {
            sharedObject = SharedObject.getLocal(ClientConfig.productName() + "/" + MainManager.actorID + "/" + MainManager.actorInfo.roleType + "/" + name,"/");
         }
         catch(e:Error)
         {
         }
         return sharedObject;
      }
      
      private static function getFlushPool() : SOFlushPool
      {
         if(_flushPool == null)
         {
            _flushPool = new SOFlushPool();
         }
         return _flushPool;
      }
      
      public static function flush(param1:SharedObject) : Boolean
      {
         if(param1 != null)
         {
            getFlushPool().addFlush(param1);
            return true;
         }
         return false;
      }
      
      public static function getSOver() : String
      {
         var _loc1_:SharedObject = null;
         var _loc2_:uint = 0;
         if(_soVer == "FFFFFFFFFF")
         {
            _loc1_ = SharedObject.getLocal("soVer");
            _loc2_ = uint(_loc1_.data.ver);
            if(_loc2_ != 0)
            {
               _soVer = _loc2_.toString();
            }
            else
            {
               _soVer = "";
            }
         }
         return _soVer;
      }
      
      public static function addSOver() : void
      {
         var _loc1_:SharedObject = SharedObject.getLocal("soVer");
         _loc1_.data.ver = uint(_loc1_.data.ver) + 1;
         try
         {
            _loc1_.flush();
         }
         catch(e:Error)
         {
         }
      }
   }
}

