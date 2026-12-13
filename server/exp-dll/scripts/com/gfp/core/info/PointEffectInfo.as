package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class PointEffectInfo
   {
      
      public var effectID:uint;
      
      public var posX:uint;
      
      public var posY:uint;
      
      public function PointEffectInfo(param1:IDataInput)
      {
         super();
         this.effectID = param1.readUnsignedInt();
         this.posX = param1.readUnsignedInt();
         this.posY = param1.readUnsignedInt();
      }
   }
}

