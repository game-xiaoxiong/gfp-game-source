package com.gfp.core.utils
{
   import com.gfp.core.events.DataEvent;
   import com.gfp.core.manager.ActivityExchangeTimesManager;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   
   public class ActivityCountsHandle
   {
      
      private var _txtf:TextField;
      
      private var _usedId:uint;
      
      private var _buyId:uint;
      
      private var _callback:Function;
      
      private var _freeCounts:int;
      
      private var _addBtn:SimpleButton;
      
      private var _addFunc:Function;
      
      private var _counts:uint;
      
      public function ActivityCountsHandle(param1:TextField, param2:int, param3:uint, param4:uint = 0, param5:SimpleButton = null, param6:Function = null)
      {
         super();
         this._txtf = param1;
         this._usedId = param3;
         this._buyId = param4;
         this._freeCounts = param2;
         this._addBtn = param5;
         this._addFunc = param6;
         this.setAddBtn();
      }
      
      private function get counts() : uint
      {
         return this._counts;
      }
      
      private function set counts(param1:uint) : void
      {
         this._txtf.text = param1.toString();
         this._counts = param1;
      }
      
      private function setAddBtn() : void
      {
         if(this._addBtn != null && this._addFunc != null)
         {
            this._addBtn.addEventListener(MouseEvent.CLICK,this._addFunc);
         }
      }
      
      public function getCounts(param1:Boolean = true, param2:Function = null) : uint
      {
         if(!param1)
         {
            this._callback = param2;
            ActivityExchangeTimesManager.addEventListener(this._usedId,this.onUsedBack);
            ActivityExchangeTimesManager.getActiviteTimeInfo(this._usedId);
         }
         else
         {
            this.counts = this._freeCounts - ActivityExchangeTimesManager.getTimes(this._usedId);
            if(this._buyId != 0)
            {
               this.counts += ActivityExchangeTimesManager.getTimes(this._buyId);
            }
         }
         return this.counts;
      }
      
      private function onUsedBack(param1:DataEvent) : void
      {
         ActivityExchangeTimesManager.removeEventListener(this._usedId,this.onUsedBack);
         this.counts = this._freeCounts - ActivityExchangeTimesManager.getTimes(this._usedId);
         if(this._buyId != 0)
         {
            ActivityExchangeTimesManager.addEventListener(this._buyId,this.onBuyBack);
            ActivityExchangeTimesManager.getActiviteTimeInfo(this._buyId);
         }
         else if(this._callback != null)
         {
            this._callback(this.counts);
         }
      }
      
      private function onBuyBack(param1:DataEvent) : void
      {
         ActivityExchangeTimesManager.removeEventListener(this._buyId,this.onBuyBack);
         this.counts += ActivityExchangeTimesManager.getTimes(this._buyId);
         if(this._callback != null)
         {
            this._callback(this.counts);
         }
      }
      
      public function destory() : void
      {
         if(this._addBtn != null)
         {
            this._addBtn.removeEventListener(MouseEvent.CLICK,this._addFunc);
            this._addBtn = null;
            this._addFunc = null;
         }
         this._txtf = null;
         this._callback = null;
      }
   }
}

