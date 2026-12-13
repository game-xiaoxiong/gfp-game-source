package com.gfp.core.action.normal
{
   import com.gfp.core.CommandID;
   import com.gfp.core.action.ActionInfo;
   import com.gfp.core.action.BaseAction;
   import com.gfp.core.net.SocketConnection;
   
   public class PickupAction extends BaseAction
   {
      
      private var _onlyID:uint;
      
      public function PickupAction(param1:ActionInfo, param2:uint, param3:Boolean = true)
      {
         super(param1,param3);
         this._onlyID = param2;
      }
      
      override protected function initNodeLater() : void
      {
         _pos = _target.pos;
         if(isNet)
         {
            if(this._onlyID)
            {
               SocketConnection.send(CommandID.ITEM_PICKUP,this._onlyID,0);
            }
         }
      }
   }
}

