package com.gfp.core.model
{
   import com.gfp.core.action.ActionManager;
   import com.gfp.core.action.BaseAction;
   import com.gfp.core.action.normal.NoAnimatAction;
   import com.gfp.core.action.normal.StandAction;
   import com.gfp.core.buff.BuffInfo;
   import com.gfp.core.buff.BuffManager;
   import com.gfp.core.buff.IBuff;
   import com.gfp.core.effect.EffectManager;
   import com.gfp.core.manager.UIManager;
   import com.gfp.core.player.SpngPlayer;
   import com.gfp.core.ui.DialogBox;
   import com.gfp.core.ui.FightBloodBar;
   import com.gfp.core.utils.Direction;
   import flash.display.Bitmap;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import org.taomee.utils.DisplayUtil;
   import org.taomee.utils.MathUtil;
   import org.taomee.utils.Tick;
   
   public class ActionSpriteModel extends SpriteModel implements IActionSprite
   {
      
      public var isFallMP:Boolean = true;
      
      protected var _speed:Number = 100;
      
      protected var _actionManager:ActionManager;
      
      protected var _effectManager:EffectManager;
      
      protected var _buffManager:BuffManager;
      
      protected var _currentActionType:int;
      
      private var _tick:Tick = new Tick();
      
      protected var _bloodBar:FightBloodBar;
      
      protected var _hpTotal:int;
      
      protected var _mpTotal:int;
      
      protected var _hp:int;
      
      protected var _mp:int;
      
      protected var _decHP:int;
      
      protected var _lastRoundHP:int;
      
      protected var _atkerID:uint;
      
      protected var _troop:uint;
      
      protected var _dialogBox:DialogBox;
      
      protected var _dialogInvTimeID:uint;
      
      protected var _dialogLangs:Array;
      
      protected var _shadow:Bitmap;
      
      private var _defShadowY:Number;
      
      private var _isDestroy:Boolean;
      
      private var _smogPlayer:SpngPlayer;
      
      public function ActionSpriteModel()
      {
         super();
      }
      
      override protected function initial() : void
      {
         super.initial();
         this._actionManager = this.getActionManager();
         this._tick.start();
         this._buffManager = new BuffManager(this);
         this._effectManager = new EffectManager(this);
         this._shadow = UIManager.getBitmap("UI_Shadow");
         this.showShadow();
      }
      
      override public function destroy() : void
      {
         clearInterval(this._dialogInvTimeID);
         if(this._dialogBox)
         {
            this._dialogBox.destroy();
         }
         if(this._effectManager)
         {
            this._effectManager.destroy();
            this._effectManager = null;
         }
         if(this._actionManager)
         {
            this._actionManager.destroy();
         }
         if(this._buffManager)
         {
            this._buffManager.destroy();
         }
         this.destroyBloodBar();
         super.destroy();
         if(this._tick != null)
         {
            this._tick.destroy();
         }
         this._tick = null;
         this._actionManager = null;
         this._buffManager = null;
         this._shadow = null;
         this._dialogLangs = null;
         this._dialogBox = null;
         this._isDestroy = true;
      }
      
      public function updateDirection() : void
      {
      }
      
      override protected function drawLayout() : void
      {
         super.drawLayout();
         if(this._shadow)
         {
            this._shadow.width = _length;
            this._shadow.height = _width;
            this._shadow.x = -this._shadow.width / 2;
            this._shadow.y = -this._shadow.height / 2;
            this._defShadowY = this._shadow.y;
         }
      }
      
      override public function set h(param1:Number) : void
      {
         if(_h != param1)
         {
            super.h = param1;
            this._shadow.y = this._defShadowY;
            this._shadow.y += h;
         }
      }
      
      override public function set direction(param1:String) : void
      {
         if(param1 == null || param1 == "")
         {
            return;
         }
         if(_direction == param1)
         {
            return;
         }
         super.direction = param1;
         this.setSmogDir();
      }
      
      public function set speed(param1:Number) : void
      {
         this._speed = param1;
      }
      
      public function get speed() : Number
      {
         return this._speed;
      }
      
      public function get actionManager() : ActionManager
      {
         return this._actionManager;
      }
      
      public function get effectManager() : EffectManager
      {
         return this._effectManager;
      }
      
      public function set currentActionType(param1:int) : void
      {
         this._currentActionType = param1;
      }
      
      public function get currentActionType() : int
      {
         return this._currentActionType;
      }
      
      public function get player() : IPlayer
      {
         return null;
      }
      
      public function get tick() : Tick
      {
         return this._tick;
      }
      
      public function get buffManager() : BuffManager
      {
         return this._buffManager;
      }
      
      public function execAction(param1:BaseAction) : void
      {
         if(!this._isDestroy)
         {
            this._actionManager.execute(param1);
         }
      }
      
      public function endPvpMoveAction() : void
      {
         this._actionManager.endPvpMoveAction();
      }
      
      public function execBuff(param1:IBuff) : void
      {
         this._buffManager.execute(param1);
      }
      
      public function execServerBuff(param1:BuffInfo) : void
      {
         this._buffManager.execServerBuff(param1);
      }
      
      public function endBuff(param1:uint) : void
      {
         this._buffManager.end(param1);
      }
      
      public function endKeyBuff(param1:uint) : void
      {
         this._buffManager.keyEnd(param1);
      }
      
      public function showShadow() : void
      {
         if(this._shadow)
         {
            addChildAt(this._shadow,0);
         }
      }
      
      public function hideShadow() : void
      {
         if(this._shadow)
         {
            DisplayUtil.removeForParent(this._shadow);
         }
      }
      
      public function execStandAction(param1:Boolean = true) : void
      {
         this.execAction(new StandAction(true,param1));
      }
      
      public function execNoAnimatAction() : void
      {
         this.execAction(new NoAnimatAction());
      }
      
      public function setBloodBar(param1:FightBloodBar) : void
      {
         this.destroyBloodBar();
         this._bloodBar = param1;
         this._bloodBar.y = -_height;
         this._bloodBar.x = -this._bloodBar.width / 2;
      }
      
      public function destroyBloodBar() : void
      {
         if(this._bloodBar)
         {
            DisplayUtil.removeForParent(this._bloodBar);
            this._bloodBar.destroy();
            this._bloodBar = null;
         }
      }
      
      public function alphaBloodBar(param1:Boolean = false) : void
      {
         if(this._bloodBar)
         {
            this._bloodBar.visible = param1;
         }
      }
      
      public function set bloodBarH(param1:int) : void
      {
         this._bloodBar.y = param1;
      }
      
      public function resetBloodBarH() : void
      {
         if(this._bloodBar)
         {
            this._bloodBar.y = -_height;
         }
      }
      
      public function showBloodBar(param1:int = 0) : void
      {
         if(this._bloodBar)
         {
            if(!contains(this._bloodBar))
            {
               this._bloodBar.y += param1;
               addChild(this._bloodBar);
            }
         }
      }
      
      public function hideBloodBar() : void
      {
         if(this._bloodBar)
         {
            DisplayUtil.removeForParent(this._bloodBar);
         }
      }
      
      public function getTotalHP() : int
      {
         return this._hpTotal;
      }
      
      public function getHP() : int
      {
         return this._hp;
      }
      
      public function getDecHP() : int
      {
         return this._decHP;
      }
      
      public function set lastRoundHP(param1:int) : void
      {
         this._lastRoundHP = param1;
      }
      
      public function get lastRoundHP() : int
      {
         return this._lastRoundHP;
      }
      
      public function initHP(param1:int) : void
      {
         this._hpTotal = param1;
         this._hp = param1;
         if(this._bloodBar)
         {
            this._bloodBar.init(this._hpTotal);
         }
      }
      
      public function setHP(param1:int, param2:uint = 0) : void
      {
         this._hp = param1;
         this._hpfun(param2);
      }
      
      public function fallHP(param1:int, param2:uint = 0) : void
      {
         this._hp -= param1;
         this._hpfun(param2);
      }
      
      public function setDecHP(param1:int) : void
      {
         this._decHP = param1;
      }
      
      protected function _hpfun(param1:uint) : void
      {
         this._atkerID = param1;
         if(this._hp < 0)
         {
            this._hp = 0;
         }
         if(this._bloodBar)
         {
            this._bloodBar.bloodCurrent = this._hp;
         }
      }
      
      public function getTotalMP() : int
      {
         return this._mpTotal;
      }
      
      public function getMP() : int
      {
         return this._mp;
      }
      
      public function setMP(param1:int) : void
      {
         if(this.isFallMP)
         {
            this._mp = param1;
            if(this._mp < 0)
            {
               this._mp = 0;
            }
         }
      }
      
      public function initMP(param1:int) : void
      {
         this._mpTotal = param1;
         this._mp = param1;
      }
      
      public function fallMP(param1:int) : void
      {
         if(this.isFallMP)
         {
            this._mp -= param1;
            if(this._mp < 0)
            {
               this._mp = 0;
            }
         }
      }
      
      public function getAtkerID() : uint
      {
         return this._atkerID;
      }
      
      public function getTroop() : uint
      {
         return this._troop;
      }
      
      public function setTroop(param1:uint) : void
      {
         this._troop = param1;
      }
      
      protected function getActionManager() : ActionManager
      {
         return new ActionManager(this);
      }
      
      public function showBox(param1:String, param2:Number = 0, param3:Function = null) : void
      {
         if(this._dialogBox)
         {
            this._dialogBox.destroy();
            this._dialogBox = null;
         }
         this._dialogBox = new DialogBox();
         this._dialogBox.name = "dialogBox";
         this._dialogBox.show(param1,0,-height + param2,this);
         this._dialogBox.endFunc = param3;
      }
      
      public function startAutoDialog(param1:uint, param2:Array) : void
      {
         if(param1 == 0)
         {
            return;
         }
         if(param2.length == 0)
         {
            return;
         }
         this._dialogLangs = param2.concat();
         clearInterval(this._dialogInvTimeID);
         this._dialogInvTimeID = setInterval(this.onAutoDialog,MathUtil.randomHalfAdd(param1 * 1000));
      }
      
      public function stopAutoDialog() : void
      {
         if(this._dialogLangs)
         {
            this._dialogLangs.length = 0;
         }
         clearInterval(this._dialogInvTimeID);
      }
      
      private function onAutoDialog() : void
      {
         var _loc1_:String = this._dialogLangs[int(this._dialogLangs.length * Math.random())];
         if(_loc1_ != "")
         {
            this.showBox(_loc1_);
         }
      }
      
      public function initSmog(param1:String) : void
      {
         if(this._smogPlayer == null)
         {
            this._smogPlayer = new SpngPlayer();
         }
         this._smogPlayer.setView(param1);
         this.setSmogDir();
      }
      
      public function showSmog() : void
      {
         if(this._smogPlayer)
         {
            addChild(this._smogPlayer);
         }
      }
      
      public function hideSmog() : void
      {
         if(this._smogPlayer)
         {
            DisplayUtil.removeForParent(this._smogPlayer);
         }
      }
      
      public function destroySmog() : void
      {
         if(this._smogPlayer)
         {
            DisplayUtil.removeForParent(this._smogPlayer);
            this._smogPlayer.destroy();
            this._smogPlayer = null;
         }
      }
      
      private function setSmogDir() : void
      {
         if(this._smogPlayer)
         {
            if(_direction == Direction.RIGHT)
            {
               if(this._smogPlayer.scaleX < 0)
               {
                  this._smogPlayer.scaleX = 1;
               }
               this._smogPlayer.x = -length / 2;
            }
            else
            {
               if(this._smogPlayer.scaleX > 0)
               {
                  this._smogPlayer.scaleX = -1;
               }
               this._smogPlayer.x = length / 2;
            }
         }
      }
      
      public function get isDestroy() : Boolean
      {
         return this._isDestroy;
      }
   }
}

