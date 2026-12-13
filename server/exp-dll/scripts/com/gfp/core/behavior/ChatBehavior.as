package com.gfp.core.behavior
{
   import com.gfp.core.CommandID;
   import com.gfp.core.model.UserModel;
   import com.gfp.core.net.SocketConnection;
   import flash.utils.ByteArray;
   
   public class ChatBehavior extends BaseBehavior
   {
      
      private static const MAX:int = 500;
      
      private var _msg:String;
      
      private var _toID:uint;
      
      private var _byte:ByteArray = new ByteArray();
      
      private var _msgType:int;
      
      public function ChatBehavior(param1:int, param2:String, param3:uint = 0, param4:Boolean = true)
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         super(param4);
         this._msg = param2;
         this._toID = param3;
         this._msgType = param1;
         if(_isNet)
         {
            _loc5_ = param2.length;
            _loc6_ = 0;
            while(_loc6_ < _loc5_)
            {
               if(this._byte.length > MAX)
               {
                  break;
               }
               this._byte.writeUTFBytes(param2.charAt(_loc6_));
               _loc6_++;
            }
            this._byte.writeUTFBytes("0");
         }
      }
      
      override public function execute(param1:UserModel) : void
      {
         if(this._msg == "")
         {
            this._byte = null;
            return;
         }
         if(_isNet)
         {
            SocketConnection.send(CommandID.CHAT,this._msgType,this._toID,this._byte.length,this._byte);
         }
         else
         {
            param1.showBox(this._msg,5);
         }
         this._byte = null;
      }
   }
}

