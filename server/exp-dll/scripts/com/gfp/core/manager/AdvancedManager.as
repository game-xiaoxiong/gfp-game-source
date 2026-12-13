package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.net.SocketConnection;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   
   public class AdvancedManager extends EventDispatcher
   {
      
      private static var _instance:AdvancedManager;
      
      public static const ADVANCED:String = "ADVANCED";
      
      public static const ADVANCED3:String = "ADVANCED3";
      
      public function AdvancedManager()
      {
         super();
      }
      
      public static function get instance() : AdvancedManager
      {
         if(_instance == null)
         {
            _instance = new AdvancedManager();
         }
         return _instance;
      }
      
      public function advanced() : void
      {
         if(MainManager.actorInfo.lv < 45 || MainManager.actorInfo.isAdvanced)
         {
            return;
         }
         if(!MainManager.actorInfo.isTurnBack)
         {
            SocketConnection.send(CommandID.ADVANCED);
            this.dispatchEvent(new Event(ADVANCED));
         }
      }
      
      public function advanced3() : void
      {
         if(MainManager.actorInfo.lv < 75)
         {
            return;
         }
         if(!MainManager.actorInfo.isTurnBack)
         {
            SocketConnection.send(CommandID.ADVANCED3);
            this.dispatchEvent(new Event(ADVANCED3));
         }
      }
   }
}

