package com.gfp.core.cache
{
   public class CacheLoaderInfo
   {
      
      public var id:uint;
      
      public var url:String;
      
      public var events:Vector.<Function> = new Vector.<Function>();
      
      public var errors:Vector.<Function> = new Vector.<Function>();
      
      public function CacheLoaderInfo()
      {
         super();
      }
      
      public function removeEvents(param1:Function) : Boolean
      {
         var _loc2_:int = this.events.indexOf(param1);
         if(_loc2_ != -1)
         {
            this.events.splice(_loc2_,1);
         }
         if(this.events.length == 0)
         {
            return true;
         }
         return false;
      }
   }
}

