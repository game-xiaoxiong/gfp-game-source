package com.gfp.core.config.xml
{
   import com.gfp.core.info.task.TaskConditionInfo;
   import com.gfp.core.info.task.TaskConditionListInfo;
   import com.gfp.core.info.task.TaskConfigInfo;
   import com.gfp.core.info.task.TaskLinkInfo;
   import com.gfp.core.info.task.TaskParentInfo;
   import com.gfp.core.info.task.TaskRewardInfo;
   import com.gfp.core.info.task.TaskRewardListInfo;
   import com.gfp.core.info.task.TaskTreeInfo;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.TasksManager;
   import com.gfp.core.utils.Logger;
   import flash.net.registerClassAlias;
   import flash.utils.ByteArray;
   import flash.utils.getTimer;
   import org.taomee.ds.HashMap;
   
   public class TasksXMLInfo
   {
      
      private static var _dataMap:HashMap;
      
      private static var _linkMap:HashMap;
      
      private static var _treeMap:HashMap;
      
      private static var _taskTypeMap:HashMap;
      
      private static var _cacheTaskInfoArr:Array;
      
      private static var _cacheLinkInfoObj:Object;
      
      private static var _cacheTreeInfoArr:Array;
      
      private static const PRO:String = "pro";
      
      private static const ITEMNAME:String = "taskInfo";
      
      private static var xmlClass:Class = TasksXMLInfo_xmlClass;
      
      setup();
      
      public function TasksXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         var _loc3_:TaskConfigInfo = null;
         var _loc4_:TaskLinkInfo = null;
         var _loc5_:TaskTreeInfo = null;
         var _loc6_:int = 0;
         var _loc7_:Object = null;
         var _loc8_:Object = null;
         var _loc1_:uint = uint(getTimer());
         registerClassAlias("org.taomee.ds.HashMap.HashMap",HashMap);
         registerClassAlias("com.gfp.core.info.task.TaskConfigInfo",TaskConfigInfo);
         registerClassAlias("com.gfp.core.info.task.TaskParentInfo",TaskParentInfo);
         registerClassAlias("com.gfp.core.info.task.TaskConditionListInfo",TaskConditionListInfo);
         registerClassAlias("com.gfp.core.info.task.TaskRewardListInfo",TaskRewardListInfo);
         registerClassAlias("com.gfp.core.info.task.TaskRewardInfo",TaskRewardInfo);
         registerClassAlias("com.gfp.core.info.task.TaskConditionInfo",TaskConditionInfo);
         registerClassAlias("com.gfp.core.info.task.TaskTreeInfo",TaskTreeInfo);
         var _loc2_:ByteArray = new ByteArray();
         _dataMap = new HashMap();
         _linkMap = new HashMap();
         _treeMap = new HashMap();
         _loc6_ = getTimer();
         _loc2_ = new xmlClass();
         _loc2_.uncompress();
         _loc7_ = _loc2_.readObject();
         _cacheTaskInfoArr = _loc7_.task;
         for each(_loc3_ in _cacheTaskInfoArr)
         {
            _dataMap.add(_loc3_.id,_loc3_);
         }
         _cacheLinkInfoObj = _loc7_.link;
         for(_loc8_ in _cacheLinkInfoObj)
         {
            _loc4_ = new TaskLinkInfo();
            _loc4_.id = uint(_loc8_);
            _loc4_.taskProcess = _cacheLinkInfoObj[_loc8_];
            _linkMap.add(_loc4_.id,_loc4_);
         }
         _cacheTreeInfoArr = _loc7_.tree;
         for each(_loc5_ in _cacheTreeInfoArr)
         {
            _loc5_.initMap();
            _treeMap.add(_loc5_.id,_loc5_);
         }
         initTaskTypeMap();
         initLink();
         initSecretMap();
         WebTraceLog.log("[TasksXMLInfo]" + (getTimer() - _loc1_));
      }
      
      public static function exportByteArray(param1:XML) : ByteArray
      {
         var _loc2_:XML = null;
         var _loc4_:TaskConfigInfo = null;
         var _loc5_:TaskLinkInfo = null;
         var _loc6_:TaskTreeInfo = null;
         var _loc8_:XMLList = null;
         var _loc9_:XMLList = null;
         var _loc10_:Object = null;
         var _loc3_:ByteArray = new ByteArray();
         _cacheTaskInfoArr = [];
         _cacheLinkInfoObj = {};
         _cacheTreeInfoArr = [];
         var _loc7_:XMLList = param1.descendants("task");
         for each(_loc2_ in _loc7_)
         {
            _loc4_ = new TaskConfigInfo(_loc2_);
            _dataMap.add(_loc4_.id,_loc4_);
            _cacheTaskInfoArr.push(_loc4_);
         }
         _loc8_ = param1.descendants("link");
         for each(_loc2_ in _loc8_)
         {
            _loc5_ = new TaskLinkInfo(_loc2_);
            _linkMap.add(_loc5_.id,_loc5_);
            _cacheLinkInfoObj[_loc5_.id] = _loc5_.taskProcess;
         }
         _loc9_ = param1.descendants("tree");
         for each(_loc2_ in _loc9_)
         {
            _loc6_ = new TaskTreeInfo(_loc2_);
            _treeMap.add(_loc6_.id,_loc6_);
            _cacheTreeInfoArr.push(_loc6_);
         }
         _loc10_ = new Object();
         _loc10_.task = _cacheTaskInfoArr;
         _loc10_.link = _cacheLinkInfoObj;
         _loc10_.tree = _cacheTreeInfoArr;
         _loc3_ = new ByteArray();
         _loc3_.writeObject(_loc10_);
         _loc3_.compress();
         return _loc3_;
      }
      
      private static function initLink() : void
      {
         var _loc4_:int = 0;
         var _loc1_:Array = _dataMap.getKeys();
         var _loc2_:int = int(_loc1_.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = int(_loc1_[_loc3_]);
            addAcceptLink(_loc4_);
            addOverLink(_loc4_);
            _loc3_++;
         }
      }
      
      private static function addAcceptLink(param1:int) : void
      {
         var _loc2_:int = getAcceptNpcIdByTaskId(param1);
         if(_loc2_ < 0)
         {
            return;
         }
         var _loc3_:TaskLinkInfo = getLinkInfoByNpcId(_loc2_);
         _loc3_.addAcceptLink(param1);
      }
      
      private static function addOverLink(param1:int) : void
      {
         var _loc2_:int = getOverNpcIdBuTaskId(param1);
         if(_loc2_ < 0)
         {
            return;
         }
         var _loc3_:TaskLinkInfo = getLinkInfoByNpcId(_loc2_);
         _loc3_.addOverLink(param1);
      }
      
      private static function getAcceptNpcIdByTaskId(param1:int) : int
      {
         var _loc2_:int = getStartNpc(param1);
         if(_loc2_ == 0)
         {
            Logger.debug(null,param1 + "+++++++++++++++++++");
         }
         return _loc2_;
      }
      
      private static function getOverNpcIdBuTaskId(param1:int) : int
      {
         return getEndNpc(param1);
      }
      
      private static function getNpcIdByTaskStr(param1:String) : int
      {
         var _loc2_:String = param1.split("(")[0];
         return NpcXMLInfo.getNpcIdByName(_loc2_);
      }
      
      private static function getLinkInfoByNpcId(param1:int) : TaskLinkInfo
      {
         var _loc2_:TaskLinkInfo = _linkMap.getValue(param1);
         if(_loc2_ == null)
         {
            _loc2_ = new TaskLinkInfo(new XML());
            _linkMap.add(param1,_loc2_);
         }
         return _loc2_;
      }
      
      public static function getRangeTasks(param1:uint, param2:uint) : Array
      {
         var _loc5_:TaskConfigInfo = null;
         var _loc3_:Array = new Array();
         var _loc4_:int = int(param1);
         while(_loc4_ <= param2)
         {
            _loc5_ = _dataMap.getValue(_loc4_);
            if(_loc5_)
            {
               _loc3_.push(_loc4_);
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public static function getName(param1:uint) : String
      {
         var _loc2_:TaskConfigInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.name;
         }
         return "";
      }
      
      public static function getDoc(param1:uint) : String
      {
         var _loc2_:TaskConfigInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.doc;
         }
         return "";
      }
      
      public static function getEndDoc(param1:uint) : String
      {
         var _loc2_:TaskConfigInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.endDoc;
         }
         return "";
      }
      
      public static function getAlert(param1:uint) : String
      {
         var _loc2_:TaskConfigInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.alert;
         }
         return "";
      }
      
      public static function getShowAcceptAnimation(param1:uint) : Boolean
      {
         var _loc2_:TaskConfigInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return Boolean(uint(_loc2_.showAcceptAnimation));
         }
         return true;
      }
      
      public static function getType(param1:uint) : uint
      {
         var _loc2_:TaskConfigInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.type;
         }
         return 0;
      }
      
      public static function getStart(param1:uint) : String
      {
         var _loc2_:TaskConfigInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.start;
         }
         return "";
      }
      
      public static function getEnd(param1:uint) : String
      {
         var _loc2_:TaskConfigInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.end;
         }
         return "";
      }
      
      public static function getStartTran(param1:uint) : String
      {
         var _loc2_:TaskConfigInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.startTran;
         }
         return "";
      }
      
      public static function getStartNpc(param1:uint) : int
      {
         var _loc2_:TaskConfigInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.startNpc;
         }
         return 0;
      }
      
      public static function getEndNpc(param1:uint) : int
      {
         var _loc2_:TaskConfigInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.endNpc;
         }
         return 0;
      }
      
      public static function getEndTran(param1:uint) : String
      {
         var _loc2_:TaskConfigInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.endTran;
         }
         return "";
      }
      
      public static function getParent(param1:uint) : TaskParentInfo
      {
         var _loc2_:TaskConfigInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.parent;
         }
         return null;
      }
      
      public static function getTaskLevel(param1:uint) : uint
      {
         var _loc2_:TaskConfigInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.taskLevel;
         }
         return 0;
      }
      
      public static function getMaxTaskLevel(param1:uint) : uint
      {
         var _loc2_:TaskConfigInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.maxTaskLevel;
         }
         return 0;
      }
      
      public static function autoStartTran(param1:uint) : String
      {
         var _loc2_:TaskConfigInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.autoStartTran;
         }
         return "";
      }
      
      public static function displayInAcceptable(param1:uint) : Boolean
      {
         var _loc2_:TaskConfigInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.displayInAcceptable;
         }
         return true;
      }
      
      public static function displayInAccepted(param1:uint) : Boolean
      {
         var _loc2_:TaskConfigInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.displayInAccepted;
         }
         return true;
      }
      
      public static function getRoleLevel(param1:uint) : uint
      {
         var _loc2_:TaskConfigInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.roleLevel;
         }
         return 0;
      }
      
      public static function getDragonRoleLevel(param1:uint) : uint
      {
         var _loc2_:TaskConfigInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.dragonLevel;
         }
         return 0;
      }
      
      public static function getNextAccept(param1:uint) : uint
      {
         var _loc2_:TaskConfigInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.nextAccept;
         }
         return 0;
      }
      
      public static function getCondition(param1:uint) : TaskConditionListInfo
      {
         var _loc2_:TaskConfigInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.condition;
         }
         return null;
      }
      
      public static function getTaskTurnType(param1:int) : int
      {
         var _loc2_:TaskConfigInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.turnType;
         }
         return 0;
      }
      
      public static function getRewards(param1:uint) : TaskRewardListInfo
      {
         var _loc2_:TaskConfigInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.rewards;
         }
         return null;
      }
      
      public static function getTaskPorCount(param1:uint) : int
      {
         var _loc2_:TaskConditionListInfo = getCondition(param1);
         if(_loc2_)
         {
            return _loc2_.conditionList.length;
         }
         return 0;
      }
      
      public static function getTaskQualityLevel(param1:uint) : uint
      {
         var _loc2_:TaskConfigInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.qualityLevel;
         }
         return 1;
      }
      
      public static function getProName(param1:uint, param2:uint) : String
      {
         var _loc3_:TaskConditionListInfo = getCondition(param1);
         if(Boolean(_loc3_) && _loc3_.conditionList.length > param2)
         {
            return TaskConditionInfo(_loc3_.conditionList[param2]).name;
         }
         return "";
      }
      
      public static function getProVisible(param1:uint, param2:uint) : String
      {
         var _loc3_:TaskConditionListInfo = getCondition(param1);
         if(Boolean(_loc3_) && _loc3_.conditionList.length > param2)
         {
            return TaskConditionInfo(_loc3_.conditionList[param2]).visible;
         }
         return "";
      }
      
      public static function getProAutoExec(param1:uint, param2:uint) : Boolean
      {
         var _loc3_:TaskConditionListInfo = getCondition(param1);
         if(Boolean(_loc3_) && _loc3_.conditionList.length > param2)
         {
            return TaskConditionInfo(_loc3_.conditionList[param2]).autoExec;
         }
         return false;
      }
      
      public static function getProSkip(param1:uint, param2:uint) : String
      {
         var _loc3_:TaskConditionListInfo = getCondition(param1);
         if(Boolean(_loc3_) && _loc3_.conditionList.length > param2)
         {
            return TaskConditionInfo(_loc3_.conditionList[param2]).skip;
         }
         return "";
      }
      
      public static function getProDoc(param1:uint, param2:uint) : String
      {
         var _loc3_:TaskConditionListInfo = getCondition(param1);
         if(Boolean(_loc3_) && _loc3_.conditionList.length > param2)
         {
            return TaskConditionInfo(_loc3_.conditionList[param2]).doc;
         }
         return "";
      }
      
      public static function getProAlert(param1:uint, param2:uint) : String
      {
         var _loc3_:TaskConditionListInfo = getCondition(param1);
         if(Boolean(_loc3_) && _loc3_.conditionList.length > param2)
         {
            return TaskConditionInfo(_loc3_.conditionList[param2]).alert;
         }
         return "";
      }
      
      public static function getLinkerAccepts(param1:uint) : Array
      {
         if(param1 == 0)
         {
            return [];
         }
         var _loc2_:TaskLinkInfo = _linkMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.accepts;
         }
         return [];
      }
      
      public static function getLinkerProcess(param1:uint) : Array
      {
         if(param1 == 0)
         {
            return [];
         }
         var _loc2_:TaskLinkInfo = _linkMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.process;
         }
         return [];
      }
      
      public static function getLinkerOvers(param1:uint) : Array
      {
         if(param1 == 0)
         {
            return [];
         }
         var _loc2_:TaskLinkInfo = _linkMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.overs;
         }
         return [];
      }
      
      public static function getTaskAcceptor(param1:uint) : uint
      {
         var taskID:uint = param1;
         var npcID:uint = 0;
         _linkMap.some(function(param1:uint, param2:TaskLinkInfo):Boolean
         {
            if(param2.accepts.indexOf(taskID) != -1)
            {
               npcID = param1;
               return true;
            }
            return false;
         });
         return npcID;
      }
      
      public static function getTaskOver(param1:uint) : uint
      {
         var npcID:uint = 0;
         var taskID:uint = param1;
         _linkMap.some(function(param1:uint, param2:TaskLinkInfo):Boolean
         {
            if(param2.overs.indexOf(taskID) != -1)
            {
               npcID = param1;
               return true;
            }
            return false;
         });
         return npcID;
      }
      
      public static function getTreeRoot(param1:uint) : uint
      {
         var _loc2_:uint = 0;
         var _loc5_:HashMap = null;
         var _loc6_:uint = 0;
         var _loc3_:uint = getTreeID(param1);
         var _loc4_:TaskTreeInfo = _treeMap.getValue(_loc3_);
         if(_loc4_)
         {
            _loc2_ = _loc4_.treeRoot;
            _loc5_ = _loc4_.roleRootMap;
            _loc6_ = _loc5_.getValue(MainManager.actorInfo.roleType);
            if(_loc6_)
            {
               _loc2_ = _loc6_;
            }
         }
         return _loc2_;
      }
      
      public static function getTreeID(param1:uint) : uint
      {
         var treeID:uint = 0;
         var taskID:uint = param1;
         _treeMap.some(function(param1:uint, param2:TaskTreeInfo):Boolean
         {
            if(param2.treeBranch.indexOf(taskID.toString()) != -1)
            {
               treeID = param1;
               return true;
            }
            return false;
         });
         return treeID;
      }
      
      public static function getTreeName(param1:uint) : String
      {
         var treeName:String = null;
         var taskID:uint = param1;
         _treeMap.some(function(param1:uint, param2:TaskTreeInfo):Boolean
         {
            if(param2.treeBranch.indexOf(taskID.toString()) != -1)
            {
               treeName = param2.treeName;
               return true;
            }
            return false;
         });
         return treeName;
      }
      
      public static function getTreeNameByID(param1:uint) : String
      {
         var _loc2_:TaskTreeInfo = _treeMap.getValue(param1);
         if(_loc2_ != null)
         {
            return _loc2_.treeName;
         }
         return "";
      }
      
      public static function getTreeLockMsgByID(param1:uint) : String
      {
         var _loc2_:TaskTreeInfo = _treeMap.getValue(param1);
         if(_loc2_ != null)
         {
            return _loc2_.lockMsg;
         }
         return "";
      }
      
      public static function getTaskConfigInfoByID(param1:int) : TaskConfigInfo
      {
         return _dataMap.getValue(param1);
      }
      
      private static function initTaskTypeMap() : void
      {
         var _loc2_:int = 0;
         var _loc3_:TaskConfigInfo = null;
         var _loc4_:int = 0;
         var _loc5_:Array = null;
         _taskTypeMap = new HashMap();
         var _loc1_:Array = _dataMap.getKeys();
         for each(_loc2_ in _loc1_)
         {
            _loc3_ = _dataMap.getValue(_loc2_);
            _loc4_ = int(_loc3_.type);
            _loc5_ = _taskTypeMap.getValue(_loc3_.type);
            if(_loc5_ == null)
            {
               _loc5_ = new Array();
               _taskTypeMap.add(_loc3_.type,_loc5_);
            }
            _loc5_.push(_loc3_.id);
         }
      }
      
      private static function initSecretMap() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Array = getAllTaskByType(TasksManager.TASK_TYPE_SECRET_MAP);
         var _loc2_:Array = getAllTaskByType(TasksManager.TASK_TYPE_DAILY);
         for each(_loc3_ in _loc1_)
         {
            _loc2_.push(_loc3_);
         }
      }
      
      public static function getAllMainTask() : Array
      {
         return getAllTaskByType(TasksManager.TASK_TYPE_MAINLINE);
      }
      
      public static function getAllBranchTask() : Array
      {
         return getAllTaskByType(TasksManager.TASK_TYPE_BRANCHLINE);
      }
      
      public static function getAllDailyTask() : Array
      {
         return getAllTaskByType(TasksManager.TASK_TYPE_DAILY);
      }
      
      public static function getAllChainTask() : Array
      {
         return getAllTaskByType(TasksManager.TASK_TYPE_CHAIN);
      }
      
      public static function getAllChainTaskSlave() : Array
      {
         return getAllTaskByType(TasksManager.TASK_TYPE_CHAIN_SLAVE);
      }
      
      public static function getAllOperAtionsTask() : Array
      {
         var _loc1_:Array = getAllTaskByType(TasksManager.TASK_TYPE_OPERATIONS);
         _loc1_ = _loc1_.concat(getAllTaskByType(TasksManager.TASK_TYPE_OPERATIONS_2));
         return _loc1_.concat(getAllTaskByType(13));
      }
      
      public static function getAllTaskByType(param1:int) : Array
      {
         return _taskTypeMap.getValue(param1);
      }
      
      public static function isCanIgnore(param1:int) : Boolean
      {
         return false;
      }
      
      public static function getAllTask() : HashMap
      {
         return _dataMap;
      }
      
      public static function getAllTree() : HashMap
      {
         return _treeMap;
      }
      
      public static function getAllLInk() : HashMap
      {
         return _linkMap;
      }
      
      public static function isOutmodedTask(param1:int) : Boolean
      {
         var _loc2_:TaskConfigInfo = getTaskConfigInfoByID(param1);
         if(_loc2_)
         {
            return _loc2_.isOutmoded;
         }
         return true;
      }
      
      public static function getRingTaskCountLimit(param1:uint) : String
      {
         var _loc2_:TaskConfigInfo = getTaskConfigInfoByID(param1);
         if(_loc2_)
         {
            return _loc2_.countLimit;
         }
         return "";
      }
      
      public static function getStartTime(param1:uint) : String
      {
         var _loc2_:TaskConfigInfo = getTaskConfigInfoByID(param1);
         if(_loc2_)
         {
            return _loc2_.startTime;
         }
         return "";
      }
      
      public static function getEndTime(param1:uint) : String
      {
         var _loc2_:TaskConfigInfo = getTaskConfigInfoByID(param1);
         if(_loc2_)
         {
            return _loc2_.endTime;
         }
         return "";
      }
      
      public static function getPreStepForComplete(param1:int) : String
      {
         var _loc2_:TaskConfigInfo = getTaskConfigInfoByID(param1);
         if(_loc2_)
         {
            return _loc2_.preStep;
         }
         return "";
      }
      
      public static function getEndExtraStep(param1:int) : String
      {
         var _loc2_:TaskConfigInfo = getTaskConfigInfoByID(param1);
         if(_loc2_)
         {
            return _loc2_.extraStep;
         }
         return "";
      }
   }
}

