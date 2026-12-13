package com.gfp.core.events
{
   import flash.events.Event;
   
   public class SightModelEvent extends Event
   {
      
      public static const SIGHTMODEL_KEYENTER:String = "SightModelKeyEnter";
      
      public function SightModelEvent(param1:String)
      {
         super(param1);
      }
   }
}

