package com.gfp.core.action.summon
{
   import com.gfp.core.action.ActionInfo;
   import com.gfp.core.action.normal.PosMoveAction;
   import com.gfp.core.events.MoveEvent;
   import com.gfp.core.manager.MainManager;
   import flash.geom.Point;
   
   public class PosTimedMoveAction extends PosMoveAction
   {
      
      private var _duration:uint;
      
      public function PosTimedMoveAction(param1:ActionInfo, param2:Point, param3:uint)
      {
         this._duration = param3;
         super(param1,param2,false);
      }
      
      override protected function initNodeLater() : void
      {
         _speed = Point.distance(_target.pos,_pos) * 1000 / this._duration / MainManager.timeRate;
         change(-1,_pos);
         if(_target.hasEventListener(MoveEvent.MOVE_START))
         {
            _target.addDispatcher(new MoveEvent(MoveEvent.MOVE_START,_target.pos));
         }
      }
   }
}

