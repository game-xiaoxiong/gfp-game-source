package org.taomee.cache
{
   import flash.net.URLStream;
   
   public class QueueStream extends URLStream
   {
      
      public var info:QueueInfo;
      
      public function QueueStream()
      {
         super();
      }
   }
}

