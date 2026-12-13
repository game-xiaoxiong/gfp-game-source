package org.taomee.utils
{
   import flash.geom.Point;
   
   public class GeomUtil
   {
      
      public static const R_T_D:Number = 180 / Math.PI;
      
      public static const D_T_R:Number = Math.PI / 180;
      
      public function GeomUtil()
      {
         super();
      }
      
      public static function radianToAngle(param1:Number) : Number
      {
         return param1 * R_T_D;
      }
      
      public static function angleToRadian(param1:Number) : Number
      {
         return param1 * D_T_R;
      }
      
      public static function angleSpeed(param1:Point, param2:Point) : Point
      {
         var _loc3_:Number = Math.atan2(param1.y - param2.y,param1.x - param2.x);
         return new Point(Math.cos(_loc3_),Math.sin(_loc3_));
      }
      
      public static function pointAngle(param1:Point, param2:Point) : Number
      {
         return Math.atan2(param1.y - param2.y,param1.x - param2.x) * R_T_D;
      }
      
      public static function pointRadian(param1:Number, param2:Number, param3:Number, param4:Number) : Number
      {
         return Math.atan2(param4 - param2,param3 - param1);
      }
      
      public static function angleToSpeed(param1:Number) : Point
      {
         var _loc2_:Number = param1 * D_T_R;
         return new Point(Math.cos(_loc2_),Math.sin(_loc2_));
      }
      
      public static function radianToSpeed(param1:Number) : Point
      {
         return new Point(Math.cos(param1),Math.sin(param1));
      }
      
      public static function getCirclePoint(param1:Point, param2:Number, param3:Number) : Point
      {
         var _loc4_:Number = param2 * D_T_R;
         return param1.add(new Point(Math.cos(_loc4_) * param3,Math.sin(_loc4_) * param3));
      }
      
      public static function pointRadians(param1:Point, param2:Point) : Number
      {
         return Math.atan2(param1.y - param2.y,param1.x - param2.x);
      }
      
      public static function distance(param1:Number, param2:Number, param3:Number, param4:Number) : Number
      {
         var _loc5_:Number = param3 - param1;
         var _loc6_:Number = param4 - param2;
         return Math.sqrt(_loc5_ * _loc5_ + _loc6_ * _loc6_);
      }
   }
}

