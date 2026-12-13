package org.taomee.motion
{
   import flash.geom.Point;
   
   public class CustomEase
   {
      
      public var points:Array;
      
      private var firstNode:Point;
      
      private var lastNode:Point;
      
      public function CustomEase()
      {
         super();
         this.points = [];
         this.firstNode = new Point(0,0);
         this.lastNode = new Point(1,1);
      }
      
      internal static function getYForPercent(param1:Number, param2:Array) : Number
      {
         var _loc8_:int = 0;
         var _loc9_:BezierSegment = null;
         var _loc3_:BezierSegment = new BezierSegment(param2[0],param2[1],param2[2],param2[3]);
         var _loc4_:Array = [_loc3_];
         var _loc5_:int = 3;
         while(_loc5_ < param2.length - 3)
         {
            _loc4_.push(new BezierSegment(param2[_loc5_],param2[_loc5_ + 1],param2[_loc5_ + 2],param2[_loc5_ + 3]));
            _loc5_ += 3;
         }
         var _loc6_:BezierSegment = _loc3_;
         if(param2.length >= 5)
         {
            _loc8_ = 0;
            while(_loc8_ < _loc4_.length)
            {
               _loc9_ = _loc4_[_loc8_];
               if(_loc9_.a.x <= param1 && param1 <= _loc9_.d.x)
               {
                  _loc6_ = _loc9_;
                  break;
               }
               _loc8_++;
            }
         }
         return _loc6_.getYForX(param1);
      }
      
      public function getValue(param1:Number, param2:Number, param3:Number, param4:Number) : Number
      {
         if(param4 <= 0)
         {
            return NaN;
         }
         var _loc5_:Number = param1 / param4;
         if(_loc5_ <= 0)
         {
            return param2;
         }
         if(_loc5_ >= 1)
         {
            return param2 + param3;
         }
         var _loc6_:Array = [this.firstNode].concat(this.points);
         _loc6_.push(this.lastNode);
         var _loc7_:Number = getYForPercent(_loc5_,_loc6_);
         return param2 + _loc7_ * param3;
      }
   }
}

