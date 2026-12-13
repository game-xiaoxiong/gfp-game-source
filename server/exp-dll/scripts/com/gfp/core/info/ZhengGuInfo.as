package com.gfp.core.info
{
   import flash.utils.ByteArray;
   import flash.utils.IDataInput;
   
   public class ZhengGuInfo
   {
      
      public static const monster_Map:Array = [14674,14675,14676,14677,14678,14678];
      
      public var changerUID:uint;
      
      public var startTM:uint;
      
      public var monsterID:uint;
      
      public var itemID:uint;
      
      public var itemCnt:uint;
      
      public var scourceUID:uint;
      
      public function ZhengGuInfo(param1:IDataInput = null)
      {
         super();
         if(param1)
         {
            this.changerUID = param1.readUnsignedInt();
            this.startTM = param1.readUnsignedInt();
            if(this.startTM != 0)
            {
               this.monsterID = monster_Map[param1.readUnsignedInt() - 1];
            }
            else
            {
               this.monsterID = param1.readUnsignedInt();
            }
            this.itemID = param1.readUnsignedInt();
            this.itemCnt = param1.readUnsignedInt();
            if((param1 as ByteArray).length == 20)
            {
               this.scourceUID = 0;
            }
            else
            {
               this.scourceUID = param1.readUnsignedInt();
            }
         }
      }
   }
}

