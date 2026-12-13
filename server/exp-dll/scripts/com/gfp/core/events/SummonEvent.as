package com.gfp.core.events
{
   import flash.events.Event;
   
   public class SummonEvent extends Event
   {
      
      public static const SUMMON_HATCH:String = "summonHatch";
      
      public static const SUMMON_FOLLOW:String = "summonFollow";
      
      public static const SUMMON_UPDATE:String = "summonUpdate";
      
      public static const SUMMON_PRO_UPDATE:String = "summonProUpdate";
      
      public static const SUMMON_EVOLVE:String = "summon_evolve";
      
      public static const SUMMON_FREE:String = "summon_free";
      
      public static const SUMMON_STORAGE:String = "summon_storage";
      
      public static const SUMMON_HOME_STATE_CHANGE:String = "summon_home_state_change";
      
      public static const SUMMON_SKILL_GET:String = "summon_skill_get";
      
      public static const SUMMON_SKILL_CHAGE:String = "summon_skill_change";
      
      public static const SUMMON_MAXENERGY_UPDATE:String = "summon_maxenergy_update";
      
      public static const SUMMON_PRIVILEGE_UPDATE:String = "summon_privilege_update";
      
      public static const SUMMON_CATCH_COMPLETE:String = "summon_catch_complete";
      
      public static const SUMMON_CATCH_FAILED:String = "summon_catch_failed";
      
      public static const SUMMON_BORN:String = "summon_born";
      
      public static const SUMMON_CANNOT_CATCH:String = "cannot _continue_catch";
      
      public static const SUMMON_ENCHANTED:String = "summon_enchanted";
      
      public static const SUMMON_FEED:String = "summon_feed";
      
      public static const SUMMON_FIX_SKILL_LEARN:String = "SUMMON_FIX_SKILL_LEARN";
      
      public static const SUMMON_TURN_BACK:String = "summon_turn_back";
      
      public static const SUMMON_BREAK:String = "summon_break";
      
      public static const SUMMON_ARIES_PRPS_CHANG:String = "summon_aries_prps_chang";
      
      public static const SUMMON_UPGRADE_SKILL:String = "summon_upgrade_skill";
      
      public static const SUMMON_LEARN_ACQUIRED_SKILL:String = "SUMMON_LEARN_ACQUIRED_SKILL";
      
      public static var SUMMON_ARIES_PRPS_CHANG_COMPLETE:String = "SUMMON_ARIES_PRPS_CHANG_COMPLETE";
      
      private var _data:*;
      
      public function SummonEvent(param1:String, param2:*, param3:Boolean = false, param4:Boolean = false)
      {
         this._data = param2;
         super(param1,param3,param4);
      }
      
      public function get data() : *
      {
         return this._data;
      }
   }
}

