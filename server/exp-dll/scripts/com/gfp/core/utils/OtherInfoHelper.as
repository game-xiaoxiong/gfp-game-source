package com.gfp.core.utils
{
   import com.gfp.core.CommandID;
   import com.gfp.core.net.SocketConnection;
   import flash.utils.ByteArray;
   import org.taomee.net.SocketEvent;
   
   public class OtherInfoHelper
   {
      
      private var _callBack:Function;
      
      private var _id:int;
      
      public function OtherInfoHelper()
      {
         super();
      }
      
      public function destory() : void
      {
         SocketConnection.removeCmdListener(CommandID.ACTIVITY_SCORE_INFO,this.onShowData);
      }
      
      public function getValue(param1:int, param2:Function) : void
      {
         this._id = param1;
         this._callBack = param2;
         SocketConnection.addCmdListener(CommandID.ACTIVITY_SCORE_INFO,this.onShowData);
         SocketConnection.send(CommandID.ACTIVITY_SCORE_INFO);
      }
      
      private function onShowData(param1:SocketEvent) : void
      {
         var _loc5_:uint = 0;
         var _loc6_:uint = 0;
         SocketConnection.removeCmdListener(CommandID.ACTIVITY_SCORE_INFO,this.onShowData);
         var _loc2_:ByteArray = param1.data as ByteArray;
         _loc2_.position = 0;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = _loc2_.readUnsignedInt();
            _loc6_ = _loc2_.readUnsignedInt();
            if(_loc5_ == this._id)
            {
               this._callBack(_loc6_);
               return;
            }
            _loc4_++;
         }
         this._callBack(0);
      }
   }
}

