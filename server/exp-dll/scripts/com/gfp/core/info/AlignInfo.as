package com.gfp.core.info
{
   public class AlignInfo
   {
      
      public var x:Number = NaN;
      
      public var y:Number = NaN;
      
      public var left:Number = NaN;
      
      public var right:Number = NaN;
      
      public var top:Number = NaN;
      
      public var bottom:Number = NaN;
      
      public var center:Boolean = false;
      
      public var middle:Boolean = false;
      
      public function AlignInfo(param1:Number = NaN, param2:Number = NaN, param3:Number = NaN, param4:Number = NaN, param5:Number = NaN, param6:Number = NaN, param7:Boolean = false, param8:Boolean = false)
      {
         super();
         this.x = param1;
         this.y = param2;
         this.left = param3;
         this.right = param4;
         this.top = param5;
         this.bottom = param6;
         this.center = param7;
         this.middle = param8;
      }
      
      public static function getXPosition(param1:Number, param2:Number, param3:AlignInfo) : Number
      {
         if(param3.center)
         {
            return param1 - param2 >> 1;
         }
         if(isNaN(param3.x) == false)
         {
            return param3.x;
         }
         if(isNaN(param3.left) == false)
         {
            return param3.left;
         }
         if(isNaN(param3.right) == false)
         {
            return param1 - param3.right;
         }
         return NaN;
      }
      
      public static function getYPosition(param1:Number, param2:Number, param3:AlignInfo) : Number
      {
         if(param3.middle)
         {
            return param1 - param2 >> 1;
         }
         if(isNaN(param3.y) == false)
         {
            return param3.y;
         }
         if(isNaN(param3.top) == false)
         {
            return param3.top;
         }
         if(isNaN(param3.bottom) == false)
         {
            return param1 - param3.bottom;
         }
         return NaN;
      }
   }
}

