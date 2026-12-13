package com.gfp.core.info.fight
{
   import flash.geom.Point;
   import flash.utils.IDataInput;
   
   public class BruiseInfo
   {
      
      public var atkerID:uint;
      
      public var skillID:uint;
      
      public var skillLv:uint = 1;
      
      public var userID:uint;
      
      public var roleID:uint;
      
      public var decHP:uint;
      
      public var decType:uint;
      
      public var hp:uint;
      
      public var stiffDuration:uint;
      
      public var runDuration:uint;
      
      public var crit:Boolean;
      
      public var critMultiple:int;
      
      public var pos:Point;
      
      public var type:uint;
      
      public var hitCount:uint;
      
      public var breakFlag:Boolean;
      
      public var atkerDir:String;
      
      public var weaponEnchantedType:int;
      
      public var suppressType:uint;
      
      public function BruiseInfo(param1:IDataInput = null)
      {
         var _loc2_:int = 0;
         super();
         if(param1)
         {
            this.atkerID = param1.readUnsignedInt();
            this.skillID = param1.readUnsignedInt();
            this.skillLv = param1.readUnsignedByte();
            this.hitCount = param1.readUnsignedByte();
            this.breakFlag = param1.readUnsignedByte() == 1;
            this.userID = param1.readUnsignedInt();
            this.roleID = param1.readUnsignedInt();
            this.decHP = param1.readUnsignedInt();
            this.decType = param1.readUnsignedInt();
            this.hp = param1.readUnsignedInt();
            this.stiffDuration = param1.readUnsignedInt();
            _loc2_ = int(param1.readUnsignedByte());
            this.crit = _loc2_ > 0;
            this.critMultiple = _loc2_ + 1;
            this.type = param1.readUnsignedByte();
            this.runDuration = param1.readUnsignedInt();
            this.weaponEnchantedType = param1.readUnsignedInt();
            this.pos = new Point(param1.readUnsignedInt(),param1.readUnsignedInt());
            this.suppressType = param1.readUnsignedInt();
         }
      }
   }
}

