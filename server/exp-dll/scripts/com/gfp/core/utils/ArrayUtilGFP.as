package com.gfp.core.utils
{
   public class ArrayUtilGFP
   {
      
      public function ArrayUtilGFP()
      {
         super();
      }
      
      public static function sortOnDESC(param1:Object, param2:Array) : Array
      {
         return param2.sortOn(param1,Array.DESCENDING | Array.NUMERIC);
      }
      
      public static function sortOnESC(param1:Object, param2:Array) : Array
      {
         return sortOnDESC(param1,param2).reverse();
      }
      
      public static function compare(param1:Array, param2:Array, ... rest) : Boolean
      {
         var _loc5_:* = undefined;
         var _loc6_:int = 0;
         if(param1 == null || param2 == null || param1.length != param2.length)
         {
            return false;
         }
         var _loc4_:uint = param2.length;
         for each(_loc5_ in param1)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc4_)
            {
               if(compareElement(_loc5_,param2[_loc6_]))
               {
                  break;
               }
               _loc6_++;
            }
            if(_loc6_ >= _loc4_)
            {
               return false;
            }
         }
         return true;
      }
      
      private static function compareElement(param1:*, param2:*, ... rest) : Boolean
      {
         var _loc4_:String = null;
         if(rest.length == 0)
         {
            return param1 == param2;
         }
         for each(_loc4_ in rest)
         {
            if(param1[_loc4_] != param2[_loc4_])
            {
               return false;
            }
         }
         return true;
      }
      
      public static function copy(param1:Array) : Array
      {
         return param1.concat();
      }
      
      public static function flatten(param1:Array, param2:Array, param3:Function = null) : void
      {
         var _loc4_:* = undefined;
         for each(_loc4_ in param1)
         {
            if(_loc4_ is Array)
            {
               flatten(_loc4_,param2,param3);
            }
            else if(param3 == null || Boolean(param3(_loc4_)))
            {
               param2.push(_loc4_);
            }
         }
      }
   }
}

