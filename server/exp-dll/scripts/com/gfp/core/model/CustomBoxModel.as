package com.gfp.core.model
{
   import com.gfp.core.controller.FocusKeyController;
   import com.gfp.core.controller.KeyController;
   import com.gfp.core.events.MoveEvent;
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.utils.HiddenState;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   
   public class CustomBoxModel extends HiddenModel
   {
      
      private var _keyCode:uint;
      
      private var _callBack:Function;
      
      public function CustomBoxModel(param1:UserInfo, param2:Function = null)
      {
         super(param1,0);
         this._callBack = param2;
      }
      
      override protected function onAddedStage(param1:Event) : void
      {
         removeEventListener(Event.ADDED_TO_STAGE,this.onAddedStage);
         if(KeyController.currentControlType == 1)
         {
            this._keyCode = 90;
         }
         else
         {
            this._keyCode = 76;
         }
         setHeadUI();
      }
      
      override protected function addEvent() : void
      {
         super.addEvent();
         MainManager.actorModel.addEventListener(MoveEvent.MOVE_ENTER,this.onActorMoveForStandMap);
      }
      
      override protected function removeEvent() : void
      {
         super.removeEvent();
         MainManager.actorModel.removeEventListener(MoveEvent.MOVE_ENTER,this.onActorMoveForStandMap);
         FocusKeyController.removeKeyListener(this._keyCode,this.onKeyListner);
      }
      
      private function onActorMoveForStandMap(param1:MoveEvent) : void
      {
         if(state == HiddenState.STATE_HIDDEN)
         {
            if(Point.distance(param1.pos,pos) <= 50)
            {
               showOverHeadSprite();
               FocusKeyController.addKeyListener(this._keyCode,this.onKeyListner);
            }
            else
            {
               FocusKeyController.removeKeyListener(this._keyCode,this.onKeyListner);
               hideOverHeadSprite();
            }
         }
      }
      
      private function onKeyListner(param1:Event) : void
      {
         this.openBox();
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         this.openBox();
      }
      
      private function openBox() : void
      {
         state = HiddenState.STATE_OPEN;
         hideOverHeadSprite();
         if(this._callBack != null)
         {
            this._callBack();
         }
      }
   }
}

