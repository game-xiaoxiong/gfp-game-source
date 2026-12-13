package com.gfp.core.info
{
   import com.gfp.core.behavior.ClothBehavior;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.info.item.SingleItemInfo;
   import com.gfp.core.manager.ItemManager;
   import com.gfp.core.manager.MainManager;
   import flash.utils.IDataInput;
   
   public class EquipNewComposeInfo
   {
      
      public var equipInfos:Vector.<SingleEquipInfo>;
      
      public var itemInfos:Vector.<SingleItemInfo>;
      
      public var methodID:uint;
      
      public var useItemList:Vector.<SingleItemInfo>;
      
      public var useEquipList:Vector.<SingleEquipInfo>;
      
      public function EquipNewComposeInfo(param1:IDataInput)
      {
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:SingleEquipInfo = null;
         var _loc7_:Boolean = false;
         var _loc8_:SingleItemInfo = null;
         var _loc9_:int = 0;
         var _loc10_:Vector.<SingleEquipInfo> = null;
         super();
         var _loc2_:uint = param1.bytesAvailable;
         this.methodID = param1.readUnsignedInt();
         var _loc4_:int = 0;
         _loc3_ = int(param1.readUnsignedInt());
         this.useItemList = new Vector.<SingleItemInfo>();
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc8_ = new SingleItemInfo(param1);
            this.useItemList.push(_loc8_);
            ItemManager.removeItem(_loc8_.itemID,_loc8_.itemNum);
            _loc4_++;
         }
         _loc3_ = int(param1.readUnsignedInt());
         this.useEquipList = new Vector.<SingleEquipInfo>();
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = int(param1.readUnsignedInt());
            if(ItemManager.isWearedEquipByUniqueID(_loc5_))
            {
               _loc7_ = true;
               this.getWearedEquipAndDelete(_loc5_);
               ItemManager.removeEquipByuniqueId(_loc5_);
            }
            else
            {
               this.useEquipList.push(ItemManager.getEquipByleftTime(_loc5_));
               ItemManager.removeEquipByuniqueId(_loc5_);
            }
            _loc4_++;
         }
         _loc3_ = int(param1.readUnsignedInt());
         this.itemInfos = new Vector.<SingleItemInfo>();
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc8_ = new SingleItemInfo(param1);
            this.itemInfos.push(_loc8_);
            ItemManager.addItem(_loc8_.itemID,_loc8_.itemNum);
            _loc4_++;
         }
         _loc3_ = int(param1.readUnsignedInt());
         this.equipInfos = new Vector.<SingleEquipInfo>();
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc6_ = new SingleEquipInfo();
            _loc6_.itemID = param1.readUnsignedInt();
            _loc6_.leftTime = param1.readUnsignedInt();
            _loc6_.duration = param1.readUnsignedInt();
            _loc6_.strengthenLV = param1.readUnsignedInt();
            _loc6_.classType = param1.readUnsignedInt();
            _loc6_.classValue = param1.readUnsignedInt();
            _loc6_.ronglianMode = param1.readUnsignedInt();
            _loc6_.tradeMode = param1.readUnsignedInt();
            _loc6_.legendValue1 = param1.readUnsignedInt();
            _loc6_.legendValue2 = param1.readUnsignedInt();
            _loc6_.legendValue3 = param1.readUnsignedInt();
            _loc9_ = 0;
            while(_loc9_ < 6)
            {
               param1.readUnsignedInt();
               _loc9_++;
            }
            _loc6_.enabledMagicWeaponID = param1.readUnsignedInt();
            this.equipInfos.push(_loc6_);
            ItemManager.addEquip(_loc6_,_loc7_ == false);
            _loc4_++;
         }
         if(_loc7_)
         {
            _loc10_ = this.equipInfos.concat(MainManager.actorInfo.clothes).concat(MainManager.actorInfo.fashionClothes);
            MainManager.actorModel.execBehavior(new ClothBehavior(_loc10_));
         }
      }
      
      private function getWearedEquipAndDelete(param1:int) : SingleEquipInfo
      {
         var _loc4_:SingleEquipInfo = null;
         var _loc2_:Vector.<SingleEquipInfo> = MainManager.actorInfo.clothes;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc4_ = _loc2_[_loc3_];
            if(param1 == _loc4_.leftTime)
            {
               _loc2_.splice(_loc3_,1);
               return _loc4_;
            }
            _loc3_++;
         }
         return null;
      }
   }
}

