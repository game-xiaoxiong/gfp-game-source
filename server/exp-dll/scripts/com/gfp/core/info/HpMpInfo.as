package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class HpMpInfo
   {
      
      public var hp:uint;
      
      public var hpMax:uint;
      
      public var mp:uint;
      
      public var mpMax:uint;
      
      public var mpChangeWay:int;
      
      public function HpMpInfo(param1:IDataInput)
      {
         super();
         if(param1)
         {
            this.hp = param1.readUnsignedInt();
            this.hpMax = param1.readUnsignedInt();
            this.mp = param1.readUnsignedInt();
            this.mpMax = param1.readUnsignedInt();
         }
      }
   }
}

