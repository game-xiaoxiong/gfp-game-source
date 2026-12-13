package com.gfp.core.net
{
   import flash.events.EventDispatcher;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import org.taomee.ds.HashMap;
   import org.taomee.net.SocketEvent;
   
   public class SocketLoader extends EventDispatcher
   {
      
      public static const COMPLETE:String = "complete";
      
      private static var _map:HashMap = new HashMap();
      
      public var extData:Object;
      
      private var _cmdID:uint;
      
      private var _invTimeID:uint;
      
      public function SocketLoader(param1:uint)
      {
         var _loc2_:Array = null;
         super();
         this._cmdID = param1;
         if(this._cmdID)
         {
            _loc2_ = _map.getValue(this._cmdID);
            if(_loc2_ == null)
            {
               _loc2_ = [];
               _map.add(this._cmdID,_loc2_);
            }
            _loc2_.push(this);
         }
      }
      
      private static function onEvent(param1:SocketEvent) : void
      {
         var _loc3_:SocketLoader = null;
         var _loc2_:Array = _map.getValue(param1.headInfo.commandID);
         if(_loc2_)
         {
            _loc3_ = _loc2_.shift() as SocketLoader;
            if(_loc2_.length == 0)
            {
               _map.remove(param1.headInfo.commandID);
               SocketConnection.removeCmdListener(param1.headInfo.commandID,onEvent);
            }
            if(_loc3_)
            {
               _loc3_.clearOutTime();
               _loc3_.dispatchEvent(new SocketEvent(COMPLETE,param1.headInfo,param1.data));
            }
         }
      }
      
      public function get cmdID() : uint
      {
         return this._cmdID;
      }
      
      public function load(... rest) : void
      {
         if(this._cmdID == 0)
         {
            throw new Error("命令ID不能为0");
         }
         SocketConnection.addCmdListener(this._cmdID,onEvent);
         SocketConnection.send_2(this._cmdID,rest);
         this._invTimeID = setTimeout(this.onOutTime,15000);
      }
      
      public function canel() : void
      {
         var _loc1_:Array = null;
         var _loc2_:int = 0;
         this.clearOutTime();
         if(this._cmdID)
         {
            _loc1_ = _map.getValue(this._cmdID);
            if(_loc1_)
            {
               _loc2_ = _loc1_.indexOf(this);
               if(_loc2_ != -1)
               {
                  _loc1_.splice(_loc2_,1);
                  if(_loc1_.length == 0)
                  {
                     _map.remove(this._cmdID);
                     SocketConnection.removeCmdListener(this._cmdID,onEvent);
                  }
               }
            }
         }
      }
      
      public function destroy() : void
      {
         this.canel();
         this.extData = null;
      }
      
      private function clearOutTime() : void
      {
         clearTimeout(this._invTimeID);
      }
      
      private function onOutTime() : void
      {
         this.destroy();
      }
   }
}

