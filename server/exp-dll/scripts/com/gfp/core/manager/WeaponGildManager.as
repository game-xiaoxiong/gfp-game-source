package com.gfp.core.manager
{
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.utils.EquipPart;
   
   public class WeaponGildManager
   {
      
      private static var _instance:WeaponGildManager;
      
      public const GILD_SKILLS:Array = [[4220101,4220102,4220103],[4220201,4220202,4220203],[4220301,4220302,4220303],[4220401,4220402,4220403],[4220501,4220502,4220503],[4220601,4220602,4220603],[4220701,4220702,4220703],[4220801,4220802,4220803]];
      
      private const ADD_ATK:Array = [[64,94,131,163,204],[94,131,163,204,255],[131,163,204,255,319],[163,204,255,319,478],[204,255,319,478,717]];
      
      private const ADD_ATK_TURNBACK:Array = [[64,94,131,163,204],[94,131,163,204,255],[131,163,204,255,319],[163,204,255,319,478],[204,255,319,478,717],[255,319,478,717,1434],[319,478,717,1434,2152],[478,717,1434,2152,3228],[717,1434,2152,3228,4844]];
      
      private const NEED_MATERIAL_COUNT:Array = [[6,9,12,15,19],[9,12,15,19,23],[12,15,19,23,29],[15,19,23,29,44],[19,23,29,44,66]];
      
      private const NEED_MATERIAL_COUNT_TURNBACK:Array = [[6,9,12,15,19],[9,12,15,19,23],[12,15,19,23,29],[15,19,23,29,44],[19,23,29,44,66],[23,29,44,66,131],[29,44,66,131,197],[44,66,131,197,296,443],[66,131,197,296,443]];
      
      public function WeaponGildManager()
      {
         super();
      }
      
      public static function get instance() : WeaponGildManager
      {
         return _instance = _instance || new WeaponGildManager();
      }
      
      public static function getActorGildSkillID() : int
      {
         var _loc2_:SingleEquipInfo = null;
         var _loc1_:Array = ItemManager.warCloth;
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_.part == EquipPart.WEAPON && ItemXMLInfo.isMagicWeapon(_loc2_.itemID) == false)
            {
               return _loc2_.gildSkillID;
            }
         }
         return 0;
      }
      
      public function getAddAtk(param1:int) : int
      {
         var _loc4_:int = 0;
         if(this.availableGild(param1) == false)
         {
            return 0;
         }
         var _loc2_:int = int(ItemXMLInfo.getQualityLevel(param1));
         var _loc3_:int = int(ItemXMLInfo.getUserLevel(param1));
         if(ItemXMLInfo.isTurnBack(param1))
         {
            _loc4_ = int((_loc3_ - 30) * 0.1);
            if(_loc4_ >= this.ADD_ATK_TURNBACK.length)
            {
               _loc4_ = this.ADD_ATK_TURNBACK.length - 1;
            }
            return this.ADD_ATK_TURNBACK[_loc4_][_loc2_ - 2];
         }
         _loc4_ = int((_loc3_ - 60) * 0.1);
         if(_loc4_ >= this.ADD_ATK.length)
         {
            _loc4_ = this.ADD_ATK.length - 1;
         }
         return this.ADD_ATK[_loc4_][_loc2_ - 2];
      }
      
      public function getNeedMaterialCount(param1:int) : int
      {
         var _loc4_:int = 0;
         if(this.availableGild(param1) == false)
         {
            return 0;
         }
         var _loc2_:int = int(ItemXMLInfo.getQualityLevel(param1));
         var _loc3_:int = int(ItemXMLInfo.getUserLevel(param1));
         if(ItemXMLInfo.isTurnBack(param1))
         {
            _loc4_ = int((_loc3_ - 30) * 0.1);
            if(_loc4_ >= this.NEED_MATERIAL_COUNT_TURNBACK.length)
            {
               _loc4_ = this.NEED_MATERIAL_COUNT_TURNBACK.length - 1;
            }
            return this.NEED_MATERIAL_COUNT_TURNBACK[_loc4_][_loc2_ - 2];
         }
         _loc4_ = int((_loc3_ - 60) * 0.1);
         if(_loc4_ >= this.NEED_MATERIAL_COUNT.length)
         {
            _loc4_ = this.NEED_MATERIAL_COUNT.length - 1;
         }
         return this.NEED_MATERIAL_COUNT[_loc4_][_loc2_ - 2];
      }
      
      public function availableGild(param1:int) : Boolean
      {
         if(ItemXMLInfo.isMagicWeapon(param1))
         {
            return false;
         }
         var _loc2_:uint = ItemXMLInfo.getEquipPart(param1);
         if(_loc2_ != EquipPart.WEAPON)
         {
            return false;
         }
         var _loc3_:int = int(ItemXMLInfo.getQualityLevel(param1));
         if(_loc3_ < 2 || _loc3_ > 6)
         {
            return false;
         }
         var _loc4_:int = int(ItemXMLInfo.getUserLevel(param1));
         if(ItemXMLInfo.isTurnBack(param1))
         {
            if(_loc4_ < 30)
            {
               return false;
            }
         }
         else if(_loc4_ < 60)
         {
            return false;
         }
         if(ItemXMLInfo.getCatID(param1) == 40)
         {
            return false;
         }
         return true;
      }
   }
}

