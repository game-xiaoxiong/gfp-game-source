package com.gfp.core.events
{
   import com.gfp.core.behavior.IBehavior;
   import flash.events.Event;
   
   public class NetBehaviorEvent extends Event
   {
      
      private var _behavior:IBehavior;
      
      public function NetBehaviorEvent(param1:String, param2:IBehavior)
      {
         super(param1);
         this._behavior = param2;
      }
      
      public function get behavior() : IBehavior
      {
         return this._behavior;
      }
   }
}

