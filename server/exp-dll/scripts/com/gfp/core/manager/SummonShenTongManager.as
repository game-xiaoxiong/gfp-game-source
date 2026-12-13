package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.config.xml.GodGuardXMLInfo;
   import com.gfp.core.config.xml.SkillXMLInfo;
   import com.gfp.core.controller.KeyController;
   import com.gfp.core.events.ParamsEvent;
   import com.gfp.core.info.KeyInfo;
   import com.gfp.core.info.SummonShenTongInfo;
   import com.gfp.core.info.SummonShenTongStepInfo;
   import com.gfp.core.net.SocketConnection;
   import com.gfp.core.utils.ActivityType;
   import flash.utils.ByteArray;
   import org.taomee.net.SocketEvent;
   
   public class SummonShenTongManager
   {
      
      private static var _dataCallBack:Function;
      
      private static var _data:Vector.<SummonShenTongInfo> = new Vector.<SummonShenTongInfo>();
      
      setup();
      
      public function SummonShenTongManager()
      {
         super();
      }
      
      public static function getDataAsy(param1:Function) : void
      {
         _dataCallBack = param1;
         SocketConnection.addCmdListener(CommandID.GET_SUMMON_SHEN_TONG_DATA,onDataBack);
         SocketConnection.send(CommandID.GET_SUMMON_SHEN_TONG_DATA);
      }
      
      private static function setup() : void
      {
         SocketConnection.addCmdListener(CommandID.SET_SUMMON_SHEN_TONG_DATA,onSummonSetDataBack);
      }
      
      private static function onSummonSetDataBack(param1:SocketEvent) : void
      {
         SummonShenTongManager.getDataAsy(setSetData);
      }
      
      private static function setSetData(param1:Vector.<SummonShenTongInfo>) : void
      {
         var _loc2_:ParamsEvent = new ParamsEvent(ParamsEvent.SHEN_TONG_SETED,param1);
         CustomEventMananger.dispatchEvent(_loc2_);
      }
      
      public static function getData() : Vector.<SummonShenTongInfo>
      {
         return _data;
      }
      
      public static function getActiveSkill() : Vector.<KeyInfo>
      {
         var _loc2_:Vector.<KeyInfo> = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:SummonShenTongStepInfo = null;
         var _loc6_:KeyInfo = null;
         var _loc1_:Vector.<SummonShenTongInfo> = getData();
         if(_loc1_)
         {
            _loc2_ = new Vector.<KeyInfo>();
            _loc3_ = int(_loc1_.length);
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               if(Boolean(_loc1_[_loc4_]) && Boolean(_loc1_[_loc4_].getMatchShenTong()))
               {
                  _loc5_ = _loc1_[_loc4_].getMatchShenTong();
                  if(SkillXMLInfo.getType(_loc5_.skillId) == 3)
                  {
                     _loc6_ = new KeyInfo();
                     _loc6_.dataID = _loc5_.skillId;
                     _loc6_.lv = _loc5_.skillLevel;
                     _loc2_.push(_loc6_);
                  }
               }
               _loc4_++;
            }
            return _loc2_.length > 0 ? _loc2_ : null;
         }
         return null;
      }
      
      public static function getSkillInfoByFuncID(param1:int) : KeyInfo
      {
         var _loc2_:Vector.<KeyInfo> = getActiveSkill();
         if(_loc2_)
         {
            if(param1 == 11 && _loc2_.length > 0)
            {
               return _loc2_[0];
            }
            if(_loc2_.length > 1)
            {
               if(param1 == 22 && ServerBuffManager.instance.keyBoardControlType == KeyController.CONTROL_WASD)
               {
                  return _loc2_[1];
               }
               if(param1 == 22 && ServerBuffManager.instance.keyBoardControlType == KeyController.CONTROL_UP_DOWN)
               {
                  return _loc2_[1];
               }
            }
         }
         return null;
      }
      
      private static function onDataBack(param1:SocketEvent) : void
      {
         var _loc5_:int = 0;
         var _loc6_:Boolean = false;
         var _loc7_:SummonShenTongInfo = null;
         var _loc8_:int = 0;
         _data.length = 0;
         SocketConnection.removeCmdListener(CommandID.GET_SUMMON_SHEN_TONG_DATA,onDataBack);
         var _loc2_:ByteArray = param1.data as ByteArray;
         _loc2_.position = 0;
         var _loc3_:int = int(_loc2_.readUnsignedInt());
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = int(_loc2_.readUnsignedInt());
            _loc6_ = _loc2_.readUnsignedInt() == 1;
            _loc7_ = GodGuardXMLInfo.getSummonShenTongInfo(_loc5_);
            if(_loc7_)
            {
               _loc7_.skillValue = _loc2_.readUnsignedInt();
            }
            else
            {
               _loc8_ = int(_loc2_.readUnsignedInt());
            }
            if(_loc6_)
            {
               _data.push(_loc7_);
            }
            else
            {
               _data.push(null);
            }
            _loc4_++;
         }
         requestShenTongIndex();
      }
      
      private static function requestShenTongIndex() : void
      {
         SocketConnection.addCmdListener(CommandID.GET_ACTIVITY_INFO,onShenTongIndexDetail);
         SocketConnection.send(CommandID.GET_ACTIVITY_INFO,ActivityType.SUMMON_SHEN_TONG);
      }
      
      private static function onShenTongIndexDetail(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.GET_ACTIVITY_INFO,onShenTongIndexDetail);
         var _loc2_:ByteArray = param1.data as ByteArray;
         _loc2_.position = 0;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         if(_loc3_ != ActivityType.SUMMON_SHEN_TONG)
         {
            return;
         }
         var _loc4_:String = _loc2_.readUTFBytes(40);
         var _loc5_:Array = _loc4_.split("|");
         var _loc6_:Array = [];
         var _loc7_:int = int(_loc5_.length);
         var _loc8_:int = 1;
         while(_loc8_ < _loc7_)
         {
            _loc6_.push(int(_loc5_[_loc8_]));
            _loc8_++;
         }
         reSortData(_loc6_);
      }
      
      private static function reSortData(param1:Array) : void
      {
         var _loc5_:int = 0;
         var _loc6_:SummonShenTongInfo = null;
         var _loc2_:int = int(_data.length);
         var _loc3_:Vector.<SummonShenTongInfo> = new Vector.<SummonShenTongInfo>();
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = int(param1[_loc4_]);
            _loc6_ = GodGuardXMLInfo.getSummonShenTongInfo(_loc5_);
            if(_loc6_)
            {
               _loc3_[_loc4_] = _loc6_;
            }
            else
            {
               _loc3_[_loc4_] = null;
            }
            _loc4_++;
         }
         _data = _loc3_;
         if(_dataCallBack != null)
         {
            _dataCallBack(_data);
         }
      }
      
      public static function sendShenTongDataToServer() : void
      {
         var _loc4_:SummonShenTongInfo = null;
         var _loc1_:ByteArray = new ByteArray();
         var _loc2_:int = int(_data.length);
         var _loc3_:int = 0;
         while(_loc3_ < 5)
         {
            if(_loc3_ < _loc2_ && Boolean(_data[_loc3_]))
            {
               _loc4_ = _data[_loc3_];
               _loc1_.writeInt(_loc4_.id);
            }
            else
            {
               _loc1_.writeInt(0);
            }
            _loc3_++;
         }
         _loc1_.position = 0;
         SocketConnection.send(CommandID.SET_SUMMON_SHEN_TONG_DATA,_loc1_);
      }
      
      public static function setShenTong(param1:SummonShenTongInfo, param2:int) : void
      {
         var _loc3_:int = 0;
         if(Boolean(_data) && _data.length > param2)
         {
            _loc3_ = _data.indexOf(param1);
            if(_loc3_ != -1)
            {
               _data[_loc3_] = null;
            }
            _data[param2] = param1;
            sendShenTongDataToServer();
            setSetData(_data);
         }
      }
   }
}

