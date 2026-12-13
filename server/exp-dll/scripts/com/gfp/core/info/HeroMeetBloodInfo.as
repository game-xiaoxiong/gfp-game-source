package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class HeroMeetBloodInfo
   {
      
      public var maxHP:int;
      
      public var currentHp:int;
      
      public var userId:int;
      
      public function HeroMeetBloodInfo(param1:IDataInput)
      {
         super();
         if(param1)
         {
            this.currentHp = param1.readUnsignedInt();
            this.maxHP = param1.readUnsignedInt();
         }
         else
         {
            this.userId = 100147;
            this.currentHp = 1000;
            this.maxHP = 1000;
         }
      }
   }
}

