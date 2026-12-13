package com.gfp.core.info.dailyActivity
{
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.config.xml.ActivityExchangeXMLInfo;
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.config.xml.SkillXMLInfo;
   import com.gfp.core.config.xml.VirtualXmlInfo;
   import com.gfp.core.events.UserItemEvent;
   import com.gfp.core.info.ActivityExchangeAwardInfo;
   import com.gfp.core.info.item.ItemNorInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.info.itemsUpgrade.ItemsLineInfo;
   import com.gfp.core.language.AppLanguageDefine;
   import com.gfp.core.manager.ActivityExchangeTimesManager;
   import com.gfp.core.manager.AlertManager;
   import com.gfp.core.manager.ExpeditionMedalManager;
   import com.gfp.core.manager.GodManager;
   import com.gfp.core.manager.ItemManager;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.MessageManager;
   import com.gfp.core.manager.RideManager;
   import com.gfp.core.manager.SummonManager;
   import com.gfp.core.ui.alert.TextAlert;
   import com.gfp.core.utils.Logger;
   import com.gfp.core.utils.TextFormatUtil;
   import com.gfp.core.utils.TimeUtil;
   import flash.utils.getDefinitionByName;
   
   public class ActivityExchangeAward
   {
      
      public static var isTowerRush:Boolean = false;
      
      public static var diamondID:Array = [1590509,1590510,1590514,1590515,1590519,1590520,1590524,1590525,1590529,1590530,1590534,1590535,1590539,1590540];
      
      public function ActivityExchangeAward()
      {
         super();
      }
      
      public static function addAward(param1:ActivityExchangeAwardInfo, param2:Function = null, param3:Boolean = true) : void
      {
         var _loc4_:uint = 0;
         var _loc5_:ItemsLineInfo = null;
         var _loc6_:* = undefined;
         if(param1.id == 4107)
         {
            if(param1.addVec.length > 0 && param1.addVec[0].id == "1300005")
            {
               _loc6_ = getDefinitionByName("com.gfp.app.fight.PveEntry");
               _loc6_.enterTollgate(458);
            }
         }
         _loc4_ = 0;
         while(_loc4_ < param1.delCnt)
         {
            _loc5_ = param1.delVec[_loc4_];
            delItem(_loc5_);
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < param1.addCnt)
         {
            _loc5_ = param1.addVec[_loc4_];
            addItems(_loc5_,param2,param3,_loc5_.isAddToBag);
            _loc4_++;
         }
      }
      
      public static function getAwardStr(param1:ActivityExchangeAwardInfo) : String
      {
         var _loc2_:uint = 0;
         var _loc3_:ItemsLineInfo = null;
         var _loc4_:String = "";
         _loc2_ = 0;
         while(_loc2_ < param1.addCnt)
         {
            _loc3_ = param1.addVec[_loc2_];
            _loc4_ += getAddItemStr(uint(_loc3_.id),_loc3_.count) + ",";
            _loc2_++;
         }
         return _loc4_.substr(0,_loc4_.length - 1);
      }
      
      public static function delItem(param1:ItemsLineInfo) : void
      {
         var _loc2_:int = 0;
         var _loc3_:uint = 0;
         var _loc4_:uint = 0;
         if(param1.type == 1)
         {
            if(ItemXMLInfo.isRideEquip(param1.count))
            {
               RideManager.removeRide(param1.count);
            }
            else
            {
               ItemManager.removeEquipByuniqueId(param1.count);
            }
         }
         else if(param1.type == 2)
         {
            ItemManager.removeItem(uint(param1.id),param1.count);
         }
         else if(param1.type == 6)
         {
            SummonManager.removeSummonByUniqueID(uint(param1.count));
         }
         else if(param1.type == 7)
         {
            _loc2_ = int(ActivityExchangeTimesManager.getTimes(uint(param1.id)));
            ActivityExchangeTimesManager.updateTimes(uint(param1.id),_loc2_ - param1.count);
         }
         else if(param1.type == 9)
         {
            getDefinitionByName("com.gfp.app.manager.JuDianManager")["removeGod"](int(param1.id));
            GodManager.instance.removeGodByType(int(param1.id));
         }
         else
         {
            _loc3_ = uint(param1.id);
            _loc4_ = param1.count;
            if(_loc3_ == 1)
            {
               MainManager.actorInfo.coins -= _loc4_;
               ItemManager.dispatcher.dispatchEvent(new UserItemEvent(UserItemEvent.ITEM_REMOVE,[1,_loc4_]));
            }
            else if(_loc3_ == 2)
            {
               MainManager.actorInfo.exp -= _loc4_;
            }
            else if(_loc3_ == 3)
            {
               MainManager.actorInfo.skillPoint -= _loc4_;
            }
            else if(_loc3_ == 4)
            {
               MainManager.actorInfo.huntAward -= _loc4_;
            }
            else if(_loc3_ == 7)
            {
               MainManager.actorInfo.honor -= _loc4_;
            }
            else if(_loc3_ == 101)
            {
               ExpeditionMedalManager.expeditionPoint -= _loc4_;
            }
            else if(_loc3_ == 102)
            {
               ExpeditionMedalManager.medalPoint -= _loc4_;
            }
         }
      }
      
      private static function addItems(param1:ItemsLineInfo, param2:Function, param3:Boolean, param4:Boolean = true) : void
      {
         var _loc5_:String = null;
         var _loc6_:SingleEquipInfo = null;
         var _loc7_:ItemNorInfo = null;
         var _loc8_:int = 0;
         if(param1.type == 1)
         {
            _loc6_ = new SingleEquipInfo();
            _loc6_.itemID = uint(param1.id);
            _loc6_.leftTime = param1.count;
            _loc6_.duration = int(ItemXMLInfo.getDuration(_loc6_.itemID)) * 50;
            _loc6_.level = ItemXMLInfo.getUserLevel(_loc6_.itemID);
            _loc7_ = ItemXMLInfo.getItemInfo(_loc6_.itemID);
            if(_loc7_.lifeTime != 0)
            {
               _loc6_.gotTimeInSecond = TimeUtil.getLoginTimeInSecond();
               _loc6_.endTimeInSecond = TimeUtil.getLoginTimeInSecond() + _loc7_.lifeTime * 86400;
            }
            addEquipt(_loc6_,param2,param3);
            if(ItemXMLInfo.isEquipt(_loc6_.itemID) && !ItemXMLInfo.isFashionEquip(_loc6_.itemID))
            {
               ItemManager.getEquiptDetail(_loc6_.leftTime);
            }
         }
         else if(param1.type == 8)
         {
            _loc5_ = SkillXMLInfo.getBaseBuffName(uint(param1.id));
            if(!_loc5_)
            {
               _loc5_ = SkillXMLInfo.getBuffName(uint(param1.id));
            }
            if(_loc5_)
            {
               TextAlert.show("您获得了" + _loc5_ + "," + SkillXMLInfo.getBaseBuffDesc(uint(param1.id)));
            }
         }
         else if(param1.type == 5)
         {
            _loc5_ = VirtualXmlInfo.getItemName(uint(param1.id));
            if(_loc5_)
            {
               TextAlert.show("恭喜获得" + param1.count + _loc5_);
            }
         }
         else if(param1.type == 7)
         {
            _loc5_ = ActivityExchangeXMLInfo.getActivityById(uint(param1.id)).name;
            if((Boolean(_loc5_)) && ActivityExchangeXMLInfo.getActivityById(uint(param1.id)).notShowAlert == false)
            {
               TextAlert.show("恭喜获得" + param1.count + _loc5_);
            }
            _loc8_ = int(ActivityExchangeTimesManager.getTimes(uint(param1.id)));
            ActivityExchangeTimesManager.updateTimes(uint(param1.id),_loc8_ + param1.count);
         }
         else
         {
            addItem(uint(param1.id),param1.count,param2,param3,param4);
         }
      }
      
      public static function addItem(param1:uint, param2:int, param3:Function, param4:Boolean, param5:Boolean = true) : void
      {
         var _loc6_:String = ItemXMLInfo.getName(param1);
         if(diamondID.indexOf(param1) != -1 && isTowerRush)
         {
            AlertManager.showDiamondBox(_loc6_,ClientConfig.getItemIcon(param1),{"num":param2},param3);
            return;
         }
         if(param2 == 0)
         {
            return;
         }
         var _loc7_:String = AppLanguageDefine.VOID;
         if(param1 == 1)
         {
            MainManager.actorInfo.coins += param2;
            _loc7_ = AppLanguageDefine.SPECIAL_CHARACTER_SPACE[0] + AppLanguageDefine.GET_AWARD_COLLECTION[0];
         }
         else if(param1 == 2 || param1 == 103)
         {
            MainManager.actorInfo.exp += param2;
            _loc7_ = AppLanguageDefine.SPECIAL_CHARACTER_SPACE[1] + AppLanguageDefine.GET_AWARD_COLLECTION[1];
         }
         else if(param1 == 3)
         {
            MainManager.actorInfo.skillPoint += param2;
            _loc7_ = AppLanguageDefine.SPECIAL_CHARACTER_SPACE[1] + (MainManager.actorInfo.isTurnBack ? "技能经验" : AppLanguageDefine.GET_AWARD_COLLECTION[2]);
         }
         else if(param1 == 4)
         {
            MainManager.actorInfo.huntAward += param2;
            _loc7_ = AppLanguageDefine.SPECIAL_CHARACTER_SPACE[1] + AppLanguageDefine.GET_AWARD_COLLECTION[3];
         }
         else if(param1 == 7)
         {
            MainManager.actorInfo.honor += param2;
            _loc7_ = AppLanguageDefine.SPECIAL_CHARACTER_SPACE[1] + AppLanguageDefine.GET_AWARD_COLLECTION[5];
         }
         else if(param1 == 9)
         {
            _loc7_ = AppLanguageDefine.SPECIAL_CHARACTER_SPACE[1] + AppLanguageDefine.GET_AWARD_COLLECTION[6];
         }
         else if(param1 == 10)
         {
            _loc7_ = AppLanguageDefine.SPECIAL_CHARACTER_SPACE[1] + AppLanguageDefine.GET_AWARD_COLLECTION[12];
         }
         else if(param1 == 11)
         {
            _loc7_ = AppLanguageDefine.SPECIAL_CHARACTER_SPACE[4] + AppLanguageDefine.GET_AWARD_COLLECTION[15];
         }
         else if(param1 == 12)
         {
            _loc7_ = "点活力值。";
         }
         else if(param1 == 13)
         {
            _loc7_ = "点师德值。";
         }
         else if(param1 == 14)
         {
            MainManager.actorInfo.silverCoin += param2;
            _loc7_ = "个银锭。";
         }
         else if(param1 == 101)
         {
            ExpeditionMedalManager.expeditionPoint += param2;
            _loc7_ = AppLanguageDefine.SPECIAL_CHARACTER_SPACE[1] + AppLanguageDefine.GET_AWARD_COLLECTION[16];
         }
         else if(param1 == 102)
         {
            ExpeditionMedalManager.medalPoint += param2;
            _loc7_ = AppLanguageDefine.SPECIAL_CHARACTER_SPACE[0] + AppLanguageDefine.GET_AWARD_COLLECTION[17];
         }
         else if(param1 >= 103 && param1 <= 106)
         {
            MainManager.actorInfo.exp += param2;
            _loc7_ = AppLanguageDefine.SPECIAL_CHARACTER_SPACE[1] + AppLanguageDefine.GET_AWARD_COLLECTION[1];
         }
         else
         {
            if(param1 == 108)
            {
               return;
            }
            if(param5)
            {
               ItemManager.addItem(param1,param2);
            }
         }
         if(param1 <= 102)
         {
            _loc7_ = AppLanguageDefine.GET_AWARD + param2 + _loc7_;
            if(param4)
            {
               if(param1 == 1)
               {
                  AlertManager.showSimpleItemAlarmFly(ItemXMLInfo.getName(param1),ClientConfig.getItemIcon(param1),{"num":param2},param3);
               }
               else if(param1 == 2)
               {
                  AlertManager.showSimpleItemAlarmFly(ItemXMLInfo.getName(2),ClientConfig.getItemIcon(2),{"num":param2},param3);
               }
               else if(param1 == 9)
               {
                  AlertManager.showSimpleItemAlarmFly(ItemXMLInfo.getName(8),ClientConfig.getItemIcon(8),{"num":param2},param3);
               }
               else if(param1 == 4)
               {
                  AlertManager.showSimpleItemAlarmFly(ItemXMLInfo.getName(param1),ClientConfig.getItemIcon(param1),{"num":param2});
               }
               else if(param1 != 13)
               {
                  if(param1 == 14)
                  {
                     AlertManager.showSimpleItemAlarmFly(ItemXMLInfo.getName(param1),ClientConfig.getItemIcon(param1),{"num":param2},param3);
                  }
                  else
                  {
                     AlertManager.showSimpleAlarm(_loc7_,param3);
                  }
               }
            }
            else
            {
               MessageManager.showSystemChatMsg(_loc7_);
               TextAlert.show(TextFormatUtil.getRedText(_loc7_));
            }
         }
         else
         {
            if(_loc6_ == null)
            {
               Logger.error(null,param1 + "物品名称未配置");
            }
            _loc7_ = AppLanguageDefine.GET_AWARD + param2 + AppLanguageDefine.SPECIAL_CHARACTER_SPACE[0] + _loc6_;
            if(param4)
            {
               AlertManager.showSimpleItemAlarmFly(_loc6_,ClientConfig.getItemIcon(param1),{"num":param2},param3);
            }
            else
            {
               MessageManager.showSystemChatMsg(_loc7_);
               TextAlert.show(TextFormatUtil.getRedText(_loc7_));
            }
         }
      }
      
      private static function addEquipt(param1:SingleEquipInfo, param2:Function, param3:Boolean) : void
      {
         var _loc5_:uint = 0;
         var _loc6_:int = 0;
         ItemManager.addEquip(param1);
         if(ItemXMLInfo.isRideEquip(param1.itemID))
         {
            _loc5_ = param1.itemID;
            _loc6_ = MainManager.loginTimeInSecond + _loc6_ * 86400;
            _loc6_ = int(ItemXMLInfo.getLifeTime(_loc5_));
            _loc6_ != 0 && (_loc6_);
            RideManager.addRide(_loc5_,_loc6_,param1.leftTime);
         }
         var _loc4_:String = AppLanguageDefine.GET_AWARD_SPACE + ItemXMLInfo.getName(param1.itemID);
         if(param3)
         {
            AlertManager.showSimpleItemAlarmFly(ItemXMLInfo.getName(param1.itemID),ClientConfig.getItemIcon(param1.itemID),{"num":1},param2);
         }
         else
         {
            MessageManager.showSystemChatMsg(_loc4_);
            TextAlert.show(TextFormatUtil.getRedText(_loc4_));
         }
      }
      
      private static function getAddItemStr(param1:uint, param2:int) : String
      {
         var _loc4_:String = null;
         var _loc3_:String = AppLanguageDefine.VOID;
         if(param1 == 1)
         {
            _loc3_ = AppLanguageDefine.SPECIAL_CHARACTER_SPACE[0] + AppLanguageDefine.GET_AWARD_COLLECTION[0];
         }
         else if(param1 == 2)
         {
            _loc3_ = AppLanguageDefine.SPECIAL_CHARACTER_SPACE[1] + AppLanguageDefine.GET_AWARD_COLLECTION[1];
         }
         else if(param1 == 3)
         {
            _loc3_ = AppLanguageDefine.SPECIAL_CHARACTER_SPACE[1] + AppLanguageDefine.GET_AWARD_COLLECTION[2];
         }
         else if(param1 == 4)
         {
            _loc3_ = AppLanguageDefine.SPECIAL_CHARACTER_SPACE[1] + AppLanguageDefine.GET_AWARD_COLLECTION[3];
         }
         else if(param1 == 5)
         {
            _loc3_ = AppLanguageDefine.SPECIAL_CHARACTER_SPACE[1] + AppLanguageDefine.GET_AWARD_COLLECTION[4];
         }
         else if(param1 == 7)
         {
            _loc3_ = AppLanguageDefine.SPECIAL_CHARACTER_SPACE[1] + AppLanguageDefine.GET_AWARD_COLLECTION[5];
         }
         else if(param1 == 9)
         {
            _loc3_ = AppLanguageDefine.SPECIAL_CHARACTER_SPACE[1] + AppLanguageDefine.GET_AWARD_COLLECTION[6];
         }
         else if(param1 == 10)
         {
            _loc3_ = AppLanguageDefine.SPECIAL_CHARACTER_SPACE[1] + AppLanguageDefine.GET_AWARD_COLLECTION[12];
         }
         else if(param1 == 11)
         {
            _loc3_ = AppLanguageDefine.SPECIAL_CHARACTER_SPACE[4] + AppLanguageDefine.GET_AWARD_COLLECTION[15];
         }
         else
         {
            _loc4_ = ItemXMLInfo.getName(param1);
            if(_loc4_ == null)
            {
               Logger.error(null,param1 + "物品名称未配置");
            }
            _loc3_ = param2 + AppLanguageDefine.SPECIAL_CHARACTER_SPACE[0] + _loc4_;
         }
         if(param1 <= 11)
         {
            _loc3_ = param2 + _loc3_;
         }
         return _loc3_;
      }
   }
}

