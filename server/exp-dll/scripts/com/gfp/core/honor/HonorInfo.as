package com.gfp.core.honor
{
   public class HonorInfo
   {
      
      public var id:int;
      
      public var name:String;
      
      public var honorRequired:int;
      
      public var levelRequired:int;
      
      public function HonorInfo(param1:int, param2:String, param3:int, param4:int)
      {
         super();
         this.id = param1;
         this.name = param2;
         this.honorRequired = param3;
         this.levelRequired = param4;
      }
   }
}

