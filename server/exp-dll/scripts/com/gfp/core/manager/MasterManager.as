package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.events.CommEvent;
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.info.master.ApprenticeInfo;
   import com.gfp.core.info.master.MasterInfo;
   import com.gfp.core.net.SocketConnection;
   import com.gfp.core.utils.ByteArrayUtil;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.utils.ByteArray;
   import org.taomee.net.SocketEvent;
   
   public class MasterManager extends EventDispatcher
   {
      
      private static var _instance:MasterManager;
      
      public static const MASTER_DATA_GET_INFO:String = "MASTER_DATA_GET_INFO";
      
      public static const MASTER_DATA_GET_INFO_COMPLETE:String = "MASTER_DATA_GET_INFO_COMPLETE";
      
      public static const MASTER_DATA_CONNECT_RELATION:String = "MASTER_DATA_CONNECT_RELATION";
      
      public static const MASTER_DATA_DISCONNECT_RELATION:String = "MASTER_DATA_DISCONNECT_RELATION";
      
      public static const MASTER_DATA_GET_REWARD:String = "MASTER_DATA_GET_REWARD";
      
      public static const MASTER_ADD_APPRENTICE_SUCCESS:String = "master_add_apprentice_success";
      
      public var masterInfo:MasterInfo;
      
      public var apprenticeList:Array;
      
      private var isGetMasterDetailInfo:Boolean;
      
      public function MasterManager()
      {
         super();
      }
      
      public static function get instance() : MasterManager
      {
         if(!_instance)
         {
            _instance = new MasterManager();
            SocketConnection.addCmdListener(CommandID.TEACHER_POINT_CHANGED,onTeacherPointChanged);
         }
         return _instance;
      }
      
      private static function onTeacherPointChanged(param1:SocketEvent) : void
      {
         var _loc2_:ByteArray = param1.data as ByteArray;
         _loc2_.position = 0;
         MainManager.actorInfo.teacherPoint = _loc2_.readUnsignedInt();
      }
      
      public function getMasterInfo() : void
      {
         SocketConnection.addCmdListener(CommandID.MASTER_GET_MASTER_INFO,this.whenRecMasterInfoHandler);
         SocketConnection.send(CommandID.MASTER_GET_MASTER_INFO);
      }
      
      public function whenRecMasterInfoHandler(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.MASTER_GET_MASTER_INFO,this.whenRecMasterInfoHandler);
         var _loc2_:ByteArray = param1.data as ByteArray;
         _loc2_.position = 0;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         if(_loc3_ == 1)
         {
            this.masterInfo = new MasterInfo();
            this.masterInfo.masterId = _loc2_.readUnsignedInt();
            this.masterInfo.masterRoleId = _loc2_.readUnsignedInt();
            this.isGetMasterDetailInfo = true;
            this.getUserDetailInfo();
         }
         else
         {
            this.masterInfo = null;
         }
         this.dispatchEvent(new CommEvent(MASTER_DATA_GET_INFO));
      }
      
      public function getApprenticeList() : void
      {
         SocketConnection.addCmdListener(CommandID.MASTER_GET_APPRENTICE_INFO,this.whenRecApprenticeListHandler);
         SocketConnection.send(CommandID.MASTER_GET_APPRENTICE_INFO);
      }
      
      private function whenRecApprenticeListHandler(param1:SocketEvent) : void
      {
         var _loc4_:ApprenticeInfo = null;
         SocketConnection.removeCmdListener(CommandID.MASTER_GET_APPRENTICE_INFO,this.whenRecApprenticeListHandler);
         var _loc2_:ByteArray = param1.data as ByteArray;
         _loc2_.position = 0;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         this.apprenticeList = [];
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_)
         {
            _loc4_ = new ApprenticeInfo();
            _loc4_.apprenticeId = _loc2_.readUnsignedInt();
            _loc4_.apprenticeRoleId = _loc2_.readUnsignedInt();
            _loc4_.apprenticeRewardIndex = _loc2_.readUnsignedInt();
            this.apprenticeList.push(_loc4_);
            _loc5_++;
         }
         this.dispatchEvent(new CommEvent(MASTER_DATA_GET_INFO));
         this.isGetMasterDetailInfo = false;
         this.getUserDetailInfo();
      }
      
      public function isSelfApprentice(param1:uint, param2:uint) : Boolean
      {
         var userID:uint = param1;
         var roleType:uint = param2;
         if(this.apprenticeList)
         {
            return this.apprenticeList.some(function(param1:*, param2:int, param3:Array):Boolean
            {
               if(param1.apprenticeId == userID && param1.apprenticeCreateTime == roleType)
               {
                  return true;
               }
               return false;
            });
         }
         return false;
      }
      
      public function addMasterRelation(param1:UserInfo) : void
      {
         SocketConnection.send(CommandID.MASTER_ADD_CONNECT,param1.userID,param1.createTime);
      }
      
      public function addStudentRelation(param1:UserInfo) : void
      {
         SocketConnection.send(CommandID.STUDENT_ADD_CONNECT,param1.userID,param1.createTime);
      }
      
      public function addMasterRelationBack(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.MASTER_ADD_CONNECT,this.addMasterRelationBack);
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:uint = uint(_loc2_.readByte());
      }
      
      public function responseMasterRequest(param1:uint, param2:uint, param3:uint) : void
      {
         SocketConnection.addCmdListener(CommandID.MASTER_SEND_RELATION_REWARD,this.responseMasterRequestBack);
         SocketConnection.send(CommandID.MASTER_SEND_RELATION_REWARD,param1,param2,param3);
      }
      
      public function responseStudentRequest(param1:uint, param2:uint, param3:int, param4:uint) : void
      {
         SocketConnection.addCmdListener(CommandID.STUDENT_SEND_RELATION_REWARD,this.responseStudentRequestBack);
         SocketConnection.send(CommandID.STUDENT_SEND_RELATION_REWARD,param1,param2,param3,param4);
      }
      
      private function responseStudentRequestBack(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.STUDENT_SEND_RELATION_REWARD,this.responseStudentRequestBack);
         var _loc2_:ByteArray = param1.data as ByteArray;
         if(_loc2_)
         {
            if(_loc2_.readUnsignedInt() == 1)
            {
               this.dispatchAddApprenticeSuccess();
            }
         }
      }
      
      private function responseMasterRequestBack(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.MASTER_SEND_RELATION_REWARD,this.responseMasterRequestBack);
         var _loc2_:ByteArray = param1.data as ByteArray;
         if(_loc2_)
         {
            if(_loc2_.readUnsignedInt() == 1)
            {
               AlertManager.showSimpleAlarm("接受成功！");
            }
            else
            {
               AlertManager.showSimpleAlarm("接受失败！");
            }
         }
      }
      
      public function disconnectMasterRelation(param1:uint, param2:uint) : void
      {
         SocketConnection.addCmdListener(CommandID.MASTER_DISCONNECT_CONNECT,this.disconnectMasterRelationBack);
         SocketConnection.send(CommandID.MASTER_DISCONNECT_CONNECT,param1,param2);
      }
      
      public function disconnectMasterRelationBack(param1:SocketEvent) : void
      {
         var backData:ByteArray;
         var uid:uint = 0;
         var rid:uint = 0;
         var evt:SocketEvent = param1;
         SocketConnection.removeCmdListener(CommandID.MASTER_DISCONNECT_CONNECT,this.disconnectMasterRelationBack);
         backData = evt.data as ByteArray;
         uid = backData.readUnsignedInt();
         rid = backData.readUnsignedInt();
         if(this.apprenticeList)
         {
            this.apprenticeList.some(function(param1:*, param2:int, param3:Array):Boolean
            {
               if(param1.apprenticeId == uid && param1.apprenticeRoleId == rid)
               {
                  param3.splice(param2,1);
                  return true;
               }
               return false;
            });
         }
         this.masterInfo = null;
         this.dispatchEvent(new CommEvent(MASTER_DATA_DISCONNECT_RELATION,{
            "uid":uid,
            "rid":rid
         }));
      }
      
      private function getUserDetailInfo() : void
      {
         var _loc2_:UserInfo = null;
         var _loc3_:Array = null;
         var _loc4_:ApprenticeInfo = null;
         var _loc1_:Vector.<UserInfo> = new Vector.<UserInfo>();
         if(!this.isGetMasterDetailInfo)
         {
            _loc3_ = MasterManager.instance.apprenticeList;
            for each(_loc4_ in _loc3_)
            {
               _loc2_ = new UserInfo();
               _loc2_.userID = _loc4_.apprenticeId;
               _loc2_.createTime = _loc4_.apprenticeRoleId;
               _loc1_.push(_loc2_);
            }
         }
         else
         {
            _loc2_ = new UserInfo();
            _loc2_.userID = this.masterInfo.masterId;
            _loc2_.createTime = this.masterInfo.masterRoleId;
            _loc1_.push(_loc2_);
         }
         if(_loc1_.length == 0)
         {
            this.dispatchEvent(new CommEvent(MASTER_DATA_GET_INFO_COMPLETE));
         }
         else
         {
            UserInfoListManager.getSimpInfos(_loc1_,this.whenGetUserDetailInfoHandler);
         }
      }
      
      private function whenGetUserOnlineInfoHandler(param1:Array) : void
      {
      }
      
      private function whenGetUserDetailInfoHandler(param1:Vector.<UserInfo>) : void
      {
         var _loc3_:UserInfo = null;
         var _loc4_:ApprenticeInfo = null;
         var _loc2_:Array = MasterManager.instance.apprenticeList;
         for each(_loc3_ in param1)
         {
            if(!this.isGetMasterDetailInfo)
            {
               for each(_loc4_ in _loc2_)
               {
                  if(_loc4_.apprenticeId == _loc3_.userID && _loc4_.apprenticeRoleId == _loc3_.createTime)
                  {
                     _loc4_.apprenticeNick = _loc3_.nick;
                     _loc4_.apprenticeLv = _loc3_.lv;
                     _loc4_.apprenticeType = _loc3_.roleType;
                     _loc4_.lastLoginTime = _loc3_.lastLoginTime;
                  }
               }
            }
            else if(this.masterInfo.masterId == _loc3_.userID && this.masterInfo.masterRoleId == _loc3_.createTime)
            {
               this.masterInfo.masterNick = _loc3_.nick;
               this.masterInfo.masterLv = _loc3_.lv;
               this.masterInfo.masterType = _loc3_.roleType;
            }
         }
         this.dispatchEvent(new CommEvent(MASTER_DATA_GET_INFO_COMPLETE));
      }
      
      public function checkApprenticeRewardState(param1:ApprenticeInfo) : Array
      {
         var _loc2_:Array = [];
         var _loc3_:int = int(param1.apprenticeRewardIndex);
         var _loc4_:String = _loc3_.toString(2);
         var _loc5_:int = _loc4_.length;
         var _loc6_:int = 0;
         while(_loc6_ < 3 - _loc5_)
         {
            _loc4_ = "0" + _loc4_;
            _loc6_++;
         }
         _loc2_[0] = int(_loc4_.charAt(2));
         _loc2_[1] = int(_loc4_.charAt(1));
         _loc2_[2] = int(_loc4_.charAt(0));
         return _loc2_;
      }
      
      public function dispatchAddApprenticeSuccess() : void
      {
         dispatchEvent(new Event(MASTER_ADD_APPRENTICE_SUCCESS));
      }
      
      private function testMasterList() : ByteArray
      {
         var _loc1_:ByteArray = new ByteArray();
         _loc1_.writeUnsignedInt(0);
         _loc1_.writeUnsignedInt(0);
         var _loc2_:ByteArray = ByteArrayUtil.getStringByteArray("",16);
         _loc1_.writeBytes(_loc2_,0,_loc2_.length);
         _loc1_.writeUnsignedInt(0);
         _loc1_.writeUnsignedInt(0);
         _loc1_.writeShort(20);
         var _loc3_:int = 0;
         while(_loc3_ < 20)
         {
            _loc1_.writeUnsignedInt(100180);
            _loc1_.writeUnsignedInt(10000122);
            _loc2_ = ByteArrayUtil.getStringByteArray("test_td",16);
            _loc1_.writeBytes(_loc2_,0,_loc2_.length);
            _loc1_.writeUnsignedInt(12);
            _loc1_.writeUnsignedInt(1);
            _loc1_.writeUnsignedInt(10);
            _loc1_.writeUnsignedInt(10000122);
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function openMasterPanel() : void
      {
         ModuleManager.closeAllModule();
         if(MainManager.actorInfo.isTurnBack)
         {
            if(MainManager.actorInfo.isAdvanced)
            {
               ModuleManager.turnAppModule("MyStudentsPanel");
            }
            else
            {
               ModuleManager.turnAppModule("WantStudentDesPanel");
            }
         }
         else if(!MasterManager.instance.masterInfo && MainManager.actorInfo.lv < 45)
         {
            ModuleManager.turnAppModule("WantTeatherDesPanel");
         }
         else if(MasterManager.instance.masterInfo)
         {
            ModuleManager.turnAppModule("MyTeatherPanel");
         }
         else if(MainManager.actorInfo.lv >= 45 && !MainManager.actorInfo.isAdvanced)
         {
            ModuleManager.turnAppModule("WantStudentDesPanel");
         }
         else if(MainManager.actorInfo.lv >= 45 && MainManager.actorInfo.isAdvanced)
         {
            ModuleManager.turnAppModule("MyStudentsPanel");
         }
         else
         {
            ModuleManager.turnAppModule("WantTeatherPanel2");
         }
      }
   }
}

