package com.gfp.core.info.item
{
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.manager.MainManager;
   import flash.utils.IDataInput;
   
   public class EquipListInfo
   {
      
      private var _list:Array;
      
      private var _capacity:uint;
      
      private var partArray:Array = [];
      
      private var roleArray:Array = [];
      
      public function EquipListInfo(param1:IDataInput = null)
      {
         var _loc3_:int = 0;
         var _loc4_:SingleEquipInfo = null;
         var _loc5_:uint = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         super();
         this._list = new Array();
         this._capacity = param1.readUnsignedInt();
         var _loc2_:int = param1.readInt();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = new SingleEquipInfo();
            _loc4_.itemID = param1.readUnsignedInt();
            _loc4_.leftTime = param1.readUnsignedInt();
            _loc4_.duration = param1.readUnsignedInt();
            _loc4_.strengthenLV = param1.readUnsignedInt();
            _loc5_ = ItemXMLInfo.getEquipPart(_loc4_.itemID);
            if(_loc5_ == 2 || _loc5_ == 5 || _loc5_ == 10 || _loc5_ == 11)
            {
               _loc4_.strengthenLV = 0;
            }
            _loc4_.jewelrys = [];
            _loc6_ = 0;
            while(_loc6_ < 5)
            {
               _loc7_ = int(param1.readUnsignedInt());
               _loc4_.jewelrys.push(_loc7_);
               _loc6_++;
            }
            _loc4_.gotTimeInSecond = param1.readUnsignedInt();
            _loc4_.endTimeInSecond = param1.readUnsignedInt();
            _loc4_.skillID = param1.readUnsignedInt();
            _loc4_.skillRate = param1.readUnsignedInt();
            _loc4_.isEquiped = param1.readUnsignedInt() == 1;
            _loc4_.level = ItemXMLInfo.getUserLevel(_loc4_.itemID);
            _loc4_.qualityLevel = ItemXMLInfo.getQualityLevel(_loc4_.itemID);
            _loc4_.part = _loc5_;
            _loc4_.legendValue1 = param1.readUnsignedInt();
            _loc4_.legendValue2 = param1.readUnsignedInt();
            _loc4_.legendValue3 = param1.readUnsignedInt();
            _loc4_.gildSkillID = param1.readUnsignedInt();
            _loc4_.classType = param1.readUnsignedInt();
            _loc4_.classValue = param1.readUnsignedInt();
            _loc4_.ronglianMode = param1.readUnsignedInt();
            _loc4_.tradeMode = param1.readUnsignedInt();
            _loc6_ = 0;
            while(_loc6_ < 6)
            {
               param1.readUnsignedInt();
               _loc6_++;
            }
            _loc4_.enabledMagicWeaponID = param1.readUnsignedInt();
            this._list.push(_loc4_);
            _loc3_++;
         }
      }
      
      public function get list() : Array
      {
         this.sortList();
         return this._list;
      }
      
      public function get capacity() : uint
      {
         return this._capacity;
      }
      
      private function sortList() : void
      {
         this.roleArray = [11,1,2,3,4];
         var _loc1_:uint = MainManager.actorInfo.roleType;
         this.roleArray.splice(this.roleArray.indexOf(_loc1_),1);
         this.roleArray.unshift(_loc1_);
         this.partArray = [0,4,6,1,3,7,8,9,2,5,10];
         this._list.sort(this.sortFun);
      }
      
      private function sortFun(param1:*, param2:*) : int
      {
         var _loc3_:int = this.roleArray.indexOf(ItemXMLInfo.getEquipRole(param1.itemID));
         var _loc4_:int = this.roleArray.indexOf(ItemXMLInfo.getEquipRole(param2.itemID));
         var _loc5_:int = this.partArray.indexOf(param1.part);
         var _loc6_:int = this.partArray.indexOf(param2.part);
         if(_loc3_ > _loc4_)
         {
            return 1;
         }
         if(_loc3_ < _loc4_)
         {
            return -1;
         }
         if(_loc5_ > _loc6_)
         {
            return 1;
         }
         if(_loc5_ < _loc6_)
         {
            return -1;
         }
         if(param1.level < param2.level)
         {
            return 1;
         }
         if(param1.level > param2.level)
         {
            return -1;
         }
         if(param1.qualityLevel > param2.qualityLevel)
         {
            return 1;
         }
         if(param1.qualityLevel < param2.qualityLevel)
         {
            return -1;
         }
         return param1.strengthenLV < param2.strengthenLV ? 1 : -1;
      }
   }
}

