package org.taomee.media.mp3
{
   import flash.events.Event;
   import flash.media.Sound;
   
   public class MP3Event extends Event
   {
      
      public static const COMPLETE:String = "complete";
      
      public var sound:Sound;
      
      public function MP3Event(param1:String, param2:Sound)
      {
         super(param1);
         this.sound = param2;
      }
   }
}

