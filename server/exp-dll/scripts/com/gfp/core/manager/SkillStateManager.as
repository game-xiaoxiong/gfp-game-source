package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.events.SkillStateEvent;
   import com.gfp.core.net.SocketConnection;
   import flash.events.EventDispatcher;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import org.taomee.net.SocketEvent;
   
   public class SkillStateManager extends EventDispatcher
   {
      
      private static var _instance:SkillStateManager;
      
      private var _map:Dictionary;
      
      public function SkillStateManager(param1:Helper)
      {
         super();
         if(param1 == null)
         {
            throw new Error("单例！");
         }
         this._map = new Dictionary();
         SocketConnection.addCmdListener(CommandID.SKILL_STATE_CHANGE,this.responseHandle);
      }
      
      public static function getInstance() : SkillStateManager
      {
         return _instance = _instance || new SkillStateManager(new Helper());
      }
      
      private function responseHandle(param1:SocketEvent) : void
      {
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:int = int(_loc2_.readUnsignedInt());
         var _loc4_:int = this.getValue(_loc3_);
         var _loc5_:int = int(_loc2_.readUnsignedInt());
         this._map[_loc3_] = _loc5_;
         if(_loc5_ != _loc4_)
         {
            dispatchEvent(new SkillStateEvent(SkillStateEvent.CHANGE,_loc3_,_loc4_,_loc5_));
         }
      }
      
      public function getValue(param1:int) : int
      {
         return int(this._map[param1]);
      }
      
      public function clear() : void
      {
         this._map = new Dictionary();
      }
   }
}

class Helper
{
   
   public function Helper()
   {
      super();
   }
}
