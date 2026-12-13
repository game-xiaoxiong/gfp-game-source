package org.taomee.utils
{
   public class ArrayUtil
   {
      
      public function ArrayUtil()
      {
         super();
      }
      
      public static function containsValue(param1:Array, param2:Object) : Boolean
      {
         return param1.indexOf(param2) != -1;
      }
      
      public static function removeValue(param1:Array, param2:Object) : void
      {
         var _loc3_:int = param1.indexOf(param2);
         if(_loc3_ != -1)
         {
            param1.splice(_loc3_,1);
         }
      }
      
      public static function unique(param1:Array) : Array
      {
         var _loc3_:* = undefined;
         var _loc2_:Array = [];
         for each(_loc3_ in param1)
         {
            if(_loc2_.indexOf(_loc3_) == -1)
            {
               _loc2_.push(_loc3_);
            }
         }
         return _loc2_;
      }
      
      public static function equals(param1:Array, param2:Array) : Boolean
      {
         var _loc3_:Object = null;
         if(param1.length == param2.length)
         {
            for each(_loc3_ in param1)
            {
               if(param2.indexOf(_loc3_) == -1)
               {
                  return false;
               }
            }
            for each(_loc3_ in param2)
            {
               if(param1.indexOf(_loc3_) == -1)
               {
                  return false;
               }
            }
            return true;
         }
         return false;
      }
      
      public static function embody(param1:Array, param2:Array) : Boolean
      {
         var _loc3_:Object = null;
         for each(_loc3_ in param2)
         {
            if(param1.indexOf(_loc3_) == -1)
            {
               return false;
            }
         }
         return true;
      }
   }
}

