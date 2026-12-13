package org.taomee.media.mp3
{
   import flash.utils.ByteArray;
   
   internal class Segment
   {
      
      public var start:uint;
      
      public var length:uint;
      
      public var data:ByteArray;
      
      public function Segment(param1:ByteArray, param2:uint, param3:uint)
      {
         super();
         this.data = param1;
         this.start = param2;
         this.length = param3;
      }
   }
}

