package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.config.xml.ActivityExchangeXMLInfo;
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.events.ExchangeEvent;
   import com.gfp.core.info.ActivityExchangeAwardInfo;
   import com.gfp.core.info.dailyActivity.ActivityExchangeAward;
   import com.gfp.core.info.dailyActivity.ActivityExchangeInfo;
   import com.gfp.core.info.dailyActivity.CostInfo;
   import com.gfp.core.info.dailyActivity.NeedInfo;
   import com.gfp.core.info.dailyActivity.RewardInfo;
   import com.gfp.core.language.AppLanguageDefine;
   import com.gfp.core.net.SocketConnection;
   import com.gfp.core.utils.WallowUtil;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import org.taomee.net.SocketEvent;
   
   public class ActivityExchangeCommander
   {
      
      private static var _instance:ActivityExchangeCommander;
      
      private static var _ed:EventDispatcher;
      
      private static var _addAward:Boolean = true;
      
      private var _shieldIDArray:Array;
      
      public function ActivityExchangeCommander()
      {
         super();
         this._shieldIDArray = new Array();
         SocketConnection.addCmdListener(CommandID.ACTIVITY_EXCHANGE,this.onExchangeActivity);
      }
      
      public static function get instance() : ActivityExchangeCommander
      {
         if(!_instance)
         {
            _instance = new ActivityExchangeCommander();
         }
         return _instance;
      }
      
      public static function set addAward(param1:Boolean) : void
      {
         _addAward = param1;
      }
      
      public static function exchange(param1:uint, param2:uint = 0, param3:uint = 0, param4:* = null) : void
      {
         if([12720,12721].indexOf(param1) != -1 && !checkTaskCanDo(param1))
         {
            AlertManager.showSimpleAlarm("小侠士，你需要完成上一个任务");
         }
         else
         {
            instance.exchangeActivity(param1,param2,param3,param4);
         }
      }
      
      private static function checkTaskCanDo(param1:uint) : Boolean
      {
         var _loc2_:ActivityExchangeInfo = ActivityExchangeXMLInfo.getActivityById(param1);
         if(_loc2_.needVect)
         {
            return TasksManager.isCompleted(_loc2_.needVect[0].typeID);
         }
         return false;
      }
      
      public static function checkExchangeCostIsEnough(param1:uint, param2:Boolean = true) : Boolean
      {
         var _loc7_:NeedInfo = null;
         var _loc8_:CostInfo = null;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:uint = 0;
         var _loc14_:uint = 0;
         var _loc15_:uint = 0;
         var _loc3_:ActivityExchangeInfo = ActivityExchangeXMLInfo.getActivityById(param1);
         if(_loc3_ == null)
         {
            return false;
         }
         var _loc4_:Vector.<NeedInfo> = _loc3_.needVect;
         var _loc5_:Vector.<CostInfo> = _loc3_.costVect;
         var _loc6_:String = "";
         for each(_loc7_ in _loc4_)
         {
            _loc9_ = _loc7_.type;
            _loc10_ = _loc7_.typeID;
            _loc11_ = _loc7_.count;
            if(_loc9_ == 3)
            {
               if(_loc10_ == 1)
               {
                  if(GloryManager.point < _loc11_)
                  {
                     _loc6_ = "小侠士你的声望点不足，当前声望点为<font color=\'#ff0000\'>" + GloryManager.point + "</font>点，你需要<font color=\'#ff0000\'>" + _loc11_ + "声望点</font>才能兑换。";
                     exchangeAlert(_loc6_,param2);
                     return false;
                  }
               }
               if(_loc10_ == 2)
               {
                  if(ExpeditionMedalManager.expeditionPoint < _loc11_)
                  {
                     _loc6_ = "小侠士你的远征军荣耀不足，当远征军荣耀点为<font color=\'#ff0000\'>" + ExpeditionMedalManager.expeditionPoint + "</font>点，你需要<font color=\'#ff0000\'>" + _loc11_ + "远征军荣耀点</font>才能兑换。";
                     exchangeAlert(_loc6_,param2);
                     return false;
                  }
               }
            }
            else if(_loc9_ == 6)
            {
               _loc12_ = int(ActivityExchangeTimesManager.getTimes(_loc10_));
               if(_loc12_ < _loc11_)
               {
                  _loc6_ = "小侠士，你的条件还不满足！";
                  exchangeAlert(_loc6_,param2);
                  return false;
               }
            }
         }
         for each(_loc8_ in _loc5_)
         {
            if(!(_loc8_.roleType != 0 && _loc8_.roleType != MainManager.roleType))
            {
               _loc13_ = uint(_loc8_.id);
               _loc14_ = uint(_loc8_.count);
               _loc15_ = uint(_loc8_.type);
               if(_loc15_ == 1)
               {
                  if(ItemXMLInfo.getRideID(_loc13_) > 0)
                  {
                     if(RideManager.getRide(_loc13_) == null)
                     {
                        _loc6_ = "小侠士你的坐骑不足，你需要<font color=\'#ff0000\'>" + ItemXMLInfo.getName(_loc13_) + " * " + _loc14_ + "</font>才能兑换。";
                        exchangeAlert(_loc6_,param2);
                        return false;
                     }
                  }
                  else if(!ItemManager.hasEquip(_loc13_))
                  {
                     _loc6_ = "小侠士你的物品不足，你需要<font color=\'#ff0000\'>" + ItemXMLInfo.getName(_loc13_) + " * " + _loc14_ + "</font>才能兑换。";
                     exchangeAlert(_loc6_,param2);
                     return false;
                  }
               }
               else if(_loc15_ == 2)
               {
                  if(ItemManager.getItemCount(_loc13_) < _loc14_)
                  {
                     _loc6_ = "小侠士你的物品不足，你需要<font color=\'#ff0000\'>" + ItemXMLInfo.getName(_loc13_) + " * " + _loc14_ + "</font>才能兑换。";
                     exchangeAlert(_loc6_,param2);
                     return false;
                  }
               }
               else if(_loc15_ == 3)
               {
                  if(_loc13_ == 1)
                  {
                     if(MainManager.actorInfo.coins < _loc14_)
                     {
                        _loc6_ = "小侠士你的功夫豆不足，你需要<font color=\'#ff0000\'>" + _loc14_ + "功夫豆</font>才能兑换。";
                        exchangeAlert(_loc6_,param2);
                        return false;
                     }
                  }
                  else if(_loc13_ == 2)
                  {
                     if(MainManager.actorInfo.exp < _loc14_)
                     {
                        _loc6_ = "小侠士你的经验不足，你需要<font color=\'#ff0000\'>" + _loc14_ + "点经验</font>才能兑换。";
                        exchangeAlert(_loc6_,param2);
                        return false;
                     }
                  }
                  else if(_loc13_ == 3)
                  {
                     if(MainManager.actorInfo.skillPoint < _loc14_)
                     {
                        _loc6_ = "小侠士你的技能点不足，你需要<font color=\'#ff0000\'>" + _loc14_ + "技能点</font>才能兑换。";
                        exchangeAlert(_loc6_,param2);
                        return false;
                     }
                  }
                  else if(_loc13_ == 4)
                  {
                     if(MainManager.actorInfo.huntAward < _loc14_)
                     {
                        _loc6_ = "小侠士你的伏魔点不足，你需要<font color=\'#ff0000\'>" + _loc14_ + "伏魔点</font>才能兑换。";
                        exchangeAlert(_loc6_,param2);
                        return false;
                     }
                  }
                  else if(_loc13_ == 7)
                  {
                     if(MainManager.actorInfo.honor < _loc14_)
                     {
                        _loc6_ = "小侠士你的武斗点不足，你需要<font color=\'#ff0000\'>" + _loc14_ + "武斗点</font>才能兑换。";
                        exchangeAlert(_loc6_,param2);
                        return false;
                     }
                  }
                  else if(_loc13_ == 102)
                  {
                     if(ExpeditionMedalManager.medalPoint < _loc14_)
                     {
                        _loc6_ = "小侠士你的勇气勋章不足，你需要<font color=\'#ff0000\'>" + _loc14_ + "勇气勋章</font>才能兑换。";
                        exchangeAlert(_loc6_,param2);
                        return false;
                     }
                  }
                  else if(_loc13_ == 14)
                  {
                     if(MainManager.actorInfo.silverCoin < _loc14_)
                     {
                        _loc6_ = "小侠士你的银锭数量不足，你需要<font color=\'#ff0000\'>" + _loc14_ + "个银锭</font>才能兑换。";
                        exchangeAlert(_loc6_,param2);
                        return false;
                     }
                  }
               }
            }
         }
         return true;
      }
      
      private static function exchangeAlert(param1:String = "", param2:Boolean = true) : void
      {
         if(!param2)
         {
            return;
         }
         AlertManager.showSimpleAlarm(param1);
      }
      
      private static function getED() : EventDispatcher
      {
         if(_ed == null)
         {
            _ed = new EventDispatcher();
         }
         return _ed;
      }
      
      public static function dispatchEvent(param1:Event) : void
      {
         getED().dispatchEvent(param1);
      }
      
      public static function addEventListener(param1:String, param2:Function, param3:int = 0) : void
      {
         getED().addEventListener(param1,param2,false,param3);
      }
      
      public static function removeEventListener(param1:String, param2:Function) : void
      {
         getED().removeEventListener(param1,param2);
      }
      
      public function closeID(param1:uint) : void
      {
         if(this._shieldIDArray.indexOf(param1) == -1)
         {
            this._shieldIDArray.push(param1);
         }
      }
      
      public function unCloseID(param1:uint) : void
      {
         var _loc2_:int = this._shieldIDArray.indexOf(param1);
         if(_loc2_ != -1)
         {
            this._shieldIDArray.splice(_loc2_,1);
         }
      }
      
      public function exchangeActivity(param1:uint, param2:uint = 0, param3:uint = 0, param4:* = null) : void
      {
         if(WallowUtil.isWallow())
         {
            WallowUtil.showWallowMsg(AppLanguageDefine.WALLOW_MSG_ARR[18]);
            return;
         }
         if(checkExchangeCostIsEnough(param1,true))
         {
            if(!(param4 is Function) && Boolean(param4))
            {
               SocketConnection.send(CommandID.ACTIVITY_EXCHANGE,param1,param2,param3,param4);
            }
            else
            {
               SocketConnection.send(CommandID.ACTIVITY_EXCHANGE,param1,param2,param3);
            }
         }
         else if(param4 != null && param4 is Function)
         {
            if(param4.length == 0)
            {
               param4();
            }
            else
            {
               param4(param1);
            }
         }
      }
      
      private function onExchangeActivity(param1:SocketEvent) : void
      {
         var _loc3_:ActivityExchangeInfo = null;
         var _loc4_:Vector.<RewardInfo> = null;
         var _loc2_:ActivityExchangeAwardInfo = param1.data as ActivityExchangeAwardInfo;
         if(this._shieldIDArray.indexOf(_loc2_.id) == -1 && _addAward)
         {
            ActivityExchangeAward.addAward(_loc2_);
         }
         if(_loc2_.addVec.length > 0)
         {
         }
         ActivityExchangeTimesManager.updataTimesByOnce(_loc2_.id);
         if([12719,12720,12721].indexOf(_loc2_.id) != -1)
         {
            _loc3_ = ActivityExchangeXMLInfo.getActivityById(_loc2_.id);
            if(_loc3_ == null)
            {
               return;
            }
            _loc4_ = _loc3_.rewardVect;
            TasksManager.setTaskStatus(_loc4_[1].id,3);
         }
         dispatchEvent(new ExchangeEvent(ExchangeEvent.EXCHANGE_COMPLETE,_loc2_));
      }
   }
}

