package com.gfp.core.events
{
   import com.gfp.core.ui.UILoader;
   import flash.events.Event;
   
   public class UILoadEvent extends Event
   {
      
      public static const COMPLETE:String = Event.COMPLETE;
      
      public static const OPEN:String = Event.OPEN;
      
      public static const CLOSE:String = Event.CLOSE;
      
      private var _loader:UILoader;
      
      public function UILoadEvent(param1:String, param2:UILoader)
      {
         super(param1);
         this._loader = param2;
      }
      
      public function get uiloader() : UILoader
      {
         return this._loader;
      }
   }
}

