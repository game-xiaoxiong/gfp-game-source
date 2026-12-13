package org.taomee.utils
{
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class BitmapDataUtil
   {
      
      public function BitmapDataUtil()
      {
         super();
      }
      
      public static function makeList(param1:BitmapData, param2:int, param3:int, param4:uint, param5:Array = null) : Array
      {
         var _loc6_:int = 0;
         var _loc7_:int = int(Math.min(param1.width,2880) / param2);
         var _loc8_:int = int(Math.min(param1.height,2880) / param3);
         var _loc9_:int = 0;
         var _loc10_:BitmapData = null;
         var _loc11_:Array = new Array(param4);
         var _loc12_:Rectangle = new Rectangle(0,0,param2,param3);
         var _loc13_:Point = new Point();
         var _loc14_:int = 0;
         loop0:
         while(_loc14_ < _loc8_)
         {
            _loc6_ = 0;
            while(true)
            {
               if(_loc6_ >= _loc7_)
               {
                  _loc14_++;
                  continue loop0;
               }
               if(_loc9_ >= param4)
               {
                  break;
               }
               _loc12_.x = _loc6_ * param2;
               _loc12_.y = _loc14_ * param3;
               if(param5)
               {
                  if(param5.indexOf(_loc9_) != -1)
                  {
                     _loc10_ = new BitmapData(param2,param3);
                     _loc10_.copyPixels(param1,_loc12_,_loc13_);
                     _loc11_[_loc9_] = _loc10_;
                  }
                  else
                  {
                     _loc11_[_loc9_] = null;
                  }
               }
               else
               {
                  _loc10_ = new BitmapData(param2,param3);
                  _loc10_.copyPixels(param1,_loc12_,_loc13_);
                  _loc11_[_loc9_] = _loc10_;
               }
               _loc9_++;
               _loc6_++;
            }
            return _loc11_;
         }
         return _loc11_;
      }
   }
}

