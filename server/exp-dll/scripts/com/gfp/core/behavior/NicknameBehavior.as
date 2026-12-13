package com.gfp.core.behavior
{
   import com.gfp.core.CommandID;
   import com.gfp.core.model.UserModel;
   import com.gfp.core.net.SocketConnection;
   import flash.utils.ByteArray;
   
   public class NicknameBehavior extends BaseBehavior
   {
      
      private static const MAX:int = 15;
      
      private var _nickName:String;
      
      private var _byte:ByteArray = new ByteArray();
      
      public function NicknameBehavior(param1:String, param2:Boolean = true)
      {
         var _loc3_:ByteArray = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         super(param2);
         if(param1 == "")
         {
            _isFinished = true;
            return;
         }
         this._nickName = param1;
         if(_isNet)
         {
            _loc4_ = param1.length;
            _loc5_ = 0;
            while(_loc5_ < _loc4_)
            {
               if(this._byte.length <= MAX - 2)
               {
                  this._byte.writeUTFBytes(param1.charAt(_loc5_));
               }
               else
               {
                  if(this._byte.length != MAX - 1)
                  {
                     break;
                  }
                  _loc3_ = new ByteArray();
                  _loc3_.writeUTFBytes(param1.charAt(_loc5_));
                  if(_loc3_.length != 1)
                  {
                     break;
                  }
                  this._byte.writeUTFBytes(param1.charAt(_loc5_));
               }
               _loc5_++;
            }
            while(this._byte.length < 16)
            {
               this._byte.writeByte(0);
            }
         }
      }
      
      override public function execute(param1:UserModel) : void
      {
         if(_isNet)
         {
            SocketConnection.send(CommandID.CHANGE_NICK,this._byte);
         }
         else
         {
            param1.setNickText(this._nickName);
         }
         this._byte = null;
      }
   }
}

