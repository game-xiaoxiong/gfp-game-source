package com.gfp.core.utils
{
   import flash.geom.Point;
   import org.taomee.utils.GeomUtil;
   
   public class Direction
   {
      
      public static const RIGHT:String = "right";
      
      public static const LEFT:String = "left";
      
      public static const UP:String = "up";
      
      public static const DOWN:String = "down";
      
      public static const LEFT_UP:String = "leftup";
      
      public static const LEFT_DOWN:String = "leftdown";
      
      public static const RIGHT_UP:String = "rightup";
      
      public static const RIGHT_DOWN:String = "rightdown";
      
      public static const strList:Array = [RIGHT,LEFT,UP,DOWN,LEFT_UP,LEFT_DOWN,RIGHT_UP,RIGHT_DOWN];
      
      public static const angleList:Array = [0,180,270,90,225,135,315,45];
      
      public static var isReverse:Boolean = false;
      
      public function Direction()
      {
         super();
      }
      
      public static function indexToStr(param1:int) : String
      {
         return strList[param1];
      }
      
      public static function indexToStr2(param1:int) : String
      {
         switch(param1)
         {
            case 0:
            case 2:
            case 6:
            case 7:
               if(!isReverse)
               {
                  return RIGHT;
               }
               return LEFT;
               break;
            case 1:
            case 3:
            case 4:
            case 5:
               if(isReverse)
               {
                  return RIGHT;
               }
               return LEFT;
               break;
            default:
               return "";
         }
      }
      
      public static function strToIndex(param1:String) : int
      {
         return strList.indexOf(param1);
      }
      
      public static function strToIndex2(param1:String) : int
      {
         switch(param1)
         {
            case RIGHT:
            case RIGHT_UP:
            case RIGHT_DOWN:
            case UP:
               return 0;
            case LEFT:
            case LEFT_UP:
            case LEFT_DOWN:
            case DOWN:
               return 1;
            default:
               return 0;
         }
      }
      
      public static function strToAngle2(param1:String) : Number
      {
         return indexToAngle(strToIndex2(param1));
      }
      
      public static function getIndex(param1:Point, param2:Point) : int
      {
         return angleToIndex(GeomUtil.pointAngle(param1,param2));
      }
      
      public static function getStr(param1:Point, param2:Point) : String
      {
         return indexToStr(getIndex(param1,param2));
      }
      
      public static function getStr2(param1:Point, param2:Point) : String
      {
         return indexToStr2(getIndex(param1,param2));
      }
      
      public static function indexToAngle(param1:int) : Number
      {
         if(isReverse)
         {
            switch(param1)
            {
               case 0:
                  param1 = 1;
                  break;
               case 1:
                  param1 = 0;
                  break;
               case 2:
                  param1 = 3;
                  break;
               case 3:
                  param1 = 2;
            }
         }
         return angleList[param1];
      }
      
      public static function angleToIndex(param1:Number) : int
      {
         if(param1 < 22.5 && param1 > 337.5)
         {
            return 0;
         }
         if(param1 >= 157.5 && param1 < 202.5)
         {
            return 1;
         }
         if(param1 >= 247.5 && param1 < 292.5)
         {
            return 2;
         }
         if(param1 >= 67.5 && param1 < 112.5)
         {
            return 3;
         }
         if(param1 >= 202.5 && param1 < 247.5)
         {
            return 4;
         }
         if(param1 >= 112.5 && param1 < 157.5)
         {
            return 5;
         }
         if(param1 >= 292.5 && param1 < 337.5)
         {
            return 6;
         }
         if(param1 >= 22.5 && param1 < 67.5)
         {
            return 7;
         }
         return 0;
      }
      
      public static function angleToStr(param1:Number) : String
      {
         return indexToStr(angleToIndex(param1));
      }
      
      public static function angleToStr2(param1:Number) : String
      {
         return indexToStr2(angleToIndex(param1));
      }
   }
}

