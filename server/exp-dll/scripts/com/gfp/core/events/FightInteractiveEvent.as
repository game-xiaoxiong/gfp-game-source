package com.gfp.core.events
{
   import com.gfp.core.info.KeyInfo;
   import flash.events.Event;
   
   public class FightInteractiveEvent extends Event
   {
      
      public static const PRESS:String = "press";
      
      public static const RELEASE:String = "release";
      
      public var keyInfo:KeyInfo;
      
      public function FightInteractiveEvent(param1:String, param2:KeyInfo, param3:Boolean = false, param4:Boolean = false)
      {
         this.keyInfo = param2;
         super(param1,param3,param4);
      }
   }
}

