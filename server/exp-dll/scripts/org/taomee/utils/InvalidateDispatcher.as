package org.taomee.utils
{
   import flash.display.Shape;
   import flash.events.Event;
   import flash.events.IEventDispatcher;
   
   public class InvalidateDispatcher
   {
      
      private static var _mc:Shape = new Shape();
      
      private var _list:Array;
      
      private var _ed:IEventDispatcher;
      
      public function InvalidateDispatcher(param1:IEventDispatcher)
      {
         super();
         this._list = [];
         this._ed = param1;
      }
      
      private function onEnterFrame(param1:Event) : void
      {
         var _loc2_:Event = null;
         _mc.removeEventListener(Event.ENTER_FRAME,this.onEnterFrame);
         if(this._ed)
         {
            for each(_loc2_ in this._list)
            {
               this._ed.dispatchEvent(_loc2_);
            }
         }
         this._list.length = 0;
      }
      
      public function addEvent(param1:Event) : void
      {
         this._list.push(param1);
         _mc.addEventListener(Event.ENTER_FRAME,this.onEnterFrame);
      }
      
      public function destroy() : void
      {
         _mc.removeEventListener(Event.ENTER_FRAME,this.onEnterFrame);
         this._ed = null;
         this._list = null;
      }
   }
}

