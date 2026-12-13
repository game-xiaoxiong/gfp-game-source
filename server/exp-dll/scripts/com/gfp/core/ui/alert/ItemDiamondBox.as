package com.gfp.core.ui.alert
{
   import com.gfp.core.cache.SwfInfo;
   import com.gfp.core.manager.alert.AlertInfo;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.setTimeout;
   
   public class ItemDiamondBox extends BaseAlert
   {
      
      private var _box:MovieClip;
      
      private var _num:int;
      
      private var _numTxt:TextField;
      
      public function ItemDiamondBox(param1:AlertInfo)
      {
         super(param1,"UI_Diamond_Box_Fly","item",false);
         this._box = _sprite["box"];
         this._numTxt = _sprite["num_txt"];
         if(param1.data)
         {
            this._num = int(param1.data["num"]);
         }
         this._num = isNaN(this._num) ? 0 : this._num;
         if(this._num > 0)
         {
            this._numTxt.text = "x" + String(this._num);
         }
         else
         {
            this._numTxt.text = "";
         }
         var _loc2_:TextFormat = new TextFormat();
         _loc2_.color = 16711680;
         _txt.defaultTextFormat = _loc2_;
         _txt.setTextFormat(_loc2_);
         this._numTxt.defaultTextFormat = _loc2_;
         this._numTxt.setTextFormat(_loc2_);
      }
      
      override public function show() : void
      {
         super.show();
         this._numTxt.visible = false;
         _txt.visible = false;
         this._box.addEventListener(Event.ENTER_FRAME,this.onEnterFrame);
      }
      
      private function onEnterFrame(param1:Event) : void
      {
         var timer:int = 0;
         var e:Event = param1;
         var currentFrame:int = this._box.currentFrame;
         if(currentFrame >= 53)
         {
            if(_icon != null)
            {
               _icon.visible = true;
            }
         }
         else if(_icon != null)
         {
            _icon.visible = false;
         }
         if(currentFrame == 100)
         {
            this._box.removeEventListener(Event.ENTER_FRAME,this.onEnterFrame);
            this._box.stop();
            timer = int(setTimeout(function():void
            {
               hide();
            },150));
         }
      }
      
      override public function hide() : void
      {
         super.hide();
         dispatchEvent(new Event(Event.CLOSE));
      }
      
      override protected function onLoadIcon(param1:SwfInfo) : void
      {
         super.onLoadIcon(param1);
         _icon.x -= 60;
         _icon.y -= 25;
      }
   }
}

