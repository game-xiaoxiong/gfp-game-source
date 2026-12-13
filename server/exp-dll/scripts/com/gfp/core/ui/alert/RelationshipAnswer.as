package com.gfp.core.ui.alert
{
   import com.gfp.core.manager.alert.AlertInfo;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   
   public class RelationshipAnswer extends SystemMessageAlert
   {
      
      private var _cancelBtn:SimpleButton;
      
      public function RelationshipAnswer(param1:AlertInfo)
      {
         super(param1,"UI_Relationship_Alert");
         this._cancelBtn = _sprite["cancelBtn"];
         this.initialize();
      }
      
      private function initialize() : void
      {
         this.addBtnEventListener();
      }
      
      private function addBtnEventListener() : void
      {
         this._cancelBtn.addEventListener(MouseEvent.CLICK,onCancel);
      }
      
      private function removeBtnEventListener() : void
      {
         this._cancelBtn.addEventListener(MouseEvent.CLICK,onCancel);
      }
      
      override public function hide() : void
      {
         super.hide();
         this.removeBtnEventListener();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this._cancelBtn = null;
      }
   }
}

