package com.gfp.core.info
{
   import flash.utils.ByteArray;
   
   public class MagicChangeInfo
   {
      
      public var id:int;
      
      public var level:int;
      
      public var exp:int;
      
      public var endSenconds:int;
      
      public var weaponID:int;
      
      public var clothID:int;
      
      public var jewelryID:int;
      
      public var state:int;
      
      public function MagicChangeInfo()
      {
         super();
      }
      
      public function readForBytes(param1:ByteArray) : void
      {
         this.id = param1.readUnsignedInt();
         this.level = param1.readUnsignedInt();
         this.exp = param1.readUnsignedInt();
         this.endSenconds = param1.readUnsignedInt();
         this.weaponID = param1.readUnsignedInt();
         this.clothID = param1.readUnsignedInt();
         this.jewelryID = param1.readUnsignedInt();
         this.state = param1.readUnsignedInt();
      }
   }
}

