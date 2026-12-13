package com.gfp.core.ui.alert
{
   import com.gfp.core.cache.SwfInfo;
   import com.gfp.core.manager.alert.AlertInfo;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   
   public class ItemAlarmFly extends BaseAlert
   {
      
      private var _stepYpos:Number;
      
      private var _stepAlpha:Number;
      
      private var _num:int;
      
      private var _delayC:int;
      
      private var _delayT:Number;
      
      public function ItemAlarmFly(param1:AlertInfo)
      {
         super(param1,"UI_ItemInBag_Alarm_Fly","item",false);
         if(param1.data)
         {
            this._stepYpos = Number(param1.data["stepYpos"]);
            this._stepAlpha = Number(param1.data["stepAlpha"]);
            this._num = int(param1.data["num"]);
            this._delayC = 0;
            this._delayT = Number(param1.data["delay"]);
         }
         this._stepYpos = isNaN(this._stepYpos) ? -4 : this._stepYpos;
         this._stepAlpha = isNaN(this._stepAlpha) ? -0.04 : this._stepAlpha;
         this._num = isNaN(this._num) ? 0 : this._num;
         this._delayT = isNaN(this._delayT) ? 10 : this._delayT;
         if(this._num > 0)
         {
            _sprite["num_txt"]["text"] = "x" + String(this._num);
         }
         else
         {
            _sprite["num_txt"]["text"] = "";
         }
         _sprite.mouseChildren = false;
         _sprite.mouseEnabled = false;
      }
      
      override public function hide() : void
      {
         this.removeSpecialEvent();
         super.hide();
         dispatchEvent(new Event(Event.CLOSE));
      }
      
      override public function show() : void
      {
         var timer:int = 0;
         super.show();
         timer = int(setTimeout(function():void
         {
            clearTimeout(timer);
            addSpecialEvent();
         },150));
      }
      
      protected function onEnterFrameHandler(param1:Event) : void
      {
         var _loc2_:DisplayObject = param1.currentTarget as DisplayObject;
         if(_loc2_)
         {
            if(_loc2_.stage)
            {
               if(this._delayC < this._delayT)
               {
                  ++this._delayC;
                  return;
               }
               if(_sprite.alpha <= 0 || _sprite.y < 0)
               {
                  _loc2_.removeEventListener(Event.ENTER_FRAME,this.onEnterFrameHandler);
                  this.hide();
               }
               else
               {
                  _sprite.y += this._stepYpos;
                  _sprite.alpha += this._stepAlpha;
               }
            }
            else
            {
               _loc2_.removeEventListener(Event.ENTER_FRAME,this.onEnterFrameHandler);
               this.hide();
            }
         }
      }
      
      override protected function onLoadIcon(param1:SwfInfo) : void
      {
         _icon = param1.content as Sprite;
         _icon.mouseChildren = false;
         _icon.mouseEnabled = false;
         _sprite.addChild(_icon);
         _icon.x = 21.25;
         _icon.y = 27.25;
      }
      
      private function addSpecialEvent() : void
      {
         if(_sprite)
         {
            _sprite.addEventListener(Event.ENTER_FRAME,this.onEnterFrameHandler);
         }
      }
      
      private function removeSpecialEvent() : void
      {
         if(_sprite)
         {
            _sprite.removeEventListener(Event.ENTER_FRAME,this.onEnterFrameHandler);
         }
      }
   }
}

