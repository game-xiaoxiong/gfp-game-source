package com.gfp.core.info.item
{
   import com.gfp.core.config.xml.ItemXMLInfo;
   import flash.utils.IDataInput;
   
   public class ChangeClothInfo
   {
      
      private var _clothArray:Vector.<SingleEquipInfo>;
      
      private var _fashionArray:Vector.<SingleEquipInfo>;
      
      public function ChangeClothInfo(param1:IDataInput)
      {
         var _loc4_:SingleEquipInfo = null;
         var _loc5_:int = 0;
         var _loc6_:uint = 0;
         super();
         var _loc2_:uint = param1.readUnsignedInt();
         this._clothArray = new Vector.<SingleEquipInfo>(_loc2_,true);
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = new SingleEquipInfo();
            _loc4_.itemID = param1.readUnsignedInt();
            _loc4_.leftTime = param1.readUnsignedInt();
            _loc4_.duration = param1.readUnsignedInt();
            _loc4_.strengthenLV = param1.readUnsignedInt();
            _loc4_.jewelrys = [];
            _loc5_ = 0;
            while(_loc5_ < 5)
            {
               _loc4_.jewelrys.push(param1.readUnsignedInt());
               _loc5_++;
            }
            _loc4_.skillID = param1.readUnsignedInt();
            _loc4_.skillRate = param1.readUnsignedInt();
            _loc4_.legendValue1 = param1.readUnsignedInt();
            _loc4_.legendValue2 = param1.readUnsignedInt();
            _loc4_.legendValue3 = param1.readUnsignedInt();
            _loc4_.gildSkillID = param1.readUnsignedInt();
            _loc4_.classType = param1.readUnsignedInt();
            _loc4_.classValue = param1.readUnsignedInt();
            _loc4_.ronglianMode = param1.readUnsignedInt();
            _loc4_.tradeMode = param1.readUnsignedInt();
            _loc5_ = 0;
            while(_loc5_ < 6)
            {
               param1.readUnsignedInt();
               _loc5_++;
            }
            _loc4_.enabledMagicWeaponID = param1.readUnsignedInt();
            _loc6_ = ItemXMLInfo.getEquipPart(_loc4_.itemID);
            _loc4_.part = _loc6_;
            this._clothArray[_loc3_] = _loc4_;
            _loc3_++;
         }
         _loc2_ = param1.readUnsignedInt();
         this._fashionArray = new Vector.<SingleEquipInfo>(_loc2_,true);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = new SingleEquipInfo();
            _loc4_.itemID = param1.readUnsignedInt();
            _loc4_.leftTime = param1.readUnsignedInt();
            _loc4_.duration = param1.readUnsignedInt();
            _loc4_.strengthenLV = param1.readUnsignedInt();
            _loc4_.skillID = param1.readUnsignedInt();
            _loc4_.skillRate = param1.readUnsignedInt();
            _loc4_.legendValue1 = param1.readUnsignedInt();
            _loc4_.legendValue2 = param1.readUnsignedInt();
            _loc4_.legendValue3 = param1.readUnsignedInt();
            this._fashionArray[_loc3_] = _loc4_;
            _loc3_++;
         }
      }
      
      public function get cloths() : Vector.<SingleEquipInfo>
      {
         return this._clothArray;
      }
      
      public function get fashionCloths() : Vector.<SingleEquipInfo>
      {
         return this._fashionArray;
      }
   }
}

