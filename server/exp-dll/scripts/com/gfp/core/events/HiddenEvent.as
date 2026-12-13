package com.gfp.core.events
{
   import com.gfp.core.model.HiddenModel;
   import flash.events.Event;
   
   public class HiddenEvent extends Event
   {
      
      public static const HIDE:String = "hide";
      
      public static const OPEN:String = "open";
      
      public static const STATE_CHANGE:String = "state_change";
      
      private var _state:uint;
      
      private var _model:HiddenModel;
      
      public function HiddenEvent(param1:String, param2:uint = 0, param3:HiddenModel = null)
      {
         super(param1);
         this._model = param3;
         this._state = param2;
      }
      
      public function get model() : HiddenModel
      {
         return this._model;
      }
      
      public function get state() : uint
      {
         return this._state;
      }
   }
}

