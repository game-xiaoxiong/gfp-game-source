package com.gfp.core.events
{
   import flash.events.Event;
   
   public class FightEvent extends Event
   {
      
      public static const CLOSE_FIGHT_WAIT:String = "close_fight_wait";
      
      public static const WINNER:String = "winner";
      
      public static const REASON:String = "reason";
      
      public static const QUITE:String = "quite";
      
      public static const BEGIN:String = "begin";
      
      public static const FIGHT_MATCHED:String = "fight_matched";
      
      public static const RES_LOAD_COMPLETE:String = "RES_LOAD_COMPLETE";
      
      public static const PVE_ENTER:String = "pve_enter";
      
      public static const OGRE_CLEAR:String = "ogreClear";
      
      public static const OGRE_DIE:String = "ogreDie";
      
      public static const OGRE_DIEING:String = "ogreDieing";
      
      public static const STAGETELEPORT_SHOW:String = "stageteleport_show";
      
      public static const SUMMON_CALL_ENABLED:String = "summon_call_enabled";
      
      public var data:Object;
      
      public function FightEvent(param1:String, param2:Object = null)
      {
         super(param1);
         this.data = param2;
      }
   }
}

