package com.gfp.core.info
{
   import flash.utils.ByteArray;
   
   public class ShaoDangAwardInfo
   {
      
      public var currentTimes:int;
      
      public var currentLevel:int;
      
      public var exp:int;
      
      public var money:int;
      
      public var skill:int;
      
      public var items:Object;
      
      public function ShaoDangAwardInfo()
      {
         super();
         this.items = {};
      }
      
      public function writeToByte(param1:ByteArray) : void
      {
         param1.writeUnsignedInt(this.currentLevel);
         param1.writeUnsignedInt(this.currentTimes);
         param1.writeUnsignedInt(this.exp);
         param1.writeUnsignedInt(this.money);
         param1.writeUnsignedInt(this.skill);
         param1.writeObject(this.items);
      }
      
      public function readFromByte(param1:ByteArray) : ShaoDangAwardInfo
      {
         this.currentLevel = param1.readUnsignedInt();
         this.currentTimes = param1.readUnsignedInt();
         this.exp = param1.readUnsignedInt();
         this.money = param1.readUnsignedInt();
         this.skill = param1.readUnsignedInt();
         this.items = param1.readObject();
         return this;
      }
   }
}

