package com.gfp.core.utils.strength
{
   import com.gfp.core.config.xml.ItemXMLInfo;
   
   public class StrengthAttackUtil
   {
      
      public function StrengthAttackUtil()
      {
         super();
      }
      
      public static function getWhiteAtk(param1:int, param2:uint) : uint
      {
         var _loc3_:uint = ItemXMLInfo.getUserLevel(param1);
         if(_loc3_ >= 115)
         {
            _loc3_ = 120;
         }
         var _loc4_:Number = 0;
         switch(param2)
         {
            case 15:
               _loc4_ += getFloor(_loc3_);
            case 14:
               _loc4_ += getFloor(_loc3_);
            case 13:
               _loc4_ += getFloor(_loc3_);
            case 12:
               _loc4_ += getFloor(_loc3_);
            case 11:
               _loc4_ += getFloor(_loc3_ / 3);
            case 10:
               _loc4_ += getFloor(_loc3_ / 3);
            case 9:
               _loc4_ += getFloor(_loc3_ * 0.75);
            case 8:
               _loc4_ += getFloor(_loc3_ / 4);
            case 7:
               _loc4_ += getFloor(_loc3_ / 4);
            case 6:
               _loc4_ += getFloor(_loc3_ / 2);
            case 5:
               _loc4_ += getFloor(_loc3_ / 6);
            case 4:
               _loc4_ += getFloor(_loc3_ / 6);
            case 3:
               _loc4_ += getFloor(_loc3_ / 2);
            case 2:
               _loc4_ += getFloor(_loc3_ / 6);
            case 1:
               _loc4_ += getFloor(_loc3_ / 6);
         }
         return _loc4_;
      }
      
      public static function getGreenAtk(param1:int, param2:uint) : uint
      {
         var _loc3_:uint = ItemXMLInfo.getUserLevel(param1);
         if(_loc3_ >= 115)
         {
            _loc3_ = 120;
         }
         var _loc4_:Number = 0;
         if(_loc3_ >= 10)
         {
            switch(param2)
            {
               case 15:
                  _loc4_ += getFloor(_loc3_ * 1.2);
               case 14:
                  _loc4_ += getFloor(_loc3_ * 1.2);
               case 13:
                  _loc4_ += getFloor(_loc3_ * 1.2);
               case 12:
                  _loc4_ += getFloor(_loc3_ * 1.2);
               case 11:
                  _loc4_ += getFloor(_loc3_ * 0.4);
               case 10:
                  _loc4_ += getFloor(_loc3_ * 0.4);
               case 9:
                  _loc4_ += getFloor(_loc3_ * 0.9);
               case 8:
                  _loc4_ += getFloor(_loc3_ / 4);
               case 7:
                  _loc4_ += getFloor(_loc3_ * 0.3);
               case 6:
                  _loc4_ += getFloor(_loc3_ * 0.6);
               case 5:
                  _loc4_ += getFloor(_loc3_ / 5);
               case 4:
                  _loc4_ += getFloor(_loc3_ / 5);
               case 3:
                  _loc4_ += getFloor(_loc3_ * 0.6);
               case 2:
                  _loc4_ += getFloor(_loc3_ / 5);
               case 1:
                  _loc4_ += getFloor(_loc3_ / 5);
            }
         }
         return _loc4_;
      }
      
      public static function getBuleAtk(param1:int, param2:uint) : uint
      {
         var _loc5_:Number = NaN;
         var _loc3_:uint = ItemXMLInfo.getUserLevel(param1);
         if(_loc3_ >= 115)
         {
            _loc3_ = 120;
         }
         var _loc4_:Number = 0;
         if(_loc3_ >= 45)
         {
            switch(param2)
            {
               case 15:
                  _loc4_ += getFloor(Math.sqrt((_loc3_ - 28) / 18) * _loc3_ * 2);
               case 14:
                  _loc4_ += getFloor(Math.sqrt((_loc3_ - 28) / 18) * _loc3_ * 2);
               case 13:
                  _loc4_ += getFloor(Math.sqrt((_loc3_ - 28) / 18) * _loc3_ * 2);
               case 12:
                  _loc4_ += getFloor(Math.sqrt((_loc3_ - 28) / 18) * _loc3_ * 2);
               case 11:
                  _loc4_ += getFloor(Math.sqrt((_loc3_ - 28) / 18) * _loc3_ / 2);
               case 10:
                  _loc4_ += getFloor(Math.sqrt((_loc3_ - 28) / 18) * _loc3_ / 2);
               case 9:
                  _loc4_ += getFloor(Math.sqrt((_loc3_ - 28) / 18) * _loc3_);
               case 8:
                  _loc4_ += getFloor(Math.sqrt((_loc3_ - 28) / 18) * _loc3_ * 1.5);
               case 7:
                  _loc4_ += getFloor(Math.sqrt((_loc3_ - 28) / 18) * _loc3_ * 3 / 8);
               case 6:
                  _loc5_ = getFloor(Math.sqrt((_loc3_ - 28) / 18) * _loc3_ * 3 / 8);
                  _loc4_ += _loc5_;
                  strengthLog("蓝装大于45强化6：" + _loc5_);
               case 5:
                  _loc5_ = getFloor(Math.sqrt((_loc3_ - 28) / 18) * _loc3_ / 4);
                  _loc4_ += _loc5_;
                  strengthLog("蓝装大于45强化5：" + _loc5_);
               case 4:
                  _loc5_ = getFloor(Math.sqrt((_loc3_ - 28) / 18) * _loc3_ / 4);
                  _loc4_ += _loc5_;
                  strengthLog("蓝装大于45强化4：" + _loc5_);
               case 3:
                  _loc5_ = getFloor(Math.sqrt((_loc3_ - 28) / 18) * _loc3_);
                  _loc4_ += _loc5_;
                  strengthLog("蓝装大于45强化3：" + _loc5_);
               case 2:
                  _loc5_ = getFloor(Math.sqrt((_loc3_ - 28) / 18) * _loc3_ / 4);
                  _loc4_ += _loc5_;
                  strengthLog("蓝装大于45强化2：" + _loc5_);
               case 1:
                  _loc5_ = getFloor(Math.sqrt((_loc3_ - 28) / 18) * _loc3_ / 4);
                  _loc4_ += _loc5_;
                  strengthLog("蓝装大于45强化1：" + _loc5_);
            }
         }
         else if(_loc3_ < 45)
         {
            switch(param2)
            {
               case 15:
                  _loc4_ += getFloor(_loc3_ * 2);
               case 14:
                  _loc4_ += getFloor(_loc3_ * 2);
               case 13:
                  _loc4_ += getFloor(_loc3_ * 2);
               case 12:
                  _loc4_ += getFloor(_loc3_ * 2);
               case 11:
                  _loc4_ += getFloor(_loc3_ * 0.5);
               case 10:
                  _loc4_ += getFloor(_loc3_ * 0.5);
               case 9:
                  _loc4_ += getFloor(_loc3_ * 1.5);
               case 8:
                  _loc4_ += getFloor(_loc3_ * 3 / 8);
               case 7:
                  _loc4_ += getFloor(_loc3_ * 3 / 8);
               case 6:
                  _loc5_ = getFloor(_loc3_);
                  _loc4_ += _loc5_;
                  strengthLog("蓝装 小于 45强化6：" + _loc5_);
               case 5:
                  _loc5_ = getFloor(_loc3_ / 4);
                  _loc4_ += _loc5_;
                  strengthLog("蓝装 小于 45强化5：" + _loc5_);
               case 4:
                  _loc5_ = getFloor(_loc3_ / 4);
                  _loc4_ += _loc5_;
                  strengthLog("蓝装 小于 45强化4：" + _loc5_);
               case 3:
                  _loc5_ = getFloor(_loc3_);
                  _loc4_ += _loc5_;
                  strengthLog("蓝装 小于 45强化3：" + _loc5_);
               case 2:
                  _loc5_ = getFloor(_loc3_ / 4);
                  _loc4_ += _loc5_;
                  strengthLog("蓝装 小于 45强化2：" + _loc5_);
               case 1:
                  _loc5_ = getFloor(_loc3_ / 4);
                  _loc4_ += _loc5_;
                  strengthLog("蓝装 小于 45强化1：" + _loc5_);
            }
         }
         return _loc4_;
      }
      
      public static function getGoldAtk(param1:int, param2:uint) : uint
      {
         var _loc5_:int = 0;
         var _loc6_:Array = null;
         var _loc3_:uint = ItemXMLInfo.getUserLevel(param1);
         if(_loc3_ >= 115)
         {
            _loc3_ = 120;
         }
         var _loc4_:Array = [];
         if(ItemXMLInfo.isTurnBack(param1) == false)
         {
            _loc5_ = 0;
            while(_loc5_ < 122)
            {
               if(_loc5_ <= 34)
               {
                  _loc4_[_loc5_] = 0.02 + _loc5_ * 0.02;
               }
               else
               {
                  _loc4_[_loc5_] = 0.71 + (_loc5_ - 35) * 0.01;
               }
               _loc5_++;
            }
            _loc6_ = [12540,15048,18058,21669,26003,28603,31464,34610,38071];
            return _loc4_[param2 - 1] * (_loc6_[int(_loc3_ - 30) / 10] + (_loc6_[int(_loc3_ - 30) / 10 + 1] - _loc6_[int(_loc3_ - 30) / 10]) * 0.2) * 0.2;
         }
         _loc5_ = 0;
         while(_loc5_ < 122)
         {
            if(_loc5_ <= 34)
            {
               _loc4_[_loc5_] = 0.02 + _loc5_ * 0.02;
            }
            else
            {
               _loc4_[_loc5_] = 0.71 + (_loc5_ - 35) * 0.01;
            }
            _loc5_++;
         }
         _loc6_ = [15650,18780,22536,27044,33076,42999,54844,69609,104414,156621,256289,469863,582677];
         return _loc6_[int((_loc3_ - 30) / 10)] * _loc4_[param2 - 1] * 0.2;
      }
      
      public static function getGoldDefense(param1:int, param2:uint) : uint
      {
         var _loc4_:Array = null;
         var _loc5_:Array = null;
         var _loc3_:uint = ItemXMLInfo.getUserLevel(param1);
         if(_loc3_ >= 115)
         {
            _loc3_ = 120;
         }
         if(ItemXMLInfo.isTurnBack(param1) == false)
         {
            _loc4_ = [0.02,0.05,0.1,0.16,0.22,0.29,0.36,0.46,0.57,0.69,0.83,1,1.1,1.23,1.4];
            _loc5_ = [12540,15048,18058,21669,26003,28603,31464,34610,38071];
            return _loc4_[param2 - 1] * (_loc5_[int(_loc3_ - 30) / 10] + (_loc5_[int(_loc3_ - 30) / 10 + 1] - _loc5_[int(_loc3_ - 30) / 10]) * 0.2) * 0.2;
         }
         _loc4_ = [0.02,0.05,0.1,0.16,0.22,0.29,0.36,0.46,0.57,0.69,0.83,1,1.1,1.23,1.4];
         _loc5_ = [15650,18780,22536,27044,33076,42999,54844,69609,104414,156621,256289,469863,582677];
         return _loc5_[int((_loc3_ - 30) / 10)] * _loc4_[param2 - 1] * 0.2;
      }
      
      private static function strengthLog(param1:String) : void
      {
      }
      
      private static function getFloor(param1:Number) : Number
      {
         return param1;
      }
   }
}

