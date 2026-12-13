package com.gfp.module.app.bag.events
{
   import com.gfp.core.info.item.SingleEquipInfo;
   import flash.events.Event;
   
   public class ChangeClothEvent extends Event
   {
      
      public static const PUT_ON:String = "putOn";
      
      public static const TAKE_OFF:String = "takeOff";
      
      private var _info:SingleEquipInfo;
      
      public function ChangeClothEvent(type:String, info:SingleEquipInfo, bubbles:Boolean = false, cancelable:Boolean = false)
      {
         this._info = info;
         super(type,bubbles,cancelable);
      }
      
      public function get info() : SingleEquipInfo
      {
         return this._info;
      }
   }
}

