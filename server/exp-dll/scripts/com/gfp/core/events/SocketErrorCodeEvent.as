package com.gfp.core.events
{
   import flash.events.Event;
   import org.taomee.net.tmf.HeadInfo;
   
   public class SocketErrorCodeEvent extends Event
   {
      
      public var headInfo:HeadInfo;
      
      public function SocketErrorCodeEvent(param1:String, param2:HeadInfo, param3:Boolean = false, param4:Boolean = false)
      {
         this.headInfo = param2;
         super(param1,param3,param4);
      }
   }
}

