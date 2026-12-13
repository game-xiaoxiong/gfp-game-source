package com.gfp.core.events
{
   import flash.display.InteractiveObject;
   import flash.events.Event;
   
   public class ItemEvent extends Event
   {
      
      public static const ITEM_CLICK:String = "itemClick";
      
      public static const ITEM_OVER:String = "itemOver";
      
      public static const ITEM_OUT:String = "itemOut";
      
      public var index:int;
      
      public var data:Object;
      
      public var label:String;
      
      public var relatedObject:InteractiveObject;
      
      public function ItemEvent(param1:String, param2:String = null, param3:int = -1, param4:InteractiveObject = null, param5:Object = null)
      {
         super(param1);
         this.label = param2;
         this.index = param3;
         this.relatedObject = param4;
         this.data = param5;
      }
      
      override public function clone() : Event
      {
         return new ItemEvent(type,this.label,this.index,this.relatedObject,this.data);
      }
   }
}

