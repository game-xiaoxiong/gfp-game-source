package com.gfp.core.ui.controller
{
   import com.gfp.core.ui.events.UIEvent;
   import flash.events.EventDispatcher;
   import flash.events.IEventDispatcher;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   
   public class SwapLayerButtonGrop extends EventDispatcher
   {
      
      private var _btnDic:Dictionary = new Dictionary(true);
      
      private var _btnCount:int = 0;
      
      private var _oldSelectBtn:BaseButton;
      
      public function SwapLayerButtonGrop(param1:Array = null, param2:IEventDispatcher = null)
      {
         super(param2);
         this.addItems(param1);
      }
      
      public function addItems(param1:Array) : void
      {
         var _loc2_:BaseButton = null;
         for each(_loc2_ in param1)
         {
            this.addItem(_loc2_);
         }
      }
      
      public function addItem(param1:BaseButton) : void
      {
         this._btnDic[this._btnCount++] = param1;
         param1.addEventListener(MouseEvent.CLICK,this.whenBtnSelected);
         if(this._btnCount == 1)
         {
            this._oldSelectBtn = param1;
            param1.selected = true;
         }
      }
      
      public function removeItemByIndex(param1:int) : void
      {
         var _loc2_:BaseButton = this._btnDic[param1] as BaseButton;
         _loc2_.removeEventListener(MouseEvent.CLICK,this.whenBtnSelected);
         delete this._btnDic[param1];
      }
      
      private function whenBtnSelected(param1:MouseEvent) : void
      {
         var _loc2_:BaseButton = param1.target as BaseButton;
         if(this._oldSelectBtn)
         {
            this._oldSelectBtn.selected = false;
            this._oldSelectBtn.swapChildWithSameLayerItem(_loc2_.displayListObject);
         }
         this.dispatchEvent(new UIEvent(UIEvent.BUTTON_GROUP_CHANGE_SELECTEC_BTN,{
            "oldBtn":this._oldSelectBtn.displayListObject,
            "nowBtn":_loc2_.displayListObject
         }));
         this._oldSelectBtn = _loc2_;
      }
      
      public function setSelectedByIndex(param1:int) : void
      {
         var _loc2_:BaseButton = this._btnDic[param1] as BaseButton;
         if(this._oldSelectBtn)
         {
            this._oldSelectBtn.selected = false;
            this._oldSelectBtn.swapChildWithSameLayerItem(_loc2_.displayListObject);
         }
         this.dispatchEvent(new UIEvent(UIEvent.BUTTON_GROUP_CHANGE_SELECTEC_BTN,{
            "oldBtn":this._oldSelectBtn.displayListObject,
            "nowBtn":_loc2_.displayListObject
         }));
         this._oldSelectBtn = _loc2_;
      }
      
      public function clearButtonGroup() : void
      {
         this._oldSelectBtn = null;
         var _loc1_:int = 0;
         while(_loc1_ < this._btnCount)
         {
            this.removeItemByIndex(_loc1_);
            _loc1_++;
         }
      }
   }
}

