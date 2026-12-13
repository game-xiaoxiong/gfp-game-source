package com.gfp.module.app.bag
{
   import com.gfp.app.bag.BagBatchUseManager;
   import com.gfp.core.info.item.SingleItemInfo;
   import com.gfp.core.manager.ItemManager;
   import com.gfp.core.uic.UINumericStepper;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import org.taomee.manager.TaomeeManager;
   
   public class BatchUseSelNumPanel extends Sprite
   {
      
      private var _mainUI:UI_BatchUseSelNumPanel;
      
      private var _numberSel:UINumericStepper;
      
      private var _itemInfo:SingleItemInfo;
      
      public function BatchUseSelNumPanel()
      {
         super();
         this._mainUI = new UI_BatchUseSelNumPanel();
         addChild(this._mainUI);
         this._numberSel = new UINumericStepper(this._mainUI.num_txt,this._mainUI.up_btn,this._mainUI.next_btn,1,1);
         this._mainUI.ok_btn.addEventListener(MouseEvent.CLICK,this.clickOkHandler);
         this._mainUI.cancel_btn.addEventListener(MouseEvent.CLICK,this.clickCancelHandler);
         this.visible = false;
      }
      
      public function set itemInfo(info:SingleItemInfo) : void
      {
         this._itemInfo = info;
         this._numberSel.maxNum = Math.min(ItemManager.getItemCount(this._itemInfo.itemID),99);
         this._numberSel.curVal = ItemManager.getItemCount(this._itemInfo.itemID);
         this.visible = true;
         this.stage.addEventListener(MouseEvent.CLICK,this.clickStageHandler,true);
      }
      
      private function clickOkHandler(evt:MouseEvent) : void
      {
         this.visible = false;
         BagBatchUseManager.batchUse(this._itemInfo.itemID,this._numberSel.curVal);
      }
      
      private function clickCancelHandler(evt:MouseEvent) : void
      {
         this.visible = false;
      }
      
      private function clickStageHandler(evt:MouseEvent) : void
      {
         if(!this.hitTestPoint(TaomeeManager.stage.mouseX,TaomeeManager.stage.mouseY))
         {
            this.stage.removeEventListener(MouseEvent.CLICK,this.clickStageHandler,true);
            this.visible = false;
         }
      }
   }
}

