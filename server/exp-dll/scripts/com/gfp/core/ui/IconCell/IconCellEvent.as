package com.gfp.core.ui.IconCell
{
   import flash.events.Event;
   
   public class IconCellEvent extends Event
   {
      
      public static const ICONCELL_CLICK:String = "iconCellClick";
      
      public function IconCellEvent(param1:String, param2:Boolean = false, param3:Boolean = false)
      {
         super(param1,param2,param3);
      }
   }
}

