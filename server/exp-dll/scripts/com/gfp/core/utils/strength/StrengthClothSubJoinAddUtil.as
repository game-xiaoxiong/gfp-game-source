package com.gfp.core.utils.strength
{
   import com.gfp.core.config.xml.ItemXMLInfo;
   import org.taomee.ds.HashMap;
   
   public class StrengthClothSubJoinAddUtil
   {
      
      public function StrengthClothSubJoinAddUtil()
      {
         super();
      }
      
      public static function getClothoesSubjoinAdd(param1:uint, param2:uint) : HashMap
      {
         if(ItemXMLInfo.isTurnBack(param1))
         {
            return getTurnBackClothoesAdd(param1,param2);
         }
         return getNotTurnBackClothoesAdd(param1,param2);
      }
      
      private static function getTurnBackClothoesAdd(param1:uint, param2:uint) : HashMap
      {
         var _loc6_:uint = 0;
         var _loc7_:uint = 0;
         var _loc8_:uint = 0;
         var _loc3_:uint = ItemXMLInfo.getUserLevel(param1);
         if(_loc3_ >= 115)
         {
            _loc3_ = 120;
         }
         var _loc4_:uint = ItemXMLInfo.getQualityLevel(param1);
         var _loc5_:HashMap = new HashMap();
         if(param2 >= 4)
         {
            _loc6_ += StrengthenConfigData.bodyQualityAdd[_loc4_ - 2][uint((_loc3_ - 30) / 10)] * 0.2 * 0.01;
         }
         if(param2 >= 8)
         {
            _loc7_ += StrengthenConfigData.liqiAdd[_loc4_ - 2][uint((_loc3_ - 30) / 10)] * 0.2 * 0.02;
         }
         if(param2 >= 12)
         {
            _loc8_ += StrengthenConfigData.dodgeAdd[_loc4_ - 2][uint((_loc3_ - 30) / 10)] * 0.2 * 0.03;
         }
         _loc5_.add("bodyQuality",_loc6_);
         _loc5_.add("liqi",_loc7_);
         _loc5_.add("dodge",_loc8_);
         return _loc5_;
      }
      
      private static function getNotTurnBackClothoesAdd(param1:uint, param2:uint) : HashMap
      {
         var _loc3_:uint = ItemXMLInfo.getQualityLevel(param1);
         var _loc4_:HashMap = new HashMap();
         if(_loc3_ == ItemXMLInfo.QUALITY_WHITE)
         {
            _loc4_ = getWhiteClothesSubjoinAdd(param1,param2);
         }
         else if(_loc3_ == ItemXMLInfo.QUALITY_GREEN)
         {
            _loc4_ = getGreenClothesSubjoinAdd(param1,param2);
         }
         else if(_loc3_ == ItemXMLInfo.QUALITY_BLUE)
         {
            _loc4_ = getBlueClothesSubjoinAdd(param1,param2);
         }
         else
         {
            _loc4_ = getPurpleClothesSubjoinAdd(param1,param2);
         }
         return _loc4_;
      }
      
      private static function getWhiteClothesSubjoinAdd(param1:uint, param2:uint) : HashMap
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
         if(param2 >= 12)
         {
            _loc6_ = getFloor(_loc3_ * 0.18);
            _loc9_ += _loc6_;
         }
         if(param2 >= 8)
         {
            _loc6_ = getFloor(_loc3_ * 0.135);
            _loc8_ += _loc6_;
         }
         if(param2 >= 4)
         {
            _loc6_ = getFloor(_loc3_ * 0.09);
            _loc7_ += _loc6_;
         }
         _loc4_.add("bodyQuality",_loc7_);
         _loc4_.add("hp",_loc8_);
         _loc4_.add("dodge",_loc9_);
         return _loc4_;
      }
      
      private static function getGreenClothesSubjoinAdd(param1:uint, param2:uint) : HashMap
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
         if(param2 >= 12)
         {
            _loc6_ = getFloor(_loc3_ * 0.24);
            _loc9_ += _loc6_;
         }
         if(param2 >= 8)
         {
            _loc6_ = getFloor(_loc3_ * 0.18);
            _loc8_ += _loc6_;
         }
         if(param2 >= 4)
         {
            _loc6_ = getFloor(_loc3_ * 0.12);
            _loc7_ += _loc6_;
         }
         _loc4_.add("bodyQuality",_loc7_);
         _loc4_.add("hp",_loc8_);
         _loc4_.add("dodge",_loc9_);
         return _loc4_;
      }
      
      private static function getBlueClothesSubjoinAdd(param1:uint, param2:uint) : HashMap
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
            if(param2 >= 12)
            {
               _loc6_ = getFloor(_loc3_ * 0.3);
               _loc9_ += _loc6_;
            }
            if(param2 >= 8)
            {
               _loc6_ = getFloor(_loc3_ * 0.225);
               _loc8_ += _loc6_;
            }
            if(param2 >= 4)
            {
               _loc6_ = getFloor(_loc3_ * 0.15);
               _loc7_ += _loc6_;
            }
         }
         else
         {
            if(param2 >= 12)
            {
               _loc6_ = getFloor(Math.sqrt((_loc3_ - 28) / 18) * _loc3_ * 0.3);
               _loc9_ += _loc6_;
            }
            if(param2 >= 8)
            {
               _loc6_ = getFloor(Math.sqrt((_loc3_ - 28) / 18) * _loc3_ * 0.225);
               _loc8_ += _loc6_;
            }
            if(param2 >= 4)
            {
               _loc6_ = getFloor(Math.sqrt((_loc3_ - 28) / 18) * _loc3_ * 0.15);
               _loc7_ += _loc6_;
            }
         }
         _loc4_.add("bodyQuality",_loc7_);
         _loc4_.add("hp",_loc8_);
         _loc4_.add("dodge",_loc9_);
         return _loc4_;
      }
      
      private static function getPurpleClothesSubjoinAdd(param1:uint, param2:uint) : HashMap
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
            if(param2 >= 12)
            {
               _loc6_ = getFloor(_loc3_ * 0.3);
               _loc9_ += _loc6_;
            }
            if(param2 >= 8)
            {
               _loc6_ = getFloor(_loc3_ * 0.225);
               _loc8_ += _loc6_;
            }
            if(param2 >= 4)
            {
               _loc6_ = getFloor(_loc3_ * 0.15);
               _loc7_ += _loc6_;
            }
         }
         else
         {
            if(param2 >= 12)
            {
               _loc6_ = getFloor(Math.sqrt((_loc3_ - 28) / 18) * _loc3_ * 0.3);
               _loc9_ += _loc6_;
            }
            if(param2 >= 8)
            {
               _loc6_ = getFloor(Math.sqrt((_loc3_ - 28) / 18) * _loc3_ * 0.225);
               _loc8_ += _loc6_;
            }
            if(param2 >= 4)
            {
               _loc6_ = getFloor(Math.sqrt((_loc3_ - 28) / 18) * _loc3_ * 0.15);
               _loc7_ += _loc6_;
            }
         }
         _loc4_.add("bodyQuality",_loc7_);
         _loc4_.add("hp",_loc8_);
         _loc4_.add("dodge",_loc9_);
         return _loc4_;
      }
      
      private static function getFloor(param1:Number) : uint
      {
         return uint(param1);
      }
   }
}

