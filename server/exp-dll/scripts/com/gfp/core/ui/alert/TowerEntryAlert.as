package com.gfp.core.ui.alert
{
   import com.gfp.core.cache.SwfCache;
   import com.gfp.core.cache.SwfInfo;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.language.CoreLanguageDefine;
   import com.gfp.core.manager.FocusManager;
   import com.gfp.core.manager.LayerManager;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.UIManager;
   import com.gfp.core.manager.alert.AlertInfo;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import org.taomee.utils.AlignType;
   import org.taomee.utils.DisplayUtil;
   
   public class TowerEntryAlert extends BaseAlert
   {
      
      private var _cancelBtn:SimpleButton;
      
      private var _tfLv:TextField;
      
      private var _tfDesc:TextField;
      
      private var _mcStar:MovieClip;
      
      private var _spLogo:Sprite;
      
      private var _url:String;
      
      private var _selectFlag:Sprite;
      
      private var _arrBtnName:Array = ["btn_1","btn_2","btn_3","btn_4"];
      
      private var _selected:SimpleButton;
      
      private var _difficultMC:MovieClip;
      
      private var _passedLevel:uint;
      
      public function TowerEntryAlert(param1:AlertInfo)
      {
         super(param1,"UI_Tower_Alert");
         _applyBtn.visible = false;
         this._cancelBtn = _sprite["cancelBtn"];
         this._tfLv = _sprite["tfLv"];
         this._tfLv.text = "??-??";
         this._tfDesc = _sprite["tfDesc"];
         this._tfDesc.text = "                     " + CoreLanguageDefine.TOWER_ENTRY_MSG;
         this._mcStar = _sprite["mcStar"];
         this._mcStar.gotoAndStop(1);
         this.setupLogo();
         this.setupDifficulty();
      }
      
      private function setupDifficulty() : void
      {
         var _loc3_:SimpleButton = null;
         var _loc4_:Sprite = null;
         this._passedLevel = MainManager.towerInfo;
         this._difficultMC = _sprite["difficultMC"];
         this._selectFlag = _sprite["selectFlag"];
         this._selectFlag.mouseEnabled = false;
         this._selectFlag.mouseChildren = false;
         var _loc1_:int = int(this._arrBtnName.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = _sprite[String(this._arrBtnName[_loc2_])];
            if(_loc3_)
            {
               if(_loc2_ > this._passedLevel)
               {
                  _loc4_ = UIManager.getSprite("UI_StageAlert_Disable_Mask");
                  _loc4_.width = _loc3_.width;
                  _loc4_.height = _loc3_.height;
                  --_loc3_.x;
                  _loc4_.y = _loc3_.y - 3;
                  _loc3_.mouseEnabled = false;
                  _sprite.addChild(_loc4_);
               }
               else
               {
                  _loc3_.addEventListener(MouseEvent.MOUSE_OVER,this.onDifficultyOver);
                  _loc3_.addEventListener(MouseEvent.CLICK,this.onDifficulty);
               }
            }
            _loc2_++;
         }
         this._selected = _sprite[String(this._arrBtnName[0])];
         this._difficultMC.gotoAndStop(1);
      }
      
      private function onDifficultyOver(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         this._selectFlag.x = _loc2_.x;
         this._selectFlag.y = _loc2_.y;
         this._selected = _loc2_;
         this._difficultMC.gotoAndStop(this._arrBtnName.indexOf(this._selected.name) + 1);
      }
      
      private function onDifficulty(param1:MouseEvent) : void
      {
         this.onApply(null);
      }
      
      private function setupLogo() : void
      {
         content.visible = false;
         this._url = ClientConfig.getStageLogoNew(1);
         SwfCache.getSwfInfo(this._url,this.onLogoLoad);
      }
      
      private function onLogoLoad(param1:SwfInfo) : void
      {
         this._spLogo = param1.content as Sprite;
         _sprite.addChildAt(this._spLogo,1);
         content.visible = true;
      }
      
      override public function show() : void
      {
         if(_info.parant)
         {
            _info.parant.addChild(_sprite);
         }
         else
         {
            LayerManager.topLevel.addChild(_sprite);
         }
         DisplayUtil.align(_sprite,null,AlignType.MIDDLE_CENTER);
         _txt.htmlText = _info.str;
         _bgmc.addEventListener(MouseEvent.MOUSE_DOWN,onDragDown);
         _bgmc.addEventListener(MouseEvent.MOUSE_DOWN,onDragUp);
         _applyBtn.addEventListener(MouseEvent.CLICK,this.onApply);
         this._cancelBtn.addEventListener(MouseEvent.CLICK,onCancel);
         FocusManager.setFocus(_sprite);
         _sprite.addEventListener(KeyboardEvent.KEY_UP,this.onKeyUp);
         MainManager.actorModel.execStandAction();
         MainManager.closeOperate();
      }
      
      override public function hide() : void
      {
         var _loc3_:SimpleButton = null;
         super.hide();
         _bgmc.removeEventListener(MouseEvent.MOUSE_DOWN,onDragDown);
         _bgmc.removeEventListener(MouseEvent.MOUSE_DOWN,onDragUp);
         _applyBtn.removeEventListener(MouseEvent.CLICK,this.onApply);
         this._cancelBtn.removeEventListener(MouseEvent.CLICK,onCancel);
         var _loc1_:int = int(this._arrBtnName.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = _sprite[String(this._arrBtnName[_loc2_])];
            if(_loc3_.hasEventListener(MouseEvent.CLICK))
            {
               _loc3_.removeEventListener(MouseEvent.MOUSE_OVER,this.onDifficultyOver);
               _loc3_.removeEventListener(MouseEvent.CLICK,this.onDifficulty);
            }
            _loc2_++;
         }
         MainManager.openOperate();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this._cancelBtn = null;
         DisplayUtil.removeForParent(this._spLogo);
         this._spLogo = null;
      }
      
      override protected function onApply(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         this.hide();
         if(_info.applyFun != null)
         {
            _loc2_ = this._arrBtnName.indexOf(this._selected.name);
            if(_loc2_ != -1)
            {
               _info.applyFun(_loc2_ + 1);
            }
         }
         dispatchEvent(new Event(Event.CLOSE));
      }
      
      override protected function onKeyUp(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == 88)
         {
            onCancel(null);
         }
         else if(param1.keyCode == 67)
         {
            this.onApply(null);
         }
         else if(param1.keyCode == 37)
         {
            this.difficultMove(-1);
         }
         else if(param1.keyCode == 39)
         {
            this.difficultMove(1);
         }
      }
      
      private function difficultMove(param1:int) : void
      {
         var _loc4_:SimpleButton = null;
         var _loc2_:uint = uint(this._arrBtnName.indexOf(this._selected.name));
         var _loc3_:int = _loc2_ + param1;
         if(_loc3_ > this._passedLevel)
         {
            return;
         }
         if(_loc3_ >= 0 && _loc3_ < this._arrBtnName.length)
         {
            _loc4_ = _sprite[String(this._arrBtnName[_loc3_])];
            this._selectFlag.x = _loc4_.x;
            this._selectFlag.y = _loc4_.y;
            this._selected = _loc4_;
            this._difficultMC.gotoAndStop(this._arrBtnName.indexOf(this._selected.name) + 1);
         }
      }
   }
}

