package com.gfp.core.utils.strength
{
   import com.gfp.core.config.xml.ItemXMLInfo;
   import org.taomee.ds.HashMap;
   
   public class StrengthWeaponSubJoinAddUtil
   {
      
      public function StrengthWeaponSubJoinAddUtil()
      {
         super();
      }
      
      public static function getWeaponSubjoinAdd(param1:uint, param2:uint) : HashMap
      {
         if(ItemXMLInfo.isTurnBack(param1))
         {
            return getTurnBackWeaponSubAdd(param1,param2);
         }
         return getNotTurnBackWeaponSubAdd(param1,param2);
      }
      
      private static function getTurnBackWeaponSubAdd(param1:uint, param2:uint) : HashMap
      {
         var _loc3_:HashMap = new HashMap();
         var _loc4_:uint = ItemXMLInfo.getUserLevel(param1);
         if(_loc4_ >= 115)
         {
            _loc4_ = 120;
         }
         var _loc5_:uint = ItemXMLInfo.getQualityLevel(param1);
         var _loc6_:Number = 0;
         var _loc7_:Number = 0;
         var _loc8_:Number = 0;
         if(param2 >= 4)
         {
            _loc6_ += StrengthenConfigData.agilityADD[_loc5_ - 2][uint((_loc4_ - 30) / 10)] * 0.2 * 0.03;
         }
         if(param2 >= 8)
         {
            _loc7_ += StrengthenConfigData.strengthADD[_loc5_ - 2][uint((_loc4_ - 30) / 10)] * 0.2 * 0.05;
         }
         if(param2 >= 12)
         {
            _loc8_ += StrengthenConfigData.hitAdd[_loc5_ - 2][uint((_loc4_ - 30) / 10)] * 0.2 * 0.08;
         }
         _loc3_.add("agility",int(_loc6_));
         _loc3_.add("strength",int(_loc7_));
         _loc3_.add("hit",int(_loc8_));
         return _loc3_;
      }
      
      private static function getNotTurnBackWeaponSubAdd(param1:uint, param2:uint) : HashMap
      {
         var _loc3_:uint = ItemXMLInfo.getQualityLevel(param1);
         var _loc4_:HashMap = new HashMap();
         if(_loc3_ == ItemXMLInfo.QUALITY_WHITE)
         {
            _loc4_ = getWhiteWeaponSubjoinAdd(param1,param2);
         }
         else if(_loc3_ == ItemXMLInfo.QUALITY_GREEN)
         {
            _loc4_ = getGreenWeaponSubjoinAdd(param1,param2);
         }
         else if(_loc3_ == ItemXMLInfo.QUALITY_BLUE)
         {
            _loc4_ = getBlueWeaponSubjoinAdd(param1,param2);
         }
         else
         {
            _loc4_ = getPurpleWeaponSubjoinAdd(param1,param2);
         }
         return _loc4_;
      }
      
      private static function getWhiteWeaponSubjoinAdd(param1:uint, param2:uint) : HashMap
      {
         var _loc5_:uint = 0;
         var _loc6_:uint = 0;
         var _loc7_:uint = 0;
         var _loc8_:uint = 0;
         var _loc9_:uint = 0;
         var _loc3_:uint = ItemXMLInfo.getUserLevel(param1);
         if(_loc3_ >= 115)
         {
            _loc3_ = 120;
         }
         var _loc4_:HashMap = new HashMap();
         if(param2 >= 80)
         {
            _loc6_ = getFloor(_loc3_ * 0.48);
            _loc9_ += _loc6_;
         }
         if(param2 >= 40)
         {
            _loc6_ = getFloor(_loc3_ * 0.36);
            _loc8_ += _loc6_;
         }
         if(param2 >= 20)
         {
            _loc6_ = getFloor(_loc3_ * 0.24);
            _loc7_ += _loc6_;
         }
         _loc4_.add("agility",_loc7_);
         _loc4_.add("strength",_loc8_);
         _loc4_.add("hit",_loc9_);
         return _loc4_;
      }
      
      private static function getGreenWeaponSubjoinAdd(param1:uint, param2:uint) : HashMap
      {
         var _loc5_:uint = 0;
         var _loc6_:uint = 0;
         var _loc7_:uint = 0;
         var _loc8_:uint = 0;
         var _loc9_:uint = 0;
         var _loc3_:uint = ItemXMLInfo.getUserLevel(param1);
         if(_loc3_ >= 115)
         {
            _loc3_ = 120;
         }
         var _loc4_:HashMap = new HashMap();
         if(param2 >= 80)
         {
            _loc6_ = getFloor(_loc3_ * 0.64);
            _loc9_ += _loc6_;
         }
         if(param2 >= 40)
         {
            _loc6_ = getFloor(_loc3_ * 0.48);
            _loc8_ += _loc6_;
         }
         if(param2 >= 20)
         {
            _loc6_ = getFloor(_loc3_ * 0.32);
            _loc7_ += _loc6_;
         }
         _loc4_.add("agility",_loc7_);
         _loc4_.add("strength",_loc8_);
         _loc4_.add("hit",_loc9_);
         return _loc4_;
      }
      
      private static function getBlueWeaponSubjoinAdd(param1:uint, param2:uint) : HashMap
      {
         var _loc5_:uint = 0;
         var _loc6_:uint = 0;
         var _loc7_:uint = 0;
         var _loc8_:uint = 0;
         var _loc9_:uint = 0;
         var _loc3_:uint = ItemXMLInfo.getUserLevel(param1);
         if(_loc3_ >= 115)
         {
            _loc3_ = 120;
         }
         var _loc4_:HashMap = new HashMap();
         if(_loc3_ < 45)
         {
            if(param2 >= 80)
            {
               _loc6_ = getFloor(_loc3_ * 0.8);
               _loc9_ += _loc6_;
            }
            if(param2 >= 40)
            {
               _loc6_ = getFloor(_loc3_ * 0.6);
               _loc8_ += _loc6_;
            }
            if(param2 >= 20)
            {
               _loc6_ = getFloor(_loc3_ * 0.4);
               _loc7_ += _loc6_;
            }
         }
         else
         {
            if(param2 >= 80)
            {
               _loc6_ = getFloor(Math.sqrt((_loc3_ - 28) / 18) * _loc3_ * 0.8);
               _loc9_ += _loc6_;
            }
            if(param2 >= 40)
            {
               _loc6_ = getFloor(Math.sqrt((_loc3_ - 28) / 18) * _loc3_ * 0.6);
               _loc8_ += _loc6_;
            }
            if(param2 >= 20)
            {
               _loc6_ = getFloor(Math.sqrt((_loc3_ - 28) / 18) * _loc3_ * 0.4);
               _loc7_ += _loc6_;
            }
         }
         _loc4_.add("agility",_loc7_);
         _loc4_.add("strength",_loc8_);
         _loc4_.add("hit",_loc9_);
         return _loc4_;
      }
      
      private static function getPurpleWeaponSubjoinAdd(param1:uint, param2:uint) : HashMap
      {
         var _loc5_:uint = 0;
         var _loc6_:uint = 0;
         var _loc7_:uint = 0;
         var _loc8_:uint = 0;
         var _loc9_:uint = 0;
         var _loc3_:uint = ItemXMLInfo.getUserLevel(param1);
         if(_loc3_ >= 115)
         {
            _loc3_ = 120;
         }
         var _loc4_:HashMap = new HashMap();
         if(_loc3_ < 45)
         {
            if(param2 >= 80)
            {
               _loc6_ = getFloor(_loc3_ * 0.8);
               _loc9_ += _loc6_;
            }
            if(param2 >= 40)
            {
               _loc6_ = getFloor(_loc3_ * 0.6);
               _loc8_ += _loc6_;
            }
            if(param2 >= 20)
            {
               _loc6_ = getFloor(_loc3_ * 0.4);
               _loc7_ += _loc6_;
            }
         }
         else
         {
            if(param2 >= 80)
            {
               _loc6_ = getFloor(Math.sqrt((_loc3_ - 28) / 18) * _loc3_ * 0.8);
               _loc9_ += _loc6_;
            }
            if(param2 >= 40)
            {
               _loc6_ = getFloor(Math.sqrt((_loc3_ - 28) / 18) * _loc3_ * 0.6);
               _loc8_ += _loc6_;
            }
            if(param2 >= 20)
            {
               _loc6_ = getFloor(Math.sqrt((_loc3_ - 28) / 18) * _loc3_ * 0.4);
               _loc7_ += _loc6_;
            }
         }
         _loc4_.add("agility",_loc7_);
         _loc4_.add("strength",_loc8_);
         _loc4_.add("hit",_loc9_);
         return _loc4_;
      }
      
      private static function getFloor(param1:Number) : uint
      {
         return uint(param1);
      }
   }
}

