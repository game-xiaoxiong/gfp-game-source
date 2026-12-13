package com.gfp.core.ui.alert
{
   import com.gfp.core.cache.SwfInfo;
   import com.gfp.core.manager.UIManager;
   import com.gfp.core.manager.alert.AlertInfo;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   
   public class ItemCountAlert extends ItemAlert
   {
      
      private var _spCountSelecter:Sprite;
      
      private var _btnPrev:SimpleButton;
      
      private var _btnNext:SimpleButton;
      
      private var _tfCount:TextField;
      
      public function ItemCountAlert(param1:AlertInfo)
      {
         super(param1);
         this._spCountSelecter = UIManager.getSprite("CountSelect_SP");
         this._btnNext = this._spCountSelecter["next_btn"];
         this._btnPrev = this._spCountSelecter["prev_btn"];
         this._tfCount = this._spCountSelecter["count_tf"];
         this.count = 1;
         _sprite.addChild(this._spCountSelecter);
         this._spCountSelecter.x = (_sprite.width - this._spCountSelecter.width) / 2 - 5;
         this._spCountSelecter.y = 125;
      }
      
      override protected function onApply(param1:MouseEvent) : void
      {
         this.hide();
         if(_info.applyFun != null)
         {
            _info.applyFun(uint(this._tfCount.text));
         }
         dispatchEvent(new Event(Event.CLOSE));
      }
      
      override protected function onLoadIcon(param1:SwfInfo) : void
      {
         _icon = param1.content as Sprite;
         _icon.mouseChildren = false;
         _icon.mouseEnabled = false;
         _sprite.addChild(_icon);
         _icon.x = (_sprite.width - _icon.width) / 2;
         _icon.y = 80;
      }
      
      override public function show() : void
      {
         super.show();
         this._btnNext.addEventListener(MouseEvent.CLICK,this.onItemAdd);
         this._btnPrev.addEventListener(MouseEvent.CLICK,this.onItemDec);
         this._tfCount.addEventListener(Event.CHANGE,this.onTFChange);
         this._tfCount.addEventListener(MouseEvent.MOUSE_UP,this.onTFGetFocus);
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      private function get count() : uint
      {
         return uint(this._tfCount.text);
      }
      
      private function set count(param1:uint) : void
      {
         this._tfCount.text = param1.toString();
      }
      
      private function onItemAdd(param1:MouseEvent) : void
      {
         if(this.count < 99)
         {
            ++this.count;
         }
      }
      
      private function onItemDec(param1:MouseEvent) : void
      {
         if(this.count > 1)
         {
            --this.count;
         }
      }
      
      private function onTFChange(param1:Event) : void
      {
         if(this.count > 99)
         {
            this.count = 99;
         }
         if(this.count < 1)
         {
            this.count = 1;
         }
      }
      
      private function onTFGetFocus(param1:MouseEvent) : void
      {
         this._tfCount.setSelection(0,this._tfCount.length);
      }
   }
}

