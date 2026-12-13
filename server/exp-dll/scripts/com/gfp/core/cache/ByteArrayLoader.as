package com.gfp.core.cache
{
   import org.taomee.cache.QueueLoader;
   
   public class ByteArrayLoader
   {
      
      private static var _isUseMulitLoader:Boolean = true;
      
      public function ByteArrayLoader()
      {
         super();
      }
      
      public static function load(param1:String, param2:Function, param3:Function = null, param4:int = 2) : void
      {
         if(_isUseMulitLoader)
         {
            MultiChannelLoader.instance.load(param1,param2,param3,param4);
         }
         else
         {
            QueueLoader.instance.load(param1,param2,param3,param4);
         }
      }
      
      public static function cancel(param1:String, param2:Function) : void
      {
         if(_isUseMulitLoader)
         {
            MultiChannelLoader.instance.cancelURL(param1,param2);
         }
         else
         {
            QueueLoader.instance.cancel(param1,param2);
         }
      }
      
      public static function stop() : void
      {
         if(_isUseMulitLoader)
         {
            MultiChannelLoader.instance.stop();
         }
         else
         {
            QueueLoader.instance.stop();
         }
      }
      
      public static function play() : void
      {
         if(_isUseMulitLoader)
         {
            MultiChannelLoader.instance.play();
         }
         else
         {
            QueueLoader.instance.play();
         }
      }
   }
}

