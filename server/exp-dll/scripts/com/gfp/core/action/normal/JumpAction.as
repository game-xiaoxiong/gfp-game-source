package com.gfp.core.action.normal
{
   import com.gfp.core.CommandID;
   import com.gfp.core.action.ActionInfo;
   import com.gfp.core.action.BaseAction;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.TimeIntervalManager;
   import com.gfp.core.net.SocketConnection;
   import flash.geom.Point;
   
   public class JumpAction extends BaseAction
   {
      
      public function JumpAction(param1:ActionInfo, param2:Boolean = true)
      {
         super(param1,param2);
      }
      
      override public function destroy() : void
      {
         _target.showSmog();
         super.destroy();
      }
      
      override protected function initNodeLater() : void
      {
         _pos = _target.pos;
         if(isNet)
         {
            SocketConnection.send(CommandID.JUMP,MainManager.actorInfo.lastWalkPoint.x,MainManager.actorInfo.lastWalkPoint.y,_target.x,_target.y,TimeIntervalManager.calculateServer(),TimeIntervalManager.calculateServerMillisecond());
         }
         MainManager.actorInfo.lastWalkPoint = new Point(_target.x,_target.y);
         _target.hideSmog();
      }
   }
}

