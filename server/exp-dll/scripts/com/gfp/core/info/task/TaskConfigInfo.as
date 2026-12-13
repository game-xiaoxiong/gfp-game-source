package com.gfp.core.info.task
{
   import com.gfp.core.config.xml.MapXMLInfo;
   import com.gfp.core.config.xml.NpcXMLInfo;
   import com.gfp.core.config.xml.RoleXMLInfo;
   
   public class TaskConfigInfo
   {
      
      public static var outmodedArr:Array = new Array(1001,1002,1003,1004,1006,1009,1018,1157,1161,1182,1098,1005,1008,1049,1010,1011,1231,1007,1124,1125,1012,1013,1099,1014,1015,1019,1016,1017,1020,1066,1192,1096,1097,1205,1242,1021,1022,1023,1110,1111,1024,1025,1026,1027,1029,1112,1113,1028,1030,1031,1101,1115,1151,1152,1032,1033,1034,1114,1116,1117,1153,1154,1155,1035,1102,1118,1156,1256,1036,1037,1038,1039,1119,1040,1041,1042,1104,1120,1043,1044,1045,1100,1121,1122,1046,1047,1048,1106,1123,1050,1107,1162,1051,1052,1053,1054,1055,1056,1057,1058,1105,1059,1060,1061,1062,1063,1064,1065,1103,1067,1068,1069,1070,1071,1072,1073,1074,1075,1076,1077,1078,1079,1080,1081,1082,1083,1084,1085,1086,1087,1088,1089,1090,1091,1092,1093,1094,1126,1127,1128,1129,1130,1131,1132,1133,1134,1329,1161,1325,1326,1736);
      
      public var id:uint;
      
      public var name:String;
      
      public var type:uint;
      
      public var doc:String;
      
      public var endDoc:String;
      
      public var alert:String;
      
      public var taskLevel:uint;
      
      public var roleLevel:uint;
      
      public var roleTypeArr:Array;
      
      public var _start:String;
      
      public var _end:String;
      
      public var startTran:String;
      
      public var endTran:String;
      
      public var parent:TaskParentInfo;
      
      public var condition:TaskConditionListInfo;
      
      public var rewards:TaskRewardListInfo;
      
      public var nextAccept:uint;
      
      public var showAcceptAnimation:Boolean;
      
      public var dragonLevel:uint;
      
      public var isOutmoded:Boolean;
      
      public var ignoreClientType:int = 999;
      
      public var ignore:Boolean;
      
      public var startTime:String;
      
      public var endTime:String;
      
      public var preStep:String;
      
      public var extraStep:String;
      
      public var countLimit:String;
      
      public var startNpc:int;
      
      public var endNpc:int;
      
      public var startTip:String;
      
      public var maxTaskLevel:int;
      
      public var autoStartTran:String;
      
      public var displayInAcceptable:Boolean;
      
      public var displayInAccepted:Boolean;
      
      public var acceptNeedSwapID:int;
      
      public var turnType:int = 0;
      
      public var qualityLevel:uint;
      
      public function TaskConfigInfo(param1:XML = null)
      {
         super();
         if(!param1)
         {
            return;
         }
         this.id = uint(param1.@id);
         this.name = String(param1.@name);
         this.type = uint(param1.@type);
         this.alert = String(param1.@alert);
         this.taskLevel = uint(param1.@taskLevel);
         this.roleLevel = uint(param1.@roleLevel);
         this.dragonLevel = uint(param1.@dragonLevel);
         this.initRoleType(String(param1.@roleType));
         this.startTran = String(param1.@startTran);
         this.endTran = String(param1.@endTran);
         this.initStarTxt(String(param1.@start));
         this.initEndTxt(String(param1.@end));
         this.nextAccept = uint(param1.@nextAccept);
         this.showAcceptAnimation = Boolean(uint(param1.@showAcceptAnimation));
         this.isOutmoded = Boolean(uint(param1.@isOutmoded));
         this.ignore = uint(param1.@ignore) == 1;
         this.startTime = param1.@startTime;
         this.endTime = param1.@endTime;
         this.preStep = param1.@preStep;
         this.extraStep = param1.@extraStep;
         this.countLimit = String(param1.@countLimit);
         this.startTip = param1.@startTip;
         this.maxTaskLevel = parseInt(param1.@maxTaskLevel);
         this.autoStartTran = param1.@autoStartTran;
         this.displayInAcceptable = param1.@displayInAcceptable.toString() != "0";
         this.displayInAccepted = param1.@displayInAccepted.toString() != "0";
         this.turnType = int(param1.@turnType);
         this.acceptNeedSwapID = int(param1.@acceptNeedSwapID);
         if(outmodedArr.indexOf(this.id) != -1)
         {
            this.isOutmoded = true;
         }
         if(param1.hasOwnProperty("@ignoreClientType"))
         {
            this.ignoreClientType = uint(param1.@ignoreClientType);
         }
         this.parent = new TaskParentInfo(String(param1.@parent));
         this.condition = new TaskConditionListInfo(param1.elements("condition")[0]);
         this.rewards = new TaskRewardListInfo(param1.elements("rewards")[0]);
         this.doc = param1.elements("doc")[0];
         if(this.doc == null)
         {
            this.doc = "";
         }
         this.endDoc = param1.elements("endDoc")[0];
         if(this.endDoc == null)
         {
            this.endDoc = "";
         }
         this.qualityLevel = int(param1.@qualityLevel);
      }
      
      private function initStarTxt(param1:String) : void
      {
         var _loc2_:int = int(param1);
         if(_loc2_ > 0)
         {
            this._start = this.getPosStrByNpcId(_loc2_);
            this.startTran = NpcXMLInfo.getTranPosStr(_loc2_);
            this.startNpc = _loc2_;
         }
         else
         {
            this._start = param1;
         }
      }
      
      private function initEndTxt(param1:String) : void
      {
         var _loc2_:int = int(param1);
         if(_loc2_ > 0)
         {
            this._end = this.getPosStrByNpcId(_loc2_);
            this.endTran = NpcXMLInfo.getTranPosStr(_loc2_);
            this.endNpc = _loc2_;
         }
         else
         {
            this._end = param1;
         }
      }
      
      private function getPosStrByNpcId(param1:int) : String
      {
         var _loc2_:int = NpcXMLInfo.getNpcMapId(param1);
         if(_loc2_ == 70)
         {
            return "";
         }
         var _loc3_:String = RoleXMLInfo.getName(param1);
         var _loc4_:String = MapXMLInfo.getName(_loc2_);
         return _loc3_ + "(" + _loc4_ + ")";
      }
      
      private function initRoleType(param1:String) : void
      {
         this.roleTypeArr = param1.split("|");
      }
      
      public function get start() : String
      {
         var _loc2_:String = null;
         var _loc3_:String = null;
         var _loc1_:int = NpcXMLInfo.getNpcMapId(this.startNpc);
         if(_loc1_ == 70)
         {
            _loc2_ = RoleXMLInfo.getName(this.startNpc);
            _loc3_ = MapXMLInfo.getName(_loc1_);
            return _loc2_ + "(" + _loc3_ + ")";
         }
         return this._start;
      }
      
      public function get end() : String
      {
         var _loc2_:String = null;
         var _loc3_:String = null;
         var _loc1_:int = NpcXMLInfo.getNpcMapId(this.endNpc);
         if(_loc1_ == 70)
         {
            _loc2_ = RoleXMLInfo.getName(this.endNpc);
            _loc3_ = MapXMLInfo.getName(_loc1_);
            return _loc2_ + "(" + _loc3_ + ")";
         }
         return this._end;
      }
   }
}

