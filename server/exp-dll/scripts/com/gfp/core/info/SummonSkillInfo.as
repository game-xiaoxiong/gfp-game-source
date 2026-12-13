package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class SummonSkillInfo
   {
      
      public var skillID:uint;
      
      public var skillLV:uint;
      
      public var skillFixed:Boolean = true;
      
      public var enabled:Boolean = true;
      
      public var needLock:Boolean = false;
      
      public function SummonSkillInfo(param1:IDataInput = null)
      {
         super();
         if(param1)
         {
            this.skillID = param1.readUnsignedInt();
            this.skillLV = param1.readUnsignedInt();
            this.skillFixed = false;
         }
      }
   }
}

