package com.gfp.core.events
{
   import flash.events.Event;
   
   public class GfpEvent extends Event
   {
      
      public static const EXIT_FRAME:String = "exitFrame";
      
      public static const FRAME_CONSTRUCTED:String = "frameConstructed";
      
      public static const LOGIN_SUCCESS:String = "loginSuccess";
      
      public static const OGRE_CLICK:String = "ogreClick";
      
      public static const SHOW:String = "show";
      
      public static const HIDE:String = "hide";
      
      public static const DESTROY:String = "destroy";
      
      public static const MESSAGE:String = "message";
      
      public static const CHANGE_NAME_ERROR:String = "changeNameError";
      
      private var _data:*;
      
      public function GfpEvent(param1:String, param2:* = null)
      {
         super(param1);
         this._data = param2;
      }
      
      public function get data() : *
      {
         return this._data;
      }
      
      override public function clone() : Event
      {
         return new UserEvent(type,this.data);
      }
   }
}

