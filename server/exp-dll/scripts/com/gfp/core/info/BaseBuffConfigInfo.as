package com.gfp.core.info
{
   public class BaseBuffConfigInfo
   {
      
      public var buffID:uint;
      
      public var buffViewID:uint;
      
      public var buffName:String;
      
      public var buffDesc:String;
      
      public var fightShow:uint;
      
      public function BaseBuffConfigInfo(param1:XML = null)
      {
         super();
         if(param1)
         {
            this.buffID = uint(param1.@id);
            this.buffViewID = uint(param1.@viewID);
            this.buffName = String(param1.@name);
            this.buffDesc = String(param1.@desc);
            this.fightShow = uint(param1.@fightShow);
         }
      }
   }
}

