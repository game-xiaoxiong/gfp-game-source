package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class AmbassadorInfo
   {
      
      public var awardStep:int;
      
      public var equiptNum:int;
      
      public var equiptArr:Array;
      
      public function AmbassadorInfo(param1:IDataInput)
      {
         super();
         this.equiptArr = new Array();
         this.awardStep = param1.readByte();
         this.equiptNum = param1.readUnsignedInt();
         var _loc2_:int = 0;
         while(_loc2_ < this.equiptNum)
         {
            this.equiptArr.push({
               "id":param1.readUnsignedInt(),
               "uiq":param1.readUnsignedInt()
            });
            _loc2_++;
         }
      }
   }
}

