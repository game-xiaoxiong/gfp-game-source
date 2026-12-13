package com.gfp.core.cache
{
   public class EffectCache
   {
      
      private static var _instance:SwfCache = new SwfCache();
      
      public function EffectCache()
      {
         super();
      }
      
      public static function getSwfInfo(param1:String, param2:Function, param3:Function = null, param4:String = "item") : void
      {
         _instance.getSwfInfo(param1,param2,param3,param4);
      }
      
      public static function cancel(param1:String, param2:Function) : void
      {
         _instance.cancel(param1,param2);
      }
      
      public static function clearCache() : void
      {
         _instance.clearCache();
      }
      
      public static function getEffectCache() : Array
      {
         return _instance.getEffectCache();
      }
   }
}

