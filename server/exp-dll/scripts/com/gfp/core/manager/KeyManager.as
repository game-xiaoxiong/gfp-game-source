package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.action.keyboard.KeySkillProcess;
   import com.gfp.core.config.xml.KeyCodeXMLInfo;
   import com.gfp.core.events.TaskActionEvent;
   import com.gfp.core.events.UserEvent;
   import com.gfp.core.info.KeyInfo;
   import com.gfp.core.info.MulitKeyInfo;
   import com.gfp.core.info.fight.SkillInfo;
   import com.gfp.core.language.CoreLanguageDefine;
   import com.gfp.core.net.SocketConnection;
   import com.gfp.core.utils.KeyCodeType;
   import com.gfp.core.utils.StringConstants;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.utils.ByteArray;
   import org.taomee.ds.HashMap;
   import org.taomee.net.SocketEvent;
   
   public class KeyManager
   {
      
      private static var _isShowTips:Boolean;
      
      public static const ENTER_PRESS:String = "enter_press";
      
      public static const QUICK_KEY_CHANGE:String = "quick_key_change";
      
      public static const skillQuickKeys:Vector.<uint> = Vector.<uint>([10,28,13,26,32,30,23,27]);
      
      public static const itemQuickKeys:Vector.<uint> = Vector.<uint>([41,42,43,44]);
      
      public static const catchSummonKeys:Vector.<uint> = Vector.<uint>([46,47,48]);
      
      public static const catchSummonSkill:Vector.<uint> = Vector.<uint>([49]);
      
      public static const catchSummonRaceSkill:Vector.<uint> = Vector.<uint>([50,51,52]);
      
      public static const catchSummonItems:Vector.<uint> = Vector.<uint>([1702000,1702001,1702002]);
      
      private static const LIYA_REPLACE_SKILLS:Array = [[800702,800703,800704,800705,800802,800803,800804,800805,800816,800902,800903,800904,800905,801002,801003,801004,801005],[800706,800707,800708,800709,800806,800807,800808,800809,800816,800906,800907,800908,800909,801006,801007,801008,801009]];
      
      private static var _singleHash:HashMap = new HashMap();
      
      private static var _mixHash:HashMap = new HashMap();
      
      private static var _orderHash:HashMap = new HashMap();
      
      private static var _isItemQuickAutoAddable:Boolean = true;
      
      private static var _evtDispatcher:EventDispatcher = new EventDispatcher();
      
      public function KeyManager()
      {
         super();
      }
      
      public static function reset() : void
      {
         _singleHash = KeyCodeXMLInfo.cloneSingleHash();
         _mixHash = KeyCodeXMLInfo.cloneMixHash();
         _orderHash = KeyCodeXMLInfo.cloneOrderHash();
      }
      
      public static function getSingleInfo(param1:uint) : KeyInfo
      {
         var _loc2_:KeyInfo = _singleHash.getValue(param1);
         if(_loc2_)
         {
            return _loc2_;
         }
         return null;
      }
      
      public static function getMixInfo(param1:Vector.<uint>) : MulitKeyInfo
      {
         var _loc3_:KeyInfo = null;
         var _loc4_:uint = 0;
         var _loc2_:Vector.<uint> = new Vector.<uint>();
         for each(_loc4_ in param1)
         {
            _loc3_ = _singleHash.getValue(_loc4_);
            if(_loc3_)
            {
               _loc2_.push(_loc3_.funcID);
            }
         }
         _loc2_.sort(Array.NUMERIC);
         return _mixHash.getValue(_loc2_.join(StringConstants.SIGN));
      }
      
      public static function getOrderInfo(param1:Vector.<uint>) : MulitKeyInfo
      {
         var _loc3_:KeyInfo = null;
         var _loc4_:uint = 0;
         var _loc2_:Vector.<uint> = new Vector.<uint>();
         for each(_loc4_ in param1)
         {
            _loc3_ = _singleHash.getValue(_loc4_);
            if(_loc3_)
            {
               _loc2_.push(_loc3_.funcID);
            }
         }
         return _orderHash.getValue(_loc2_.join(StringConstants.SIGN));
      }
      
      public static function setSingleKey(param1:uint, param2:KeyInfo) : void
      {
         if(KeyCodeXMLInfo.isLegal(param1))
         {
            _singleHash.add(param1,param2.clone());
         }
      }
      
      public static function getSkillKeys() : Vector.<KeyInfo>
      {
         var _loc2_:int = 0;
         var _loc3_:KeyInfo = null;
         var _loc1_:Vector.<KeyInfo> = new Vector.<KeyInfo>();
         for each(_loc2_ in KeyManager.skillQuickKeys)
         {
            _loc3_ = KeyManager.getSingleInfoForFuncID(_loc2_);
            _loc1_.push(_loc3_);
         }
         return _loc1_;
      }
      
      public static function getSkillIds() : Array
      {
         var _loc3_:KeyInfo = null;
         var _loc1_:Vector.<KeyInfo> = getSkillKeys();
         var _loc2_:Array = [];
         for each(_loc3_ in _loc1_)
         {
            _loc2_.push(_loc3_.dataID);
         }
         return _loc2_;
      }
      
      public static function getSingleInfoForFuncID(param1:uint) : KeyInfo
      {
         var info:KeyInfo = null;
         var funcID:uint = param1;
         _singleHash.some(function(param1:uint, param2:KeyInfo):Boolean
         {
            if(param2.funcID == funcID)
            {
               info = param2;
               return true;
            }
            return false;
         });
         return info;
      }
      
      public static function getMixInfoForFuncID(param1:String) : MulitKeyInfo
      {
         var info:MulitKeyInfo = null;
         var funcID:String = param1;
         _mixHash.some(function(param1:uint, param2:MulitKeyInfo):Boolean
         {
            if(param2.funcID == funcID)
            {
               info = param2;
               return true;
            }
            return false;
         });
         return info;
      }
      
      public static function getOrderInfoForFuncID(param1:String) : MulitKeyInfo
      {
         var info:MulitKeyInfo = null;
         var funcID:String = param1;
         _orderHash.some(function(param1:uint, param2:MulitKeyInfo):Boolean
         {
            if(param2.funcID == funcID)
            {
               info = param2;
               return true;
            }
            return false;
         });
         return info;
      }
      
      public static function setSkillQuickKeys(param1:Array, param2:Boolean = true) : void
      {
         var data:ByteArray = null;
         var dataID:int = 0;
         var index:int = 0;
         var infos:Array = param1;
         var isShowTips:Boolean = param2;
         _isShowTips = isShowTips;
         data = new ByteArray();
         data.writeUnsignedInt(infos.length);
         infos.forEach(function(param1:KeyInfo, param2:int, param3:Array):void
         {
            dataID = param1.dataID;
            param2 = int(LIYA_REPLACE_SKILLS[1].indexOf(dataID));
            if(param2 != -1)
            {
               dataID = LIYA_REPLACE_SKILLS[0][param2];
            }
            data.writeUnsignedInt(dataID);
            data.writeUnsignedInt(param1.funcID);
         });
         SocketConnection.addCmdListener(CommandID.SKILL_QUICK,onQuickSkill);
         SocketConnection.send(CommandID.SKILL_QUICK,data);
      }
      
      private static function onQuickSkill(param1:SocketEvent) : void
      {
         var _loc6_:KeyInfo = null;
         SocketConnection.removeCmdListener(CommandID.SKILL_QUICK,onQuickSkill);
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         var _loc4_:Vector.<KeyInfo> = new Vector.<KeyInfo>(_loc3_,true);
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_)
         {
            _loc6_ = new KeyInfo(_loc2_);
            _loc4_[_loc5_] = _loc6_;
            _loc5_++;
         }
         MainManager.actorInfo.skills = _loc4_.concat();
         upDateSkillQuickKeys(_loc4_);
         if(_isShowTips)
         {
            AlertManager.showSimpleAlarm(CoreLanguageDefine.SET_KEY_COMPLETE);
         }
         TasksManager.dispatchActionEvent(TaskActionEvent.TASK_SIMPLEACTION,"SkillBiding");
         KeySkillProcess.liyaChangeSkillState = 0;
      }
      
      public static function upDateSkillQuickKeys(param1:Vector.<KeyInfo>) : void
      {
         var _loc2_:KeyInfo = null;
         var _loc3_:uint = 0;
         var _loc4_:KeyInfo = null;
         if(param1 == null)
         {
            return;
         }
         for each(_loc3_ in skillQuickKeys)
         {
            _loc2_ = getSingleInfoForFuncID(_loc3_);
            if(_loc2_)
            {
               _loc2_.clear();
            }
         }
         for each(_loc4_ in param1)
         {
            if(_loc4_.dataID > 0)
            {
               _loc2_ = getSingleInfoForFuncID(_loc4_.funcID);
               if(_loc2_)
               {
                  _loc2_.dataID = _loc4_.dataID;
                  _loc2_.lv = _loc4_.lv;
                  _loc2_.type = KeyCodeType.SKILL;
               }
            }
         }
         dispatchEvent(QUICK_KEY_CHANGE);
      }
      
      public static function setItemQuickKeys(param1:Array) : void
      {
         var _loc4_:KeyInfo = null;
         var _loc2_:ByteArray = new ByteArray();
         var _loc3_:int = 0;
         while(_loc3_ < 4)
         {
            _loc4_ = param1[_loc3_];
            if(_loc4_)
            {
               _loc2_.writeUnsignedInt(_loc4_.funcID);
               _loc2_.writeUnsignedInt(_loc4_.dataID);
            }
            else
            {
               _loc2_.writeUnsignedInt(0);
               _loc2_.writeUnsignedInt(0);
            }
            _loc3_++;
         }
         SocketConnection.addCmdListener(CommandID.ITEM_QUICK,onItemQuick);
         SocketConnection.send(CommandID.ITEM_QUICK,_loc2_);
      }
      
      private static function onItemQuick(param1:SocketEvent) : void
      {
         var _loc5_:KeyInfo = null;
         SocketConnection.removeCmdListener(CommandID.ITEM_QUICK,onItemQuick);
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:Vector.<KeyInfo> = new Vector.<KeyInfo>(4,true);
         var _loc4_:int = 0;
         while(_loc4_ < 4)
         {
            _loc5_ = new KeyInfo();
            _loc5_.setItem(_loc2_);
            _loc3_[_loc4_] = _loc5_;
            _loc4_++;
         }
         MainManager.actorInfo.items = _loc3_.concat();
         upDateItemQuickKeys(_loc3_);
      }
      
      public static function upDateItemQuickKeys(param1:Vector.<KeyInfo>, param2:Boolean = false) : void
      {
         var _loc3_:KeyInfo = null;
         var _loc4_:uint = 0;
         var _loc5_:KeyInfo = null;
         for each(_loc4_ in itemQuickKeys)
         {
            _loc3_ = getSingleInfoForFuncID(_loc4_);
            if(_loc3_)
            {
               _loc3_.clear();
            }
         }
         for each(_loc5_ in param1)
         {
            if(itemQuickKeys.indexOf(_loc5_.funcID) != -1 && _loc5_.dataID > 0)
            {
               _loc3_ = getSingleInfoForFuncID(_loc5_.funcID);
               if(_loc3_)
               {
                  _loc3_.dataID = _loc5_.dataID;
                  _loc3_.lv = _loc5_.lv;
                  _loc3_.isVisual = _loc5_.isVisual;
                  if(!param2)
                  {
                     _loc3_.type = KeyCodeType.ITEM;
                  }
                  else
                  {
                     _loc3_.type = _loc5_.type;
                  }
               }
            }
         }
         dispatchEvent(QUICK_KEY_CHANGE);
      }
      
      public static function setItemQuickAutoAddable(param1:Boolean) : void
      {
         _isItemQuickAutoAddable = param1;
      }
      
      public static function autoAddItemQuick(param1:uint, param2:uint) : void
      {
         var _loc3_:KeyInfo = null;
         var _loc4_:uint = 0;
         var _loc6_:ByteArray = null;
         if(!_isItemQuickAutoAddable)
         {
            return;
         }
         var _loc5_:Boolean = false;
         for each(_loc4_ in itemQuickKeys)
         {
            _loc3_ = getSingleInfoForFuncID(_loc4_);
            if(_loc3_)
            {
               if(_loc3_.dataID == param1)
               {
                  return;
               }
            }
         }
         for each(_loc4_ in itemQuickKeys)
         {
            _loc3_ = getSingleInfoForFuncID(_loc4_);
            if(_loc3_)
            {
               if(_loc3_.dataID == 0)
               {
                  _loc5_ = true;
                  _loc3_.dataID = param1;
                  _loc3_.funcID = _loc4_;
                  _loc3_.lv = param2;
                  _loc3_.type = KeyCodeType.ITEM;
                  MainManager.actorModel.dispatchEvent(new UserEvent(UserEvent.ADD_ITEM_QUICK,_loc3_));
                  break;
               }
            }
         }
         if(_loc5_)
         {
            _loc6_ = new ByteArray();
            for each(_loc4_ in itemQuickKeys)
            {
               _loc3_ = getSingleInfoForFuncID(_loc4_);
               if(_loc3_)
               {
                  _loc6_.writeUnsignedInt(_loc3_.funcID);
                  _loc6_.writeUnsignedInt(_loc3_.dataID);
               }
               else
               {
                  _loc6_.writeUnsignedInt(0);
                  _loc6_.writeUnsignedInt(0);
               }
            }
            SocketConnection.send(CommandID.ITEM_QUICK,_loc6_);
         }
      }
      
      public static function updateSkillKeyInfo(param1:SkillInfo) : void
      {
         var _loc3_:KeyInfo = null;
         var _loc2_:Array = _singleHash.getValues();
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_.type == KeyCodeType.SKILL && _loc3_.dataID == param1.id)
            {
               _loc3_.lv = param1.lv;
            }
         }
      }
      
      public static function getCatchSummonSkill() : void
      {
         if(TasksManager.isCompleted(1874))
         {
            _singleHash.some(function(param1:int, param2:KeyInfo):Boolean
            {
               if(param2.funcID == catchSummonSkill[0])
               {
                  param2.dataID = 4051000;
                  param2.type = KeyCodeType.SKILL;
                  param2.lv = 1;
                  return true;
               }
               return false;
            });
         }
      }
      
      private static function dispatchEvent(param1:String) : void
      {
         _evtDispatcher.dispatchEvent(new Event(param1));
      }
      
      public static function addEventListener(param1:String, param2:Function) : void
      {
         _evtDispatcher.addEventListener(param1,param2);
      }
      
      public static function removeEventListener(param1:String, param2:Function) : void
      {
         _evtDispatcher.removeEventListener(param1,param2);
      }
      
      public static function enterPress() : void
      {
         _evtDispatcher.dispatchEvent(new Event(ENTER_PRESS));
      }
   }
}

