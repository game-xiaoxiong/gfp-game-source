package com.gfp.core.behavior
{
   import com.gfp.core.CommandID;
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.manager.ActivityExchangeCommander;
   import com.gfp.core.manager.AlertManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.model.PeopleModel;
   import com.gfp.core.model.UserModel;
   import com.gfp.core.net.SocketConnection;
   import com.gfp.core.utils.EquipPart;
   import com.gfp.core.utils.Logger;
   import flash.utils.ByteArray;
   
   public class ClothBehavior extends BaseBehavior
   {
      
      private var _list:Vector.<SingleEquipInfo>;
      
      public function ClothBehavior(param1:Vector.<SingleEquipInfo>, param2:Boolean = true)
      {
         super(param2);
         this._list = param1;
      }
      
      override public function execute(param1:UserModel) : void
      {
         var _loc2_:uint = 0;
         var _loc3_:ByteArray = null;
         var _loc4_:SingleEquipInfo = null;
         var _loc5_:PeopleModel = null;
         Logger.info(this,"execute ClothAction" + _isNet);
         if(_isNet)
         {
            if(MapManager.curMapIsTradMap())
            {
               AlertManager.showSimpleAlarm("小侠士，交易房间不能更换装备！");
               this._list = null;
               return;
            }
            _loc2_ = this._list.length;
            _loc3_ = new ByteArray();
            for each(_loc4_ in this._list)
            {
               _loc3_.writeUnsignedInt(_loc4_.itemID);
               _loc3_.writeUnsignedInt(_loc4_.leftTime);
               if(ItemXMLInfo.getEquipPart(_loc4_.itemID) == EquipPart.WEAPON && ItemXMLInfo.isMagicWeapon(_loc4_.itemID))
               {
                  ActivityExchangeCommander.exchange(12441,_loc4_.leftTime);
               }
            }
            SocketConnection.send(CommandID.CHANGE_CLOTH,_loc2_,_loc3_);
         }
         else
         {
            _loc5_ = param1 as PeopleModel;
            if(_loc5_.info.changeClothID == 0)
            {
               _loc5_.changeCloths(this._list);
            }
         }
         this._list = null;
      }
   }
}

