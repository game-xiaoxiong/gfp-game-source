package com.gfp.core.behavior
{
   import com.gfp.core.CommandID;
   import com.gfp.core.manager.AlertManager;
   import com.gfp.core.manager.DeffEquiptManager;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.model.PeopleModel;
   import com.gfp.core.model.UserModel;
   import com.gfp.core.net.SocketConnection;
   
   public class ChangeRideBehavior extends BaseBehavior
   {
      
      private var _rideEquipID:uint;
      
      public function ChangeRideBehavior(param1:uint, param2:Boolean = true)
      {
         super(param2);
         this._rideEquipID = param1;
      }
      
      override public function execute(param1:UserModel) : void
      {
         var _loc2_:PeopleModel = null;
         if(_isNet)
         {
            if(MainManager.actorInfo.magicID)
            {
               AlertManager.showSimpleAlarm("变身状态下不能切换坐骑！");
               return;
            }
            SocketConnection.send(CommandID.CHANGE_RIDE,this._rideEquipID);
         }
         else
         {
            _loc2_ = param1 as PeopleModel;
            _loc2_.info.ridedID = this._rideEquipID;
            _loc2_.changeRide();
            if(DeffEquiptManager.isDisplayDeffEquipt)
            {
               _loc2_.displayDeffEquipt();
            }
         }
      }
   }
}

