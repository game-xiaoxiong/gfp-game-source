package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class ServerUniqDataInfo
   {
      
      public var type:int;
      
      public var infoArr:Vector.<SwapActionLimitInfo>;
      
      public function ServerUniqDataInfo(param1:IDataInput)
      {
         var _loc4_:SwapActionLimitInfo = null;
         super();
         this.infoArr = new Vector.<SwapActionLimitInfo>();
         this.type = param1.readUnsignedInt();
         var _loc2_:int = int(param1.readUnsignedInt());
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = new SwapActionLimitInfo(param1);
            this.infoArr.push(_loc4_);
            _loc3_++;
         }
      }
   }
}

