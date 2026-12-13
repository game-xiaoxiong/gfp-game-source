package org.taomee.cache
{
   public class QueueInfo
   {
      
      public var timeCount:uint;
      
      public var level:int = QueueLoader.STANDARD;
      
      public var url:String;
      
      public var event:Function;
      
      public var error:Function;
      
      public function QueueInfo()
      {
         super();
      }
   }
}

