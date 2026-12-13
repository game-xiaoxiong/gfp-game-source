package com.gfp.core.events
{
   import flash.events.Event;
   
   public class DataEvent extends Event
   {
      
      public static var DATA_UPDATE:String = "data_update";
      
      public static const SUMMON_ALLOC_EXP:String = "summon_alloc_exp";
      
      public static const EXUIPANEL_COM:String = "ExtenalUILoadCom";
      
      public var data:Object;
      
      public function DataEvent(param1:String, param2:Object, param3:Boolean = false, param4:Boolean = false)
      {
         this.data = param2;
         super(param1,param3,param4);
      }
   }
}

