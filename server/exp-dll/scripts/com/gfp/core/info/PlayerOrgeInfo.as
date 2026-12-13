package com.gfp.core.info
{
   public class PlayerOrgeInfo
   {
      
      public var type:uint;
      
      public var orges:Vector.<UserInfo>;
      
      public function PlayerOrgeInfo(param1:XML)
      {
         var _loc3_:XML = null;
         var _loc4_:UserInfo = null;
         super();
         this.type = uint(param1.@Type);
         this.orges = new Vector.<UserInfo>();
         var _loc2_:XMLList = param1.elements("Orge");
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = new UserInfo();
            _loc4_.roleType = _loc3_.@ID;
            _loc4_.quality = _loc3_.@quality;
            this.orges.push(_loc4_);
         }
      }
   }
}

