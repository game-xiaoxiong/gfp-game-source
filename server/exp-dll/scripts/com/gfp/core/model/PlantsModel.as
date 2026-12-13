package com.gfp.core.model
{
   import com.gfp.core.action.BaseAction;
   import com.gfp.core.config.xml.ActionXMLInfo;
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.config.xml.PlantsXMLInfo;
   import com.gfp.core.events.PlantsEvent;
   import com.gfp.core.events.UserEvent;
   import com.gfp.core.info.PlantsInfo;
   import com.gfp.core.manager.AlertManager;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.MiniRoomManager;
   import com.gfp.core.manager.UIManager;
   import com.gfp.core.manager.UserManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.utils.PlantsType;
   import com.gfp.core.utils.SpriteType;
   import com.gfp.core.utils.TimeUtil;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import org.taomee.utils.DisplayUtil;
   
   public class PlantsModel extends UserModel
   {
      
      private var _waterAnimation:MovieClip;
      
      private var _mantureAnimation:MovieClip;
      
      private var _reapAnimation:MovieClip;
      
      private var _plantsInfo:PlantsInfo;
      
      public function PlantsModel(param1:PlantsInfo)
      {
         super(param1);
         this._plantsInfo = param1;
         _spriteType = SpriteType.ROOM_ELEMENTS;
      }
      
      override protected function initial() : void
      {
         super.initial();
         _nickLvShow = false;
         upDateNickText();
         this.initMouseEvent();
      }
      
      override protected function onAddedToStage(param1:Event) : void
      {
         super.onAddedToStage(param1);
         this.initStatus();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         DisplayUtil.removeForParent(this._waterAnimation);
         DisplayUtil.removeForParent(this._mantureAnimation);
         DisplayUtil.removeForParent(this._reapAnimation);
         this._waterAnimation = null;
         this._mantureAnimation = null;
         this._reapAnimation = null;
         this.removeMouseEvent();
      }
      
      private function initStatus() : void
      {
         this.status = this._plantsInfo.plantsStatus;
      }
      
      public function get plantsInfo() : PlantsInfo
      {
         return this._plantsInfo;
      }
      
      private function initMouseEvent() : void
      {
         mouseEnabled = buttonMode = true;
         addEventListener(MouseEvent.MOUSE_OVER,this.onModelOver);
         addEventListener(MouseEvent.MOUSE_OUT,this.onModelOut);
         addEventListener(MouseEvent.MOUSE_UP,this.onModelCick);
      }
      
      private function removeMouseEvent() : void
      {
         removeEventListener(MouseEvent.MOUSE_OVER,this.onModelOver);
         removeEventListener(MouseEvent.MOUSE_OUT,this.onModelOut);
         removeEventListener(MouseEvent.MOUSE_UP,this.onModelCick);
      }
      
      private function onModelOver(param1:Event) : void
      {
         var _loc2_:uint = PlantsXMLInfo.getFruitID(_info.roleType);
         var _loc3_:String = ItemXMLInfo.getName(_loc2_);
         var _loc4_:int = TimeUtil.getLoginTimeInSecond();
         var _loc5_:int = int(this._plantsInfo.stateTime);
         var _loc6_:int = int(this._plantsInfo.waterTime);
         var _loc7_:String = TimeUtil.getBetweenTimeStr(_loc4_,_loc5_);
         var _loc8_:String = TimeUtil.getBetweenTimeStr(_loc4_,_loc6_);
         var _loc9_:String = "";
         _loc9_ = "植物尚未成熟。";
         if(this._plantsInfo.plantsStatus == PlantsType.REAP)
         {
            _loc9_ = "已经成熟,可以采集果实了。";
         }
         showBox(_loc9_,-70);
      }
      
      private function onModelOut(param1:Event) : void
      {
         this.hideBox();
      }
      
      private function onModelCick(param1:Event) : void
      {
         UserManager.dispatchEvent(new UserEvent(UserEvent.PLANT_CLICK,this));
      }
      
      private function check(param1:uint) : void
      {
         if(MainManager.actorInfo.huntAward >= param1)
         {
            this.playReapAnimation();
         }
         else
         {
            AlertManager.showSimpleAlarm("小侠士你的伏魔点不足");
         }
      }
      
      public function playWaterAnimation() : void
      {
         if(this._waterAnimation == null)
         {
            this._waterAnimation = UIManager.getMovieClip("ToolBar_WaterUI");
            this._waterAnimation.addEventListener(Event.ENTER_FRAME,this.onWaterAnimation);
            this._waterAnimation.scaleX = this._waterAnimation.scaleY = 0.7;
            this._waterAnimation.x = this.x;
            this._waterAnimation.y = this.y - this.height - 50;
            this._waterAnimation.gotoAndPlay(2);
            MapManager.currentMap.contentLevel.addChild(this._waterAnimation);
         }
      }
      
      public function playMantureAnimation() : void
      {
         if(this._mantureAnimation == null)
         {
            this._mantureAnimation = UIManager.getMovieClip("ToolBar_ManureUI");
            this._mantureAnimation.addEventListener(Event.ENTER_FRAME,this.onMantureAnimation);
            this._mantureAnimation.scaleX = this._mantureAnimation.scaleY = 0.7;
            this._mantureAnimation.x = this.x;
            this._mantureAnimation.y = this.y - this.height - 50;
            this._mantureAnimation.gotoAndPlay(2);
            MapManager.currentMap.contentLevel.addChild(this._mantureAnimation);
         }
      }
      
      public function playReapAnimation() : void
      {
         if(this._reapAnimation == null)
         {
            MainManager.closeOperate(true);
            this.removeMouseEvent();
            this._reapAnimation = UIManager.getMovieClip("ReapAnimation");
            this._reapAnimation.addEventListener(Event.ENTER_FRAME,this.onReapAnimation);
            this._reapAnimation.x = this.x - 20;
            this._reapAnimation.y = this.y - this.height - 20;
            this._reapAnimation.gotoAndPlay(2);
            MapManager.currentMap.contentLevel.addChild(this._reapAnimation);
         }
      }
      
      private function onWaterAnimation(param1:Event) : void
      {
         if(this._waterAnimation.currentFrame == this._waterAnimation.totalFrames)
         {
            this._waterAnimation.removeEventListener(Event.ENTER_FRAME,this.onWaterAnimation);
            DisplayUtil.removeForParent(this._waterAnimation);
            this._waterAnimation = null;
            this.water();
         }
      }
      
      private function onMantureAnimation(param1:Event) : void
      {
         if(this._mantureAnimation.currentFrame == this._mantureAnimation.totalFrames)
         {
            this._mantureAnimation.removeEventListener(Event.ENTER_FRAME,this.onMantureAnimation);
            DisplayUtil.removeForParent(this._mantureAnimation);
            this._mantureAnimation = null;
            this.manure();
         }
      }
      
      private function onReapAnimation(param1:Event) : void
      {
         if(this._reapAnimation.currentFrame == this._reapAnimation.totalFrames)
         {
            this._reapAnimation.removeEventListener(Event.ENTER_FRAME,this.onReapAnimation);
            DisplayUtil.removeForParent(this._reapAnimation);
            this._reapAnimation = null;
            this.initMouseEvent();
            this.reap();
            MainManager.openOperate();
         }
      }
      
      private function water() : void
      {
         MiniRoomManager.dispatchEvent(new PlantsEvent(PlantsEvent.WATER,this._plantsInfo));
      }
      
      private function manure() : void
      {
         MiniRoomManager.dispatchEvent(new PlantsEvent(PlantsEvent.MANURE,this._plantsInfo));
      }
      
      private function reap() : void
      {
         MiniRoomManager.dispatchEvent(new PlantsEvent(PlantsEvent.REAP,this._plantsInfo));
      }
      
      public function set status(param1:uint) : void
      {
         this._plantsInfo.plantsStatus = param1;
         switch(this._plantsInfo.plantsStatus)
         {
            case PlantsType.NONE:
               MiniRoomManager.remove(this.plantsInfo.fieldID);
               UserManager.remove(this.plantsInfo.fieldID);
               this.destroy();
               break;
            case PlantsType.BEAN:
               execAction(new BaseAction(ActionXMLInfo.getInfo(10001)));
               break;
            case PlantsType.GROW:
               execAction(new BaseAction(ActionXMLInfo.getInfo(10021)));
               break;
            case PlantsType.REAP:
               execAction(new BaseAction(ActionXMLInfo.getInfo(10022)));
         }
      }
      
      public function hideBox() : void
      {
         if(_dialogBox)
         {
            _dialogBox.destroy();
            _dialogBox = null;
         }
      }
   }
}

