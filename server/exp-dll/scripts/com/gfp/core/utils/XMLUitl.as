package com.gfp.core.utils
{
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import org.taomee.utils.Utils;
   
   public class XMLUitl
   {
      
      private static const FUNC_PATH:String = "org.taomee.motion.easing.";
      
      public function XMLUitl()
      {
         super();
      }
      
      public static function toPoint(param1:String) : Point
      {
         if(param1 == "" || param1 == null)
         {
            return new Point();
         }
         var _loc2_:Array = param1.split(",");
         return new Point(_loc2_[0],_loc2_[1]);
      }
      
      public static function toRectangle(param1:String) : Rectangle
      {
         if(param1 == "" || param1 == null)
         {
            return new Rectangle();
         }
         var _loc2_:Array = param1.split(",");
         return new Rectangle(_loc2_[0],_loc2_[1],_loc2_[2],_loc2_[3]);
      }
      
      public static function toFunc(param1:String) : Function
      {
         var _loc3_:* = undefined;
         if(param1 == "" || param1 == null)
         {
            return null;
         }
         var _loc2_:Array = param1.split(".");
         if(_loc2_.length == 2)
         {
            _loc3_ = Utils.getClass(FUNC_PATH + _loc2_[0]);
            if(_loc3_)
            {
               if(_loc2_[1] in _loc3_)
               {
                  return _loc3_[_loc2_[1]];
               }
            }
         }
         return null;
      }
   }
}

