package org.taomee.motion
{
   import flash.geom.Point;
   
   public class BezierEase
   {
      
      public var points:Array;
      
      private var firstNode:Point;
      
      private var lastNode:Point;
      
      public function BezierEase()
      {
         super();
         this.points = [];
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
         this.firstNode = new Point(0,param2);
         this.lastNode = new Point(1,param2 + param3);
         var _loc6_:Array = [this.firstNode].concat(this.points);
         _loc6_.push(this.lastNode);
         return CustomEase.getYForPercent(_loc5_,_loc6_);
      }
   }
}

