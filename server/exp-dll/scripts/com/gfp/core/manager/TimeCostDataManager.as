package com.gfp.core.manager
{
   import com.gfp.core.utils.Logger;
   import flash.utils.getTimer;
   import org.taomee.ds.HashMap;
   
   public class TimeCostDataManager
   {
      
      private static var _hashMap:HashMap = new HashMap();
      
      public function TimeCostDataManager()
      {
         super();
      }
      
      public static function startTime(param1:String) : void
      {
         _hashMap.add(param1,getTimer());
      }
      
      public static function endTime(param1:String) : void
      {
         var _loc2_:int = _hashMap.remove(param1);
         if(_loc2_ != 0)
         {
            Logger.info(null,param1 + " cost time:" + String(getTimer() - _loc2_));
         }
      }
   }
}

