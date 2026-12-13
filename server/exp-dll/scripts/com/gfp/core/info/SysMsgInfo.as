package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class SysMsgInfo
   {
      
      public var npcID:uint;
      
      public var msgTime:uint;
      
      public var msg:String;
      
      public function SysMsgInfo(param1:IDataInput = null)
      {
         var _loc2_:uint = 0;
         super();
         if(param1)
         {
            this.npcID = param1.readUnsignedInt();
            this.msgTime = param1.readUnsignedInt();
            _loc2_ = param1.readUnsignedInt();
            this.msg = param1.readUTFBytes(_loc2_);
         }
      }
   }
}

