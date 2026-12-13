package com.gfp.core.action
{
   import com.gfp.core.action.data.EffectInfo;
   import com.gfp.core.action.data.NodeInfo;
   import com.gfp.core.action.data.ViewInfo;
   import com.gfp.core.action.events.ActionEvent;
   import com.gfp.core.effect.IEffect;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.model.IActionSprite;
   import com.gfp.core.player.EffectPlayer;
   import com.gfp.core.utils.Direction;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import org.taomee.motion.ActionTween;
   import org.taomee.motion.Tweenables;
   import org.taomee.utils.GeomUtil;
   import org.taomee.utils.Utils;
   
   public class BaseAction
   {
      
      private static const EXTRA_EFFECT_PATH:String = "com.gfp.core.effect.skill.";
      
      public var childAction:BaseAction;
      
      public var h:uint;
      
      public var lag:int;
      
      public var isNet:Boolean = true;
      
      protected var _direction:int = -1;
      
      protected var _pos:Point;
      
      protected var _info:ActionInfo;
      
      protected var _runTime:int;
      
      protected var _nodeLength:int;
      
      protected var _target:IActionSprite;
      
      protected var _tweenMap:Dictionary = new Dictionary();
      
      protected var _effectInfos:Array;
      
      protected var _effects:Vector.<IEffect> = new Vector.<IEffect>();
      
      protected var _nodeInfo:NodeInfo;
      
      protected var _nodeIndex:int;
      
      protected var _nodeTime:uint;
      
      protected var _nodeDuration:uint;
      
      protected var _isFinished:Boolean = false;
      
      protected var _viewEnabled:Boolean = true;
      
      public function BaseAction(param1:ActionInfo, param2:Boolean = true)
      {
         super();
         this._info = param1;
         this.isNet = param2;
      }
      
      public function destroy() : void
      {
         this.clearTween();
         this.isFinished = true;
         if(this._target.hasEventListener(ActionEvent.ACTION_FINISHED))
         {
            this._target.addDispatcher(new ActionEvent(ActionEvent.ACTION_FINISHED,this._info));
         }
         while(this._effects.length)
         {
            this._target.effectManager.removeEffect(this._effects.shift());
         }
         this._tweenMap = null;
         this.childAction = null;
         this._nodeInfo = null;
         this._info = null;
         this._target = null;
         this._pos = null;
         this._effectInfos = null;
         this._effects = null;
      }
      
      public function get isFinished() : Boolean
      {
         return this._isFinished;
      }
      
      public function set isFinished(param1:Boolean) : void
      {
         this._isFinished = param1;
         if(this._isFinished)
         {
            this._viewEnabled = false;
         }
      }
      
      public function get info() : ActionInfo
      {
         return this._info;
      }
      
      public function get actionID() : uint
      {
         return this._info.actionID;
      }
      
      public function get type() : uint
      {
         return this._info.type;
      }
      
      public function get space() : uint
      {
         return this._info.space;
      }
      
      public function get subType() : uint
      {
         return this._info.subType;
      }
      
      public function get runTime() : int
      {
         return this._runTime;
      }
      
      public function get direction() : int
      {
         return this._direction;
      }
      
      public function set direction(param1:int) : void
      {
         if(param1 >= 0)
         {
            this._direction = param1;
         }
      }
      
      public function get pos() : Point
      {
         if(this._pos)
         {
            return this._pos.clone();
         }
         return null;
      }
      
      public function set pos(param1:Point) : void
      {
         if(param1)
         {
            this._pos = param1;
         }
      }
      
      public function get viewEnabled() : Boolean
      {
         return this._viewEnabled;
      }
      
      public function set viewEnabled(param1:Boolean) : void
      {
         if(param1 == this._viewEnabled)
         {
            return;
         }
         this._viewEnabled = param1;
         if(this._viewEnabled)
         {
            if(Boolean(this._nodeInfo) && Boolean(this._target.player) && Boolean(this._nodeInfo.viewInfo))
            {
               this._target.player.init(this._nodeInfo.viewInfo.viewID,this._nodeInfo.viewInfo.viewRepeat,this._nodeInfo.viewInfo.viewDuration);
               this._target.player.position = this._nodeTime / this._nodeDuration;
               this._target.player.play();
            }
         }
      }
      
      public function init(param1:IActionSprite) : void
      {
         this._target = param1;
         this._nodeLength = this._info.nodes.length;
         if(this._nodeLength == 0)
         {
            this.isFinished = true;
            return;
         }
         this.initNodeBefore();
         this.nextNodeInfo();
         this.initNodeLater();
         this.initEffect();
      }
      
      public function render(param1:int) : void
      {
         if(this._isFinished)
         {
            return;
         }
         this.renderTween(param1);
         this.renderExecute(param1);
         this.renderEffect();
         this.addDeltaTime(param1);
         this._runTime += param1;
      }
      
      public function initView(param1:ViewInfo) : void
      {
         if(this._viewEnabled && Boolean(this._target.player))
         {
            if(param1)
            {
               this._target.player.init(param1.viewID,param1.viewRepeat,param1.viewDuration);
               this._target.player.play();
            }
            else
            {
               this._target.player.stop();
            }
         }
      }
      
      public function change(param1:int = -1, param2:Point = null, param3:uint = 0, param4:int = 0) : void
      {
         if(param1 != -1)
         {
            this._direction = param1;
         }
         if(param2)
         {
            this._pos = param2;
         }
         this.h = param3;
         this.lag = param4;
      }
      
      protected function initNodeBefore() : void
      {
      }
      
      protected function initNodeLater() : void
      {
      }
      
      protected function renderExecute(param1:int) : void
      {
      }
      
      protected function nextNodeInfo() : void
      {
         this._nodeTime = 0;
         this._nodeDuration = 0;
         this.adjustScaleX();
         if(this._nodeInfo == null)
         {
            this._isFinished = true;
            return;
         }
         this._nodeDuration = this._nodeInfo.duration;
         this.initView(this._nodeInfo.viewInfo);
         this.clearTween();
         this.initTween(this._nodeInfo);
      }
      
      private function adjustScaleX() : void
      {
         var _loc1_:NodeInfo = this._info.nodes[this._nodeIndex];
         if(Boolean(_loc1_) && Boolean(_loc1_.viewInfo))
         {
            if(this._nodeInfo == null || this._nodeInfo.viewInfo == null)
            {
               if(_loc1_.viewInfo.scaleX < 0)
               {
                  this._target.scaleX *= -1;
               }
            }
            else if(this._nodeInfo.viewInfo.scaleX != _loc1_.viewInfo.scaleX)
            {
               this._target.player.scaleX *= -1;
            }
         }
         this._nodeInfo = _loc1_;
      }
      
      private function addDeltaTime(param1:int) : void
      {
         if(this._nodeDuration == 0)
         {
            return;
         }
         this._nodeTime += param1;
         if(this._nodeTime > this._nodeDuration)
         {
            this._nodeTime = this._nodeDuration;
            ++this._nodeIndex;
            if(this._nodeIndex < this._nodeLength)
            {
               this.nextNodeInfo();
            }
            else
            {
               this.isFinished = true;
            }
         }
      }
      
      protected function clearTween() : void
      {
         var _loc1_:ActionTween = null;
         if(this._tweenMap)
         {
            for each(_loc1_ in this._tweenMap)
            {
               _loc1_.destroy();
            }
            this._tweenMap = new Dictionary();
         }
      }
      
      protected function removeTween(param1:String) : void
      {
         var _loc2_:ActionTween = this._tweenMap[param1];
         if(_loc2_)
         {
            _loc2_.destroy();
         }
         delete this._tweenMap[param1];
      }
      
      protected function addTween(param1:String, param2:ActionTween) : void
      {
         var _loc3_:ActionTween = this._tweenMap[param1];
         if(_loc3_)
         {
            _loc3_.destroy();
         }
         this._tweenMap[param1] = param2;
      }
      
      protected function initTween(param1:NodeInfo) : void
      {
         var _loc4_:ActionTween = null;
         var _loc6_:int = 0;
         var _loc7_:String = null;
         var _loc8_:Point = null;
         var _loc9_:Point = null;
         var _loc10_:Point = null;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc2_:Object = param1.values;
         var _loc3_:Object = param1.funcs;
         var _loc5_:uint = param1.duration;
         if(Tweenables.X in _loc2_ && Tweenables.Y in _loc2_)
         {
            _loc8_ = new Point(_loc2_[Tweenables.X],_loc2_[Tweenables.Y]);
            if(this._target.direction == Direction.LEFT)
            {
               _loc8_.x *= -1;
            }
            if(this._target.direction == Direction.UP)
            {
               _loc8_.y *= -1;
            }
            _loc9_ = this._target.pos;
            _loc10_ = MapManager.getEndPosForRadians(_loc9_,GeomUtil.pointRadians(_loc9_,this._target.pos.add(_loc8_)));
            if(_loc10_)
            {
               _loc6_ = _loc5_ * (Point.distance(_loc9_,_loc10_) / Point.distance(_loc9_,_loc8_));
               _loc4_ = new ActionTween(this._target);
               _loc4_.init(Tweenables.X,_loc10_.x,_loc3_[Tweenables.X],_loc6_);
               _loc4_.start();
               this.addTween(Tweenables.X,_loc4_);
               _loc4_ = new ActionTween(this._target);
               _loc4_.init(Tweenables.Y,_loc10_.y,_loc3_[Tweenables.Y],_loc6_);
               _loc4_.start();
               this.addTween(Tweenables.Y,_loc4_);
            }
            delete _loc2_[Tweenables.X];
            delete _loc2_[Tweenables.Y];
            delete _loc3_[Tweenables.X];
            delete _loc3_[Tweenables.Y];
         }
         for(_loc7_ in _loc2_)
         {
            _loc11_ = Number(_loc2_[_loc7_]);
            if(_loc7_ == Tweenables.X)
            {
               if(this._target.direction == Direction.LEFT)
               {
                  _loc11_ *= -1;
               }
               _loc12_ = MapManager.getEndX(this._target.pos,this._target.x + _loc11_);
               _loc6_ = _loc5_ * (Math.abs(_loc12_ - this._target.x) / Math.abs(_loc11_));
               _loc4_ = new ActionTween(this._target);
               _loc4_.init(_loc7_,_loc12_,_loc3_[_loc7_],_loc6_);
               _loc4_.start();
            }
            else if(_loc7_ == Tweenables.Y)
            {
               if(this._target.direction == Direction.UP)
               {
                  _loc11_ *= -1;
               }
               _loc13_ = MapManager.getEndY(this._target.pos,this._target.y + _loc11_);
               _loc6_ = _loc5_ * (Math.abs(_loc13_ = _loc13_ - this._target.y) / Math.abs(_loc11_));
               _loc4_ = new ActionTween(this._target);
               _loc4_.init(_loc7_,_loc13_,_loc3_[_loc7_],_loc6_);
               _loc4_.start();
            }
            else
            {
               _loc4_ = new ActionTween(this._target);
               _loc4_.init(_loc7_,_loc11_,_loc3_[_loc7_],_loc5_);
               _loc4_.start();
            }
            this.addTween(_loc7_,_loc4_);
         }
      }
      
      protected function renderTween(param1:int) : void
      {
         var _loc2_:ActionTween = null;
         for each(_loc2_ in this._tweenMap)
         {
            _loc2_.time = param1;
         }
      }
      
      protected function initEffect() : void
      {
         if(Boolean(this._info) && this._info.effects.length > 0)
         {
            this._effectInfos = this._info.effects.concat();
         }
      }
      
      private function renderEffect() : void
      {
         var _loc1_:* = 0;
         var _loc2_:EffectInfo = null;
         var _loc3_:* = undefined;
         var _loc4_:IEffect = null;
         if(Boolean(this._effectInfos) && this._effectInfos.length > 0)
         {
            _loc1_ = int(this._effectInfos.length - 1);
            while(_loc1_ >= 0)
            {
               _loc2_ = this._effectInfos[_loc1_];
               if(_loc2_.startTime <= this._runTime)
               {
                  if(int(_loc2_.id) == 0)
                  {
                     _loc3_ = Utils.getClass(EXTRA_EFFECT_PATH + _loc2_.id);
                     if(_loc3_)
                     {
                        _loc4_ = new _loc3_() as IEffect;
                        _loc4_.delay = 0;
                        _loc4_.duration = _loc2_.duration;
                        _loc4_.params = _loc2_.params;
                        _loc4_.target = this._target;
                        _loc4_.start();
                        this._effects.push(_loc4_);
                        this._target.effectManager.addEffect(_loc4_);
                        this._effectInfos.splice(_loc1_,1);
                     }
                  }
                  else
                  {
                     this._effectInfos.splice(_loc1_,1);
                     EffectPlayer.play(this._target,_loc2_.clone());
                  }
               }
               _loc1_--;
            }
            if(this._effectInfos.length == 0)
            {
               this._effectInfos = null;
            }
         }
      }
   }
}

