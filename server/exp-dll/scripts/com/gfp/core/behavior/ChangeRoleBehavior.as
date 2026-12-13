package com.gfp.core.behavior
{
   import com.gfp.core.CommandID;
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.manager.UserInfoManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.model.PeopleModel;
   import com.gfp.core.model.UserModel;
   import com.gfp.core.net.SocketConnection;
   
   public class ChangeRoleBehavior extends BaseBehavior
   {
      
      private var _list:Vector.<SingleEquipInfo>;
      
      private var _roleEquipsID:uint;
      
      public function ChangeRoleBehavior(param1:uint, param2:Boolean = true)
      {
         super(param2);
         this._roleEquipsID = param1;
      }
      
      override public function execute(param1:UserModel) : void
      {
         var _loc2_:PeopleModel = null;
         var _loc3_:uint = 0;
         var _loc4_:UserInfo = null;
         var _loc5_:PeopleModel = null;
         if(_isNet)
         {
            SocketConnection.send(CommandID.CHANGE_ROLE,this._roleEquipsID);
         }
         else
         {
            _loc2_ = param1 as PeopleModel;
            _loc2_.info.changeClothID = this._roleEquipsID;
            _loc2_.info.isCanChangeCloth = true;
            _loc3_ = _loc2_.info.userID;
            _loc4_ = UserInfoManager.creatInfo(_loc3_);
            _loc4_.changeClothID = this._roleEquipsID;
            _loc4_.isCanChangeCloth = true;
            _loc5_ = new PeopleModel(_loc4_);
            MapManager.currentMap.addUser(_loc3_,_loc5_);
            _loc2_.destroy();
            _loc2_ = null;
         }
         this._list = null;
      }
   }
}

