package com.gfp.core.utils
{
   public function SortArrayByFuncArray(param1:Array, param2:Array) : Array
   {
      sortFuncArray = param2;
      return param1.sort(doSort);
   }
}

var sortFuncArray:Array;

function doSort(param1:*, param2:*):Number
{
   var _loc3_:Function = sortFuncArray[0];
   var _loc4_:Number = _loc3_(param1,param2);
   if(_loc4_ == 0 && sortFuncArray.length > 1)
   {
      return resort(param1,param2,1);
   }
   return _loc4_;
}
function resort(param1:*, param2:*, param3:uint):Number
{
   var _loc4_:Function = sortFuncArray[param3];
   var _loc5_:Number = _loc4_(param1,param2);
   if(_loc5_ == 0 && sortFuncArray.length > param3)
   {
      return resort(param1,param2,++param3);
   }
   return _loc5_;
}
