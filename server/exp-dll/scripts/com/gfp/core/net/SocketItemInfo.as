package com.gfp.core.net
{
   import flash.utils.ByteArray;
   import org.taomee.net.tmf.HeadInfo;
   
   public class SocketItemInfo
   {
      
      public var cmdId:uint;
      
      public var time:uint;
      
      public var headInfo:HeadInfo;
      
      public var data:*;
      
      public function SocketItemInfo(param1:uint, param2:uint, param3:HeadInfo, param4:*)
      {
         super();
         this.cmdId = param1;
         this.time = param2;
         this.headInfo = param3;
         this.data = param4;
      }
      
      public function getInfoWhitByte() : ByteArray
      {
         var _loc1_:ByteArray = new ByteArray();
         _loc1_.writeUnsignedInt(this.cmdId);
         _loc1_.writeUnsignedInt(this.time);
         _loc1_.writeShort(this.headInfo.commandID);
         _loc1_.writeUnsignedInt(this.headInfo.userID);
         _loc1_.writeInt(this.headInfo.result);
         _loc1_.writeUnsignedInt(this.headInfo.error);
         if(this.data)
         {
            _loc1_.writeBytes(ByteArray(this.data));
         }
         return _loc1_;
      }
   }
}

