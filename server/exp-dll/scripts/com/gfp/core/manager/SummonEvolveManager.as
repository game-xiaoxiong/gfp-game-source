package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.config.xml.SummonXMLInfo;
   import com.gfp.core.info.SummonInfo;
   import com.gfp.core.language.ModuleLanguageDefine;
   import com.gfp.core.net.SocketConnection;
   import com.gfp.core.ui.alert.TextAlert;
   import com.gfp.core.utils.SummonStateType;
   import flash.utils.ByteArray;
   import org.taomee.net.SocketEvent;
   
   public class SummonEvolveManager
   {
      
      private static var _jinJieCallBack:Function;
      
      private static var _jinJieSummonInfo:SummonInfo;
      
      public function SummonEvolveManager()
      {
         super();
      }
      
      public static function isCurrentSummonEvolveAble() : Boolean
      {
         var _loc1_:SummonInfo = SummonManager.getActorSummonInfo().currentSummonInfo;
         if(!_loc1_)
         {
            return false;
         }
         return isSummonEvolveAble(_loc1_);
      }
      
      public static function isSummonEvolveAble(param1:SummonInfo) : Boolean
      {
         if(!param1)
         {
            return false;
         }
         if(SummonXMLInfo.isOver(param1.roleID))
         {
            return false;
         }
         if(param1.lv >= SummonXMLInfo.getEvolveLv(param1.roleID) && param1.roleID % 5 >= 2)
         {
            return true;
         }
         if(MainManager.actorInfo.isVip && param1.lv >= SummonXMLInfo.getEvolveLv(param1.roleID) && param1.roleID % 5 == 0)
         {
            return true;
         }
         return false;
      }
      
      public static function getCurrentSummonEvolveMsg() : String
      {
         return ModuleLanguageDefine.SUMMON_LEVELUP_MSG;
      }
      
      public static function jinJieSummon(param1:SummonInfo, param2:Function, param3:int = 0, param4:int = 0, param5:int = 0) : void
      {
         if(checkJinHuaAlert(param1))
         {
            return;
         }
         _jinJieCallBack = param2;
         _jinJieSummonInfo = param1;
         SocketConnection.addCmdListener(CommandID.SUMMON_POWERUP,onBackResultHandler);
         SocketConnection.send(CommandID.SUMMON_POWERUP,param1.uniqueID,param3,param4,param5);
      }
      
      public static function checkJinHuaAlert(param1:SummonInfo) : Boolean
      {
         var _loc2_:String = getJinHuaErrorMessage(param1);
         if(_loc2_)
         {
            AlertManager.showSimpleAlarm(_loc2_);
            return true;
         }
         return false;
      }
      
      public static function getJinHuaErrorMessage(param1:SummonInfo) : String
      {
         var _loc2_:String = null;
         var _loc3_:String = SummonXMLInfo.getName(param1.roleID);
         var _loc4_:SummonInfo = SummonManager.getActorSummonInfo().currentSummonInfo;
         if(_loc4_ != null && param1.uniqueID == _loc4_.uniqueID)
         {
            return "小侠士，该" + _loc3_ + "正在出战中，不能进化哦！";
         }
         _loc4_ = SummonManager.getActorSummonInfo().selectedSummonInfo;
         if(_loc4_ != null && param1.uniqueID == _loc4_.uniqueID)
         {
            return "小侠士，该" + _loc3_ + "在待出战状态，不能进化哦！";
         }
         if(Boolean(param1) && param1.state == SummonStateType.STATE_ON_HOOK)
         {
            return "小侠士，该" + _loc3_ + "正在修炼中，不能进化哦！";
         }
         if(Boolean(param1) && Boolean(param1.equips) && param1.equips.length > 0)
         {
            return "解锁" + _loc3_ + "该能力需要令其清心寡欲（取下仙兽装备）！";
         }
         return _loc2_;
      }
      
      private static function onBackResultHandler(param1:SocketEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         SocketConnection.removeCmdListener(CommandID.SUMMON_POWERUP,onBackResultHandler);
         var _loc5_:ByteArray = param1.data as ByteArray;
         _loc5_.position = 0;
         var _loc6_:uint = _loc5_.readUnsignedByte();
         MainManager.actorInfo.coins = _loc5_.readUnsignedInt();
         var _loc7_:uint = _loc5_.readUnsignedInt();
         _loc2_ = 0;
         while(_loc2_ < _loc7_)
         {
            _loc3_ = int(_loc5_.readUnsignedInt());
            _loc4_ = int(_loc5_.readUnsignedInt());
            ItemManager.removeItem(_loc3_,_loc4_);
            _loc2_++;
         }
         var _loc8_:uint = _loc5_.readUnsignedInt();
         _loc2_ = 0;
         while(_loc2_ < _loc8_)
         {
            _loc3_ = int(_loc5_.readUnsignedInt());
            SummonManager.removeSummonByUniqueID(_loc3_);
            _loc2_++;
         }
         var _loc9_:uint = _loc5_.readUnsignedInt();
         var _loc10_:Array = [];
         _loc2_ = 0;
         while(_loc2_ < _loc9_)
         {
            _loc10_.push(getSummon(_loc5_));
            _loc2_++;
         }
         if(_jinJieCallBack != null)
         {
            _jinJieCallBack(_jinJieSummonInfo,_loc10_);
         }
         _jinJieSummonInfo = null;
         _jinJieCallBack = null;
      }
      
      private static function getSummon(param1:ByteArray) : SummonInfo
      {
         var _loc2_:ByteArray = param1;
         var _loc3_:SummonInfo = new SummonInfo();
         _loc3_.readForBorn(_loc2_);
         var _loc4_:String = SummonXMLInfo.getName(_loc3_.roleID);
         if(_loc3_.succFlg == true)
         {
            if(SummonManager.isSummonBagMax())
            {
               if(!SummonManager.isSummonStorageMax())
               {
                  TextAlert.show("小侠士你的灵兽栏已满，孵化灵兽已被放入灵兽仓库！");
               }
            }
            SummonManager.addSummonForBorn(_loc3_);
            if(_loc3_.deleteID != 0)
            {
               if(SummonManager.getActorSummonInfo().currentSummonInfo == null)
               {
                  SummonManager.getActorSummonInfo().changeSelected(_loc3_.uniqueID);
               }
               else if(SummonManager.getActorSummonInfo().currentSummonInfo.uniqueID == _loc3_.deleteID)
               {
                  SummonManager.getActorSummonInfo().changeSelected(_loc3_.uniqueID);
               }
               SummonManager.removeSummonByUniqueID(_loc3_.deleteID);
            }
            MainManager.actorModel.updateSummonView();
         }
         return _loc3_;
      }
   }
}

