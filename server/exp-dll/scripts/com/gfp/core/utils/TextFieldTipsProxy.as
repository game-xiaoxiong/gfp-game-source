package com.gfp.core.utils
{
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.ui.ItemInfoTip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   
   public class TextFieldTipsProxy
   {
      
      protected var _textField:TextField;
      
      protected var _prevParseTips:String;
      
      public function TextFieldTipsProxy(param1:TextField)
      {
         super();
         this._textField = param1;
         this._textField.addEventListener(MouseEvent.MOUSE_MOVE,this.movingHandle);
         this._textField.addEventListener(MouseEvent.ROLL_OUT,this.outHandle);
      }
      
      public function set htmlText(param1:String) : void
      {
         this._textField.htmlText = param1;
      }
      
      public function get textFiled() : TextField
      {
         return this._textField;
      }
      
      private function outHandle(param1:MouseEvent) : void
      {
         this.hideTips();
      }
      
      private function movingHandle(param1:MouseEvent) : void
      {
         var _loc3_:TextFormat = null;
         var _loc4_:String = null;
         var _loc2_:int = this._textField.getCharIndexAtPoint(this._textField.mouseX,this._textField.mouseY);
         if(this._textField.mouseY > this._textField.textHeight)
         {
            this.hideTips();
         }
         else
         {
            if(_loc2_ == -1)
            {
               this.hideTips();
            }
            else
            {
               _loc3_ = this._textField.getTextFormat(_loc2_,_loc2_ + 1);
            }
            if(_loc3_)
            {
               _loc4_ = _loc3_.url;
               if(_loc4_ != "")
               {
                  if(_loc4_.indexOf("event:") == 0)
                  {
                     _loc4_ = _loc4_.substr(6);
                  }
                  this.parseTips(_loc4_);
               }
               else
               {
                  this.hideTips();
               }
            }
         }
      }
      
      protected function parseTips(param1:String) : void
      {
         var _loc3_:int = 0;
         var _loc4_:Object = null;
         var _loc5_:SingleEquipInfo = null;
         var _loc6_:String = null;
         if(this._prevParseTips == param1)
         {
            return;
         }
         this._prevParseTips = param1;
         var _loc2_:Array = param1.split("|");
         if(_loc2_[0] == "item")
         {
            _loc3_ = int(int(_loc2_[1]));
            _loc3_ > 0 && ItemInfoTip.shwoSimpleInfo(_loc3_);
         }
         else if(_loc2_[0] == "equip")
         {
            _loc4_ = TextUtil.parseJson(_loc2_[1]);
            _loc5_ = new SingleEquipInfo();
            for(_loc6_ in _loc4_)
            {
               if(_loc5_.hasOwnProperty(_loc6_))
               {
                  _loc5_[_loc6_] = _loc4_[_loc6_];
               }
            }
            ItemInfoTip.showEquip(_loc5_);
         }
      }
      
      final protected function hideTips() : void
      {
         ItemInfoTip.hide();
         this._prevParseTips = null;
      }
      
      public function destroy() : void
      {
         this._textField.removeEventListener(MouseEvent.MOUSE_MOVE,this.movingHandle);
         this._textField.removeEventListener(MouseEvent.ROLL_OUT,this.outHandle);
         this._textField = null;
      }
   }
}

