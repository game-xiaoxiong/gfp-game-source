package com.gfp.core.events
{
   import flash.events.Event;
   
   public class GloryEvent extends Event
   {
      
      public static const HONOR_GET:String = "honor_get";
      
      public static const HONOR_LIST_COMPLETE:String = "honor_list_complete";
      
      public static const HONOR_SHOW:String = "honor_show";
      
      public static const OTHER_HONOR_GOT:String = "other_honor_got";
      
      public static const HONOR_ZONG_GOT:String = "honor_zong_got";
      
      private var _id:uint;
      
      private var _creatTime:uint;
      
      public function GloryEvent(param1:String, param2:uint = 0, param3:uint = 0)
      {
         super(param1);
         this._id = param2;
         this._creatTime = param3;
      }
      
      public function get id() : uint
      {
         return this._id;
      }
      
      public function get creatTime() : uint
      {
         return this._creatTime;
      }
   }
}

