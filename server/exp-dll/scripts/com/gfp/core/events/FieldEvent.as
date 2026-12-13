package com.gfp.core.events
{
   import flash.events.Event;
   
   public class FieldEvent extends Event
   {
      
      public static const FIELD_CLICK:String = "field_click";
      
      private var _fieldID:uint;
      
      public function FieldEvent(param1:String, param2:uint)
      {
         super(param1);
         this._fieldID = param2;
      }
      
      public function get fieldID() : uint
      {
         return this._fieldID;
      }
   }
}

