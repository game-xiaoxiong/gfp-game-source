package com.gfp.core.events
{
   import com.gfp.core.action.BaseAction;
   import flash.events.Event;
   
   public class NetActionEvent extends Event
   {
      
      private var _action:BaseAction;
      
      public function NetActionEvent(param1:String, param2:BaseAction)
      {
         super(param1);
         this._action = param2;
      }
      
      public function get action() : BaseAction
      {
         return this._action;
      }
   }
}

