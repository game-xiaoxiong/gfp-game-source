package com.gfp.core.action.normal
{
   import com.gfp.core.action.ActionInfo;
   import com.gfp.core.action.BaseAction;
   import com.gfp.core.action.data.NodeInfo;
   import com.gfp.core.config.xml.ActionXMLInfo;
   import com.gfp.core.formula.Formula;
   import com.gfp.core.info.fight.BruiseInfo;
   import com.gfp.core.manager.UserManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.model.IActionSprite;
   import com.gfp.core.model.UserModel;
   import com.gfp.core.motion.ParabolaTween;
   import com.gfp.core.utils.Direction;
   import flash.geom.Point;
   import flash.utils.getTimer;
   import org.taomee.motion.ActionTween;
   import org.taomee.motion.Tweenables;
   import org.taomee.utils.GeomUtil;
   
   public class SpecialBruiseAction extends BaseAction
   {
      
      private static const ABSOLUTE_X:String = "absoluteX";
      
      private static const ABSOLUTE_Y:String = "absoluteY";
      
      private static const PARABOLA:String = "parabola";
      
      protected var _bruiseDirection:String;
      
      private var _prevX:int;
      
      private var _prevY:int;
      
      public function SpecialBruiseAction(param1:int, param2:BruiseInfo)
      {
         var _loc7_:NodeInfo = null;
         var _loc8_:Object = null;
         var _loc9_:String = null;
         var _loc10_:String = null;
         var _loc11_:Array = null;
         var _loc12_:int = 0;
         var _loc3_:int = getTimer();
         var _loc4_:ActionInfo = ActionXMLInfo.getInfo(param1).clone();
         var _loc5_:UserModel = UserManager.getModel(param2.atkerID);
         var _loc6_:UserModel = UserManager.getModel(param2.userID);
         if((Boolean(_loc6_)) && Boolean(_loc5_))
         {
            this._bruiseDirection = _loc5_.x < _loc6_.x ? Direction.RIGHT : Direction.LEFT;
            for each(_loc7_ in _loc4_.nodes)
            {
               _loc8_ = _loc7_.values;
               for(_loc9_ in _loc8_)
               {
                  if(_loc9_ == ABSOLUTE_X)
                  {
                     _loc10_ = _loc8_[_loc9_];
                     if(this._bruiseDirection == Direction.LEFT)
                     {
                        _loc10_ = this.swapDirection(_loc10_);
                     }
                     _loc8_[_loc9_] = Formula.exec(_loc10_,{"attacker.x":_loc5_.x});
                  }
                  else if(_loc9_ == ABSOLUTE_Y)
                  {
                     _loc10_ = _loc8_[_loc9_];
                     _loc8_[_loc9_] = Formula.exec(_loc10_,{"attacker.h":_loc5_.h});
                  }
                  else if(_loc9_ == PARABOLA)
                  {
                     if(_loc8_[_loc9_] is XML || _loc8_[_loc9_] is String)
                     {
                        _loc11_ = _loc8_[_loc9_].toString().split(",");
                        _loc12_ = 0;
                        while(_loc12_ < _loc11_.length)
                        {
                           _loc10_ = _loc11_[_loc12_];
                           if(this._bruiseDirection == Direction.LEFT)
                           {
                              _loc10_ = this.swapDirection(_loc10_);
                           }
                           _loc11_[_loc12_] = Formula.exec(_loc10_,{
                              "attacker.x":_loc5_.x,
                              "attacker.y":_loc5_.y
                           });
                           _loc12_++;
                        }
                        _loc8_[_loc9_] = _loc11_;
                     }
                  }
               }
            }
         }
         super(_loc4_,false);
      }
      
      override public function init(param1:IActionSprite) : void
      {
         this._prevX = param1.x;
         this._prevY = param1.y;
         super.init(param1);
      }
      
      override public function destroy() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Point = null;
         if(MapManager.currentMap)
         {
            _loc1_ = this._prevX < _target.x ? 180 : 0;
            if(MapManager.currentMap.isBlockXY(_target.x,_target.y))
            {
               _loc2_ = MapManager.getEndPosForAngle(new Point(this._prevX,this._prevY),_loc1_);
               _target.x = _loc2_.x;
               _target.y = _loc2_.y;
            }
            if(MapManager.currentMap.isBlockXY(_target.x,_target.y))
            {
               _loc2_ = MapManager.getNearestLegalPosForRadians(new Point(_target.x,_target.y),GeomUtil.D_T_R * (_loc1_ == 180 ? 0 : 180));
               _target.x = _loc2_.x;
               _target.y = _loc2_.y;
            }
         }
         super.destroy();
      }
      
      private function swapDirection(param1:String) : String
      {
         var _loc4_:String = null;
         var _loc2_:String = "";
         var _loc3_:int = 0;
         while(_loc3_ < param1.length)
         {
            _loc4_ = param1.charAt(_loc3_);
            if(_loc4_ == "+")
            {
               _loc4_ = "-";
            }
            else if(_loc4_ == "-")
            {
               _loc4_ = "+";
            }
            _loc2_ = _loc2_.concat(_loc4_);
            _loc3_++;
         }
         return _loc2_;
      }
      
      override protected function initTween(param1:NodeInfo) : void
      {
         var _loc4_:ActionTween = null;
         var _loc6_:int = 0;
         var _loc9_:String = null;
         var _loc10_:String = null;
         var _loc11_:Array = null;
         var _loc12_:ParabolaTween = null;
         var _loc13_:Point = null;
         var _loc14_:Point = null;
         var _loc15_:Point = null;
         var _loc16_:Number = NaN;
         var _loc17_:Number = NaN;
         var _loc18_:Number = NaN;
         var _loc2_:Object = param1.values;
         var _loc3_:Object = param1.funcs;
         var _loc5_:uint = param1.duration;
         var _loc7_:int = -1;
         var _loc8_:int = -1;
         for(_loc9_ in _loc2_)
         {
            if(_loc9_ == PARABOLA)
            {
               _loc11_ = _loc2_[_loc9_];
               _loc12_ = new ParabolaTween(_target,_loc11_[0],_loc11_[1],_loc5_,_loc11_[2],false);
               addTween("parabola",_loc12_);
               _loc12_.start();
               return;
            }
         }
         if(Tweenables.X in _loc2_ && Tweenables.Y in _loc2_)
         {
            _loc13_ = new Point(_loc2_[Tweenables.X],_loc2_[Tweenables.Y]);
            if(this._bruiseDirection == Direction.LEFT)
            {
               _loc13_.x *= -1;
            }
            _loc14_ = _target.pos;
            _loc15_ = MapManager.getEndPosForRadians(_loc14_,GeomUtil.pointRadians(_loc14_,_target.pos.add(_loc13_)));
            if(_loc15_)
            {
               _loc6_ = _loc5_ * (Point.distance(_loc14_,_loc15_) / Point.distance(_loc14_,_loc13_));
               _loc4_ = new ActionTween(_target);
               _loc4_.init(Tweenables.X,_loc15_.x,_loc3_[Tweenables.X],_loc6_);
               _loc4_.start();
               addTween(Tweenables.X,_loc4_);
               _loc4_ = new ActionTween(_target);
               _loc4_.init(Tweenables.Y,_loc15_.y,_loc3_[Tweenables.Y],_loc6_);
               _loc4_.start();
               addTween(Tweenables.Y,_loc4_);
            }
            delete _loc2_[Tweenables.X];
            delete _loc2_[Tweenables.Y];
            delete _loc3_[Tweenables.X];
            delete _loc3_[Tweenables.Y];
         }
         for(_loc10_ in _loc2_)
         {
            _loc16_ = Number(_loc2_[_loc10_]);
            if(_loc10_ == Tweenables.X)
            {
               if(this._bruiseDirection == Direction.LEFT)
               {
                  _loc16_ *= -1;
               }
               _loc17_ = MapManager.getEndX(_target.pos,_target.x + _loc16_);
               _loc6_ = _loc5_ * (Math.abs(_loc17_ - _target.x) / Math.abs(_loc16_));
               _loc4_ = new ActionTween(_target);
               _loc4_.init(_loc10_,_loc17_,_loc3_[_loc10_],_loc6_);
               _loc4_.start();
            }
            else if(_loc10_ == Tweenables.Y)
            {
               _loc18_ = MapManager.getEndY(_target.pos,_target.y + _loc16_);
               _loc6_ = _loc5_ * (Math.abs(_loc18_ - _target.y) / Math.abs(_loc16_));
               _loc4_ = new ActionTween(_target);
               _loc4_.init(_loc10_,_loc18_,_loc3_[_loc10_],_loc6_);
               _loc4_.start();
            }
            else
            {
               if(_loc10_ == ABSOLUTE_X)
               {
                  _loc10_ = Tweenables.X;
               }
               if(_loc10_ == ABSOLUTE_Y)
               {
                  _loc10_ = Tweenables.H;
               }
               _loc4_ = new ActionTween(_target);
               _loc4_.init(_loc10_,_loc16_,_loc3_[_loc10_],_loc5_);
               _loc4_.start();
            }
            addTween(_loc10_,_loc4_);
         }
      }
   }
}

