package com.gfp.core.info.dailyActivity
{
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.config.xml.DailyActivityXMLInfo;
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.events.UserEvent;
   import com.gfp.core.info.DailyActiveAwardInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.info.item.SingleItemInfo;
   import com.gfp.core.language.CoreLanguageDefine;
   import com.gfp.core.manager.AlertManager;
   import com.gfp.core.manager.ItemManager;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.alert.AlertInfo;
   import com.gfp.core.manager.alert.AlertType;
   import com.gfp.core.ui.alert.Alert;
   import com.gfp.core.utils.Logger;
   
   public class DailyActivityAward
   {
      
      public function DailyActivityAward()
      {
         super();
      }
      
      public static function addAward(param1:DailyActiveAwardInfo) : void
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc9_:SingleItemInfo = null;
         var _loc10_:SingleEquipInfo = null;
         var _loc2_:int = param1.itemCount;
         var _loc3_:Array = param1.itemArr;
         var _loc4_:Array = param1.equiptArr;
         var _loc5_:int = param1.dailyActivityId;
         _loc6_ = 0;
         while(_loc6_ < _loc2_)
         {
            _loc9_ = _loc3_[_loc6_];
            addItem(_loc9_.itemID,_loc9_.itemNum);
            _loc6_++;
         }
         var _loc8_:int = param1.equiptCount;
         _loc6_ = 0;
         while(_loc6_ < _loc8_)
         {
            _loc10_ = _loc4_[_loc6_];
            addEquipt(_loc10_);
            _loc6_++;
         }
         reduceCostItemNum(_loc5_);
      }
      
      private static function addItem(param1:int, param2:int) : void
      {
         var _loc4_:AlertInfo = null;
         var _loc5_:Alert = null;
         var _loc6_:String = null;
         var _loc3_:String = "";
         if(param1 == 1)
         {
            MainManager.actorInfo.coins += param2;
            _loc3_ = CoreLanguageDefine.DAILYACTIVITY_CHARACTER_COLLECTION[0];
         }
         else if(param1 == 2)
         {
            MainManager.actorInfo.exp += param2;
            _loc3_ = CoreLanguageDefine.DAILYACTIVITY_CHARACTER_COLLECTION[1];
            MainManager.actorModel.dispatchEvent(new UserEvent(UserEvent.GROW_CHANGE,MainManager.actorInfo));
         }
         else if(param1 == 3)
         {
            MainManager.actorInfo.skillPoint += param2;
            _loc3_ = CoreLanguageDefine.DAILYACTIVITY_CHARACTER_COLLECTION[2];
         }
         else if(param1 == 4)
         {
            MainManager.actorInfo.huntAward += param2;
            _loc3_ = CoreLanguageDefine.DAILYACTIVITY_CHARACTER_COLLECTION[3];
         }
         else if(param1 == 7)
         {
            MainManager.actorInfo.honor += param2;
            _loc3_ = CoreLanguageDefine.DAILYACTIVITY_CHARACTER_COLLECTION[5];
         }
         else if(param1 == 9)
         {
            _loc3_ = CoreLanguageDefine.DAILYACTIVITY_CHARACTER_COLLECTION[6];
         }
         else
         {
            ItemManager.addItem(param1,param2);
         }
         if(param1 < 10)
         {
            _loc3_ = CoreLanguageDefine.GET_AWARD + param2 + _loc3_;
            _loc4_ = new AlertInfo();
            _loc4_.str = _loc3_;
            _loc4_.type = AlertType.ALARM;
            if(param1 == 2)
            {
               AlertManager.showSimpleItemAlarmFly(ItemXMLInfo.getName(2),ClientConfig.getItemIcon(2),{"num":param2});
            }
            else if(param1 == 9)
            {
               AlertManager.showSimpleItemAlarmFly(ItemXMLInfo.getName(8),ClientConfig.getItemIcon(8),{"num":param2});
            }
            else
            {
               _loc5_ = new Alert(_loc4_);
               AlertManager.showForInfo(_loc4_);
            }
         }
         else
         {
            _loc6_ = ItemXMLInfo.getName(param1);
            if(_loc6_ == null)
            {
               Logger.error(null,param1 + "物品名称未配置");
            }
            _loc3_ = CoreLanguageDefine.GET_AWARD + param2 + CoreLanguageDefine.SPECIAL_CHARACTER_SPACE[0] + _loc6_;
            AlertManager.showSimpleItemAlarmFly(_loc6_,ClientConfig.getItemIcon(param1),{"num":param2});
         }
      }
      
      private static function addEquipt(param1:SingleEquipInfo) : void
      {
         ItemManager.addEquip(param1);
         var _loc2_:AlertInfo = new AlertInfo();
         _loc2_.str = CoreLanguageDefine.GET_AWARD + ItemXMLInfo.getName(param1.itemID);
         _loc2_.type = AlertType.ALARM;
         var _loc3_:Alert = new Alert(_loc2_);
         AlertManager.showSimpleItemAlarmFly(ItemXMLInfo.getName(param1.itemID),ClientConfig.getItemIcon(param1.itemID),{"num":1});
      }
      
      private static function reduceCostItemNum(param1:uint) : void
      {
         var _loc6_:CostInfo = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc2_:DailyActivityInfo = DailyActivityXMLInfo.getActivityById(param1);
         var _loc3_:Vector.<CostInfo> = _loc2_.costVect;
         var _loc4_:int = int(_loc3_.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = _loc3_[_loc5_];
            _loc7_ = _loc6_.id;
            _loc8_ = _loc6_.count;
            _loc9_ = _loc6_.type;
            if(_loc9_ == 1 || _loc9_ == 2)
            {
               if(ItemXMLInfo.getCatID(_loc7_) >= 1 && ItemXMLInfo.getCatID(_loc7_) <= 3)
               {
                  ItemManager.removeEquipByIdOnce(_loc7_);
               }
               else
               {
                  ItemManager.removeItem(_loc7_,_loc8_);
               }
            }
            else if(_loc9_ == 3)
            {
               if(_loc7_ == 1)
               {
                  MainManager.actorInfo.coins -= _loc8_;
               }
               else if(_loc7_ == 2)
               {
                  MainManager.actorInfo.exp -= _loc8_;
               }
               else if(_loc7_ == 3)
               {
                  MainManager.actorInfo.skillPoint -= _loc8_;
               }
               else if(_loc7_ == 4)
               {
                  MainManager.actorInfo.huntAward -= _loc8_;
               }
               else if(_loc7_ == 7)
               {
                  MainManager.actorInfo.honor -= _loc8_;
               }
            }
            _loc5_++;
         }
      }
   }
}

