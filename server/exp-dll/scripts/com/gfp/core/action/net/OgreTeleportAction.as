package com.gfp.core.action.net
{
   import com.gfp.core.action.ActionInfo;
   import com.gfp.core.action.BaseAction;
   import com.gfp.core.utils.Direction;
   import flash.geom.Point;
   
   public class OgreTeleportAction extends BaseAction
   {
      
      private var _timePassed:uint = 0;
      
      private var _teleported:Boolean = false;
      
      public function OgreTeleportAction(param1:ActionInfo, param2:uint, param3:Point, param4:uint = 0, param5:uint = 0)
      {
         super(param1,false);
         _direction = param2;
         this.lag = param5;
         _pos = param3;
         this.h = param4;
      }
      
      override protected function initNodeLater() : void
      {
         super.initNodeLater();
         this._timePassed = 0;
      }
      
      override protected function renderExecute(param1:int) : void
      {
         super.renderExecute(param1);
         this._timePassed += param1;
         if(!this._teleported && this._timePassed > 500)
         {
            this._teleported = true;
            _target.pos = _pos;
            _target.direction = Direction.indexToStr2(_direction);
         }
      }
   }
}

