package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.Constant;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.config.xml.RingTaskXMLInfo;
   import com.gfp.core.config.xml.TasksXMLInfo;
   import com.gfp.core.events.TaskActionEvent;
   import com.gfp.core.events.TaskCommonEvent;
   import com.gfp.core.events.TaskEvent;
   import com.gfp.core.info.CurrentChainTaskInfo;
   import com.gfp.core.info.DailyTaskInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.info.task.TaskBufInfo;
   import com.gfp.core.info.task.TaskBufInfoList;
   import com.gfp.core.info.task.TaskCompleteInfo;
   import com.gfp.core.info.task.TaskConditionInfo;
   import com.gfp.core.info.task.TaskConditionListInfo;
   import com.gfp.core.info.task.TaskConfigInfo;
   import com.gfp.core.info.task.TaskInfo;
   import com.gfp.core.info.task.TaskParentInfo;
   import com.gfp.core.language.CoreLanguageDefine;
   import com.gfp.core.map.CityMap;
   import com.gfp.core.net.SocketConnection;
   import com.gfp.core.net.SocketLoader;
   import com.gfp.core.ui.alert.TextAlert;
   import com.gfp.core.utils.CompanyGameId;
   import com.gfp.core.utils.Logger;
   import com.gfp.core.utils.StringConstants;
   import com.gfp.core.utils.TextFormatUtil;
   import com.gfp.core.utils.TimeUtil;
   import com.gfp.core.utils.TransportType;
   import flash.events.EventDispatcher;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import flash.utils.IDataInput;
   import flash.utils.setTimeout;
   import org.taomee.ds.HashMap;
   import org.taomee.net.SocketEvent;
   import org.taomee.stat.StatisticsManager;
   import org.taomee.utils.Delegate;
   import org.taomee.utils.Utils;
   
   public class TasksManager
   {
      
      private static var _lastTask:uint;
      
      private static var _dailyMax:uint;
      
      private static var _masterChainMap:HashMap;
      
      private static var acceptListener:Function;
      
      private static var _ed:EventDispatcher;
      
      public static const PATH:String = "com.gfp.app.task.tc.";
      
      public static const MAX_TASK_ACCEPT_NUM:int = 20;
      
      public static const UN_ACCEPT:uint = 0;
      
      public static const ALR_ACCEPT:uint = 1;
      
      public static const COMPLETE:uint = 3;
      
      public static const FAIL:uint = 4;
      
      public static const STEP_PROCESS:uint = 0;
      
      public static const STEP_COMPLETE:uint = 1;
      
      public static const DAILY_TASK_ICON:uint = 10000;
      
      public static const TASK_TYPE_MAINLINE:int = 1;
      
      public static const TASK_TYPE_BRANCHLINE:int = 2;
      
      public static const TASK_TYPE_DAILY:int = 3;
      
      public static const TASK_TYPE_OPERATIONS:int = 4;
      
      public static const TASK_TYPE_OPERATIONS_2:int = 16;
      
      public static const TASK_TYPE_CHAIN:int = 5;
      
      public static const TASK_TYPE_CHAIN_SLAVE:int = 6;
      
      public static const TASK_TYPE_SECRET_MAP:int = 7;
      
      public static const TASK_TYPE_VIRTUAL:int = 10;
      
      public static const TASK_TYPE_ACTIVITY:int = 12;
      
      public static const DAILY_LEVEL_MIN:uint = 15;
      
      public static const DAILY_LEVEL_MAX:uint = 60;
      
      private static var taskList:Dictionary = new Dictionary();
      
      public static var taskTimeList:Vector.<uint> = new Vector.<uint>(12000,true);
      
      public static var taskHash:HashMap = new HashMap();
      
      private static var _dailyTaskList:Array = [];
      
      private static var _taskCompleteCountMap:HashMap = new HashMap();
      
      private static const TEAM_TASK_ARRAY:Array = [5003,5004,5005,5006,5007,5008,5009,5021];
      
      private static const DAILY_CHAIN_ARRAY:Array = [5010,5011,5012,5013,5014];
      
      private static const STORY_ARRAY:Array = [10001,10002,10003];
      
      private static var _rookieChapterTasks:Array = [[519,531,522,523],[500,524,501,502,503],[506,525,507,526,509],[511,512,513,527,514],[515,516,528,517,518]];
      
      private static var _rookieChapterSwaps:Array = [9761,9762,9763,9764,9765];
      
      public function TasksManager()
      {
         super();
      }
      
      public static function initTask(param1:IDataInput) : void
      {
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:uint = 0;
         var _loc7_:uint = 0;
         _masterChainMap = new HashMap();
         var _loc2_:uint = param1.readUnsignedShort();
         Logger.debug(null,"完成任务数:" + _loc2_);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc6_ = param1.readUnsignedShort();
            _loc7_ = param1.readUnsignedInt();
            setTaskStatus(_loc6_,COMPLETE);
            setTaskTime(_loc6_,_loc7_);
            _loc3_++;
         }
         _loc2_ = param1.readUnsignedShort();
         Logger.debug(null,"进行中任务数:" + _loc2_);
         // OFFLINE-PATCH(里程碑5)：initTask diag —— 打印已接任务数
         flash.external.ExternalInterface.call("__diag","INITTASK acceptedCount=" + _loc2_);
         var _loc4_:ByteArray = new ByteArray();
         _loc4_.writeUnsignedInt(_loc2_);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc6_ = param1.readUnsignedShort();
            _loc7_ = param1.readUnsignedInt();
            flash.external.ExternalInterface.call("__diag","INITTASK accepted id=" + _loc6_ + " hasCfg=" + (TasksXMLInfo.getTaskConfigInfoByID(_loc6_) != null));
            if(TasksXMLInfo.getTaskConfigInfoByID(_loc6_) != null)
            {
               _loc5_++;
               _loc4_.writeUnsignedInt(_loc6_);
               setTaskStatus(_loc6_,ALR_ACCEPT);
               setTaskTime(_loc6_,_loc7_);
            }
            _loc3_++;
         }
         _loc4_.position = 0;
         _loc4_.writeUnsignedInt(_loc5_);
         if(_loc2_ > 0)
         {
            SocketConnection.addCmdListener(CommandID.TASK_GET_BUF,onTaskGetBuf);
            SocketConnection.send(CommandID.TASK_GET_BUF,_loc4_);
         }
      }
      
      private static function initDailyTask(param1:IDataInput) : void
      {
         var _loc4_:int = 0;
         _dailyMax = param1.readUnsignedShort();
         var _loc2_:uint = param1.readUnsignedShort();
         if(_loc2_ != 0)
         {
            setTaskStatus(_loc2_,ALR_ACCEPT);
            _dailyTaskList.push(new DailyTaskInfo(_loc2_,DailyTaskInfo.STATE_PROCESS));
         }
         var _loc3_:int = int(param1.readUnsignedShort());
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = param1.readUnsignedShort();
            setTaskStatus(_loc2_,COMPLETE);
            _dailyTaskList.push(new DailyTaskInfo(_loc2_,DailyTaskInfo.STATE_COMPLETE));
            _loc4_++;
         }
         _loc3_ = int(param1.readUnsignedShort());
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = param1.readUnsignedShort();
            setTaskStatus(_loc2_,STEP_PROCESS);
            _dailyTaskList.push(new DailyTaskInfo(_loc2_,DailyTaskInfo.STATE_QUIT));
            _loc4_++;
         }
      }
      
      private static function onTaskGetBuf(param1:SocketEvent) : void
      {
         var _loc5_:TaskBufInfo = null;
         var _loc6_:int = 0;
         var _loc7_:TaskConfigInfo = null;
         var _loc8_:CurrentChainTaskInfo = null;
         SocketConnection.removeCmdListener(CommandID.TASK_GET_BUF,onTaskGetBuf);
         var _loc2_:TaskBufInfoList = param1.data as TaskBufInfoList;
         var _loc3_:int = int(_loc2_.infoList.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = TaskBufInfo(_loc2_.infoList[_loc4_]);
            _loc6_ = int(_loc5_.taskId);
            _loc7_ = TasksXMLInfo.getTaskConfigInfoByID(_loc6_);
            taskHash.add(_loc6_,_loc5_);
            if(TasksXMLInfo.getType(_loc6_) == TASK_TYPE_CHAIN)
            {
               _loc8_ = new CurrentChainTaskInfo();
               _loc8_.taskCurrentParentID = _loc6_;
               _masterChainMap.add(_loc6_,_loc8_);
            }
            _loc4_++;
         }
         initTaskListen();
         initChainTaskInfo();
      }
      
      private static function initChainTaskInfo() : void
      {
         var _loc2_:int = 0;
         var _loc3_:TaskBufInfo = null;
         var _loc4_:int = 0;
         var _loc5_:CurrentChainTaskInfo = null;
         var _loc1_:Array = _masterChainMap.getKeys();
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ > 0)
            {
               _loc3_ = taskHash.getValue(_loc2_);
               _loc4_ = int(_loc3_.readServerProBytes(0).readUnsignedInt());
               _loc5_ = _masterChainMap.getValue(_loc2_);
               _loc5_.setGroupId(_loc4_);
               getCurrentID(_loc5_);
            }
         }
      }
      
      private static function getCurrentID(param1:CurrentChainTaskInfo) : void
      {
         var _loc2_:uint = param1.taskCurrentArray.length;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(getTaskStatus(param1.taskCurrentArray[_loc3_]) != COMPLETE)
            {
               if(getTaskStatus(param1.taskCurrentArray[_loc3_]) != UN_ACCEPT)
               {
                  param1.taskCurrentID = param1.taskCurrentArray[_loc3_];
                  param1.taskCurrentChainNum = _loc3_ + 1;
               }
               else
               {
                  param1.taskCurrentChainNum = _loc3_;
               }
               return;
            }
            if(_loc3_ == _loc2_ - 1)
            {
               param1.taskCurrentID = param1.taskCurrentArray[_loc3_];
               param1.taskCurrentChainNum = _loc3_ + 1;
            }
            _loc3_++;
         }
      }
      
      public static function isParentAccept(param1:uint) : Boolean
      {
         var _loc3_:uint = 0;
         var _loc4_:uint = 0;
         var _loc2_:TaskParentInfo = TasksXMLInfo.getParent(param1);
         if(_loc2_ == null)
         {
            return true;
         }
         if(_loc2_.fixedArr.length == 0 && _loc2_.flexibleArr.length == 0)
         {
            return true;
         }
         for each(_loc4_ in _loc2_.fixedArr)
         {
            _loc3_ = getTaskStatus(_loc4_);
            if((_loc3_ == UN_ACCEPT || _loc3_ == ALR_ACCEPT) && !isOutmoded(_loc4_))
            {
               return false;
            }
         }
         if(_loc2_.flexibleArr.length == 0)
         {
            return true;
         }
         for each(_loc4_ in _loc2_.flexibleArr)
         {
            _loc3_ = getTaskStatus(_loc4_);
            if(_loc3_ == COMPLETE || isOutmoded(_loc4_))
            {
               return true;
            }
         }
         return false;
      }
      
      public static function isCountAccept() : Boolean
      {
         return taskHash.length < MAX_TASK_ACCEPT_NUM;
      }
      
      public static function getTaskCount() : int
      {
         return taskHash.length;
      }
      
      public static function isAcceptable(param1:uint) : Boolean
      {
         if(getTaskStatus(param1) != UN_ACCEPT)
         {
            return false;
         }
         var _loc2_:Boolean = isIgnoreInThisClient(param1);
         if(_loc2_)
         {
            return false;
         }
         if(!checkSysTime(param1))
         {
            return false;
         }
         var _loc3_:Boolean = isParentAccept(param1);
         var _loc4_:Boolean = isRoleCanAccept(param1);
         var _loc5_:Boolean = isCountAccept();
         var _loc6_:Boolean = isTaskLvEnough(param1);
         var _loc7_:Boolean = isOutmoded(param1);
         var _loc8_:Boolean = specialTaskAcceptable(param1);
         var _loc9_:Boolean = isChain(param1);
         var _loc10_:Boolean = isSecretMapTaskCanAccept(param1);
         var _loc11_:Boolean = isTaskTurnEnough(param1);
         return _loc3_ && _loc4_ && _loc5_ && _loc6_ && !_loc7_ && _loc9_ && _loc10_ && _loc8_ && _loc11_ && isTaskNeedSwapEnouph(param1);
      }
      
      private static function isTaskNeedSwapEnouph(param1:int) : Boolean
      {
         var _loc2_:TaskConfigInfo = TasksXMLInfo.getTaskConfigInfoByID(param1);
         if(Boolean(_loc2_) && _loc2_.acceptNeedSwapID > 0)
         {
            return ActivityExchangeTimesManager.getTimes(_loc2_.acceptNeedSwapID) > 0;
         }
         return true;
      }
      
      private static function isTaskTurnEnough(param1:int) : Boolean
      {
         var _loc2_:int = TasksXMLInfo.getTaskTurnType(param1);
         if(_loc2_ == 0)
         {
            return true;
         }
         if(_loc2_ == 1 && !MainManager.actorInfo.isTurnBack)
         {
            return true;
         }
         if(_loc2_ == 2 && MainManager.actorInfo.isTurnBack)
         {
            return true;
         }
         return false;
      }
      
      private static function checkAcceptedPassedStoryTask(param1:uint) : Boolean
      {
         var _loc2_:int = 0;
         if(STORY_ARRAY.indexOf(param1) != -1)
         {
            _loc2_ = 0;
            while(_loc2_ < STORY_ARRAY.length)
            {
               if(isAccepted(STORY_ARRAY[_loc2_]))
               {
                  return true;
               }
               _loc2_++;
            }
         }
         return false;
      }
      
      private static function checkSysTime(param1:uint) : Boolean
      {
         var _loc2_:Array = TasksXMLInfo.getStartTime(param1).split("-");
         var _loc3_:Array = TasksXMLInfo.getEndTime(param1).split("-");
         if(_loc2_.length < 5 || _loc3_.length < 5)
         {
            return true;
         }
         var _loc4_:Date = new Date(int(_loc2_[0]),int(_loc2_[1]) - 1,int(_loc2_[2]),int(_loc2_[3]),int(_loc2_[4]),int(_loc2_[5]));
         var _loc5_:Date = new Date(int(_loc3_[0]),int(_loc3_[1]) - 1,int(_loc3_[2]),int(_loc3_[3]),int(_loc3_[4]),int(_loc3_[5]));
         return TimeUtil.timeLimit(_loc4_,_loc5_);
      }
      
      private static function specialTaskAcceptable(param1:int) : Boolean
      {
         if(param1 == 1730)
         {
            if(ClientConfig.fromGameId == CompanyGameId.SEER_2)
            {
               return true;
            }
            return false;
         }
         if(TEAM_TASK_ARRAY.indexOf(param1) != -1 && MainManager.actorInfo.fightTeamId <= 0)
         {
            return false;
         }
         if(param1 == 1331 && !MainManager.actorInfo.isAdvanced)
         {
            return false;
         }
         if(param1 == 1921 && !MainManager.actorInfo.isAdvanced)
         {
            return false;
         }
         return true;
      }
      
      private static function isChain(param1:uint) : Boolean
      {
         var _loc2_:String = null;
         var _loc3_:Array = null;
         var _loc4_:uint = 0;
         var _loc5_:CurrentChainTaskInfo = null;
         var _loc6_:int = 0;
         if(TasksXMLInfo.getType(param1) == TASK_TYPE_CHAIN)
         {
            if(_masterChainMap.containsKey(param1))
            {
               return false;
            }
            _loc2_ = TasksXMLInfo.getRingTaskCountLimit(param1);
            if(_loc2_ != "")
            {
               _loc3_ = _loc2_.split(",");
               _loc4_ = ActivityExchangeTimesManager.getTimes(_loc3_[0]);
               if(ActivityExchangeTimesManager.getTimes(_loc3_[0]) >= _loc3_[1])
               {
                  return false;
               }
            }
         }
         if(TasksXMLInfo.getType(param1) == TASK_TYPE_CHAIN_SLAVE)
         {
            _loc5_ = getChainParentTask(param1);
            if(_loc5_ == null)
            {
               return false;
            }
            _loc6_ = _loc5_.taskCurrentArray.indexOf(param1);
            if(_loc6_ == 0)
            {
               return true;
            }
            if(getTaskStatus(_loc5_.taskCurrentArray[_loc6_ - 1]) == COMPLETE)
            {
               return true;
            }
            return false;
         }
         return true;
      }
      
      private static function isSecretMapTaskCanAccept(param1:int) : Boolean
      {
         var _loc5_:int = 0;
         if(TasksXMLInfo.getType(param1) != TASK_TYPE_SECRET_MAP)
         {
            return true;
         }
         if(isAlreadyHaveSecretMapTask())
         {
            return false;
         }
         if(getTaskTodayComplereNum(param1) > 0)
         {
            return false;
         }
         var _loc2_:int = int(TasksXMLInfo.getTaskLevel(param1));
         var _loc3_:int = int(TasksXMLInfo.getMaxTaskLevel(param1));
         var _loc4_:int = int(MainManager.actorInfo.lv);
         if(_loc3_ == 0)
         {
            _loc5_ = _loc4_ - _loc2_;
            if(_loc5_ >= 0 && _loc5_ <= 9)
            {
               return true;
            }
         }
         else if(_loc4_ >= _loc2_ && _loc4_ <= _loc3_)
         {
            return true;
         }
         return false;
      }
      
      private static function isAlreadyHaveSecretMapTask() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:Array = taskHash.getKeys();
         for each(_loc2_ in _loc1_)
         {
            if(TasksXMLInfo.getType(_loc2_) == TASK_TYPE_SECRET_MAP)
            {
               return true;
            }
         }
         return false;
      }
      
      private static function isTaskLvEnough(param1:int) : Boolean
      {
         var _loc5_:int = 0;
         var _loc6_:uint = 0;
         var _loc7_:int = 0;
         var _loc2_:Boolean = false;
         var _loc3_:uint = TasksXMLInfo.getRoleLevel(param1);
         var _loc4_:uint = TasksXMLInfo.getDragonRoleLevel(param1);
         if(_loc4_ != 0 && MainManager.roleType == Constant.ROLE_TYPE_DARGON)
         {
            _loc3_ = _loc4_;
         }
         if(isBranchlineTask(param1) && param1 >= 1648 && param1 <= 1717)
         {
            if(MainManager.actorInfo.lv >= _loc3_)
            {
               _loc5_ = MainManager.actorInfo.lv - _loc3_;
               if(_loc5_ >= 0 && _loc5_ <= 4)
               {
                  _loc2_ = true;
               }
            }
         }
         else
         {
            if(TEAM_TASK_ARRAY.indexOf(param1) != -1)
            {
               for each(_loc6_ in TEAM_TASK_ARRAY)
               {
                  if(isAccepted(_loc6_))
                  {
                     return false;
                  }
               }
               if(param1 == 5021)
               {
                  return MainManager.actorInfo.lv >= 95;
               }
               if(MainManager.actorInfo.lv >= _loc3_ + 5 && MainManager.actorInfo.lv < _loc3_ + 15)
               {
                  return true;
               }
               return false;
            }
            if(DAILY_CHAIN_ARRAY.indexOf(param1) != -1)
            {
               for each(_loc6_ in DAILY_CHAIN_ARRAY)
               {
                  if(isAccepted(_loc6_))
                  {
                     return false;
                  }
               }
               if(MainManager.actorInfo.lv >= _loc3_ && MainManager.actorInfo.lv < _loc3_ + 10)
               {
                  return true;
               }
               return false;
            }
            _loc7_ = int(TasksXMLInfo.getMaxTaskLevel(param1));
            if(_loc7_ == 0)
            {
               _loc2_ = MainManager.actorInfo.lv >= _loc3_;
            }
            else
            {
               _loc2_ = MainManager.actorInfo.lv >= _loc3_ && MainManager.actorInfo.lv <= _loc7_;
            }
         }
         return _loc2_;
      }
      
      public static function isProcess(param1:uint, param2:uint) : Boolean
      {
         var _loc4_:TaskConditionInfo = null;
         var _loc5_:TaskBufInfo = null;
         var _loc6_:ITasksConfigFun = null;
         var _loc7_:ITasksConfigFun = null;
         if(getTaskStatus(param1) != ALR_ACCEPT)
         {
            return false;
         }
         var _loc3_:TaskConditionListInfo = TasksXMLInfo.getCondition(param1);
         if(_loc3_ != null)
         {
            _loc4_ = _loc3_.conditionList[param2] as TaskConditionInfo;
            _loc5_ = taskHash.getValue(param1);
            _loc6_ = _loc5_.conditionFuncs[param2];
            if(_loc6_ == null || _loc6_.isComplete)
            {
               return false;
            }
            if(_loc4_.parent != "")
            {
               _loc7_ = _loc5_.conditionFuncs[uint(_loc4_.parent)];
               if(!_loc7_.isComplete)
               {
                  return false;
               }
            }
            return true;
         }
         return false;
      }
      
      public static function getTaskTran(param1:int) : String
      {
         var _loc2_:String = null;
         var _loc4_:TaskConditionListInfo = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:TaskConditionInfo = null;
         var _loc3_:TaskConfigInfo = TasksXMLInfo.getTaskConfigInfoByID(param1);
         if(isAcceptable(param1))
         {
            if(Boolean(_loc3_) && _loc3_.startNpc > 0)
            {
               _loc2_ = TransportType.NPC + "_" + _loc3_.startNpc;
            }
            else
            {
               _loc2_ = _loc3_.startTran;
            }
         }
         else if(isReady(param1))
         {
            if(Boolean(_loc3_) && _loc3_.endNpc > 0)
            {
               _loc2_ = TransportType.NPC + "_" + _loc3_.endNpc;
            }
            else
            {
               _loc2_ = _loc3_.endTran;
            }
         }
         else if(isAccepted(param1))
         {
            _loc4_ = TasksXMLInfo.getCondition(param1);
            if(_loc4_ != null)
            {
               _loc5_ = int(_loc4_.conditionList.length);
               _loc6_ = 0;
               while(_loc6_ < _loc5_)
               {
                  if(isProcess(param1,_loc6_))
                  {
                     _loc7_ = _loc4_.conditionList[_loc6_] as TaskConditionInfo;
                     if(_loc7_)
                     {
                        _loc2_ = _loc7_.tran;
                        break;
                     }
                  }
                  _loc6_++;
               }
            }
         }
         return _loc2_;
      }
      
      public static function transferToTask(param1:int) : void
      {
         var _loc2_:String = getTaskTran(param1);
         if(_loc2_)
         {
            CityMap.instance.tranChangeMapByStr(_loc2_);
         }
      }
      
      public static function isReady(param1:uint) : Boolean
      {
         if(getTaskStatus(param1) != ALR_ACCEPT)
         {
            return false;
         }
         if(isOutModedReady(param1))
         {
            return true;
         }
         if(TasksXMLInfo.getType(param1) == 5 && _masterChainMap.containsKey(param1))
         {
            return isChainTaskReady(param1);
         }
         return isNoramTaskReady(param1);
      }
      
      public static function isOutModedReady(param1:uint) : Boolean
      {
         if(isOutModedFinish(param1) && isAccepted(param1))
         {
            return true;
         }
         return false;
      }
      
      public static function isOutModedFinish(param1:uint) : Boolean
      {
         return TasksXMLInfo.isOutmodedTask(param1);
      }
      
      private static function isNoramTaskReady(param1:int) : Boolean
      {
         var _loc6_:ITasksConfigFun = null;
         var _loc2_:TaskBufInfo = taskHash.getValue(param1);
         var _loc3_:Array = _loc2_.conditionFuncs;
         var _loc4_:int = int(_loc3_.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = _loc3_[_loc5_];
            if((Boolean(_loc6_)) && Boolean(!_loc6_.isComplete) && !_loc6_.isSkip)
            {
               return false;
            }
            _loc5_++;
         }
         return true;
      }
      
      private static function isChainTaskReady(param1:int) : Boolean
      {
         var _loc2_:CurrentChainTaskInfo = null;
         var _loc3_:int = 0;
         if(_masterChainMap.containsKey(param1))
         {
            _loc2_ = _masterChainMap.getValue(param1);
            _loc3_ = int(_loc2_.taskCurrentArray.length);
            if(isCompleted(_loc2_.taskCurrentArray[_loc2_.taskCurrentArray.length - 1]))
            {
               return true;
            }
         }
         return false;
      }
      
      public static function isCompleted(param1:uint) : Boolean
      {
         return getTaskStatus(param1) == COMPLETE;
      }
      
      public static function isAccepted(param1:uint) : Boolean
      {
         return getTaskStatus(param1) == ALR_ACCEPT;
      }
      
      public static function isDailyAcceptabel() : Boolean
      {
         if(isDailyProcess() != 0)
         {
            return false;
         }
         if(_dailyTaskList.length >= _dailyMax)
         {
            return false;
         }
         return true;
      }
      
      public static function isDailyProcess() : uint
      {
         var _loc4_:DailyTaskInfo = null;
         var _loc1_:uint = 0;
         var _loc2_:uint = _dailyTaskList.length;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = _dailyTaskList[_loc3_];
            if(_loc4_.taskState == DailyTaskInfo.STATE_PROCESS)
            {
               _loc1_ = _loc4_.taskID;
               break;
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      public static function getCurrentChainProcess(param1:uint) : uint
      {
         var _loc2_:CurrentChainTaskInfo = _masterChainMap.getValue(param1);
         if(_loc2_ == null)
         {
            return 0;
         }
         return _loc2_.taskCurrentID;
      }
      
      public static function getCurrentChainNum(param1:int) : uint
      {
         var _loc2_:CurrentChainTaskInfo = _masterChainMap.getValue(param1);
         if(_loc2_ == null)
         {
            return 0;
         }
         return _loc2_.taskCurrentChainNum;
      }
      
      public static function getCurrentChainParentArr() : Array
      {
         return _masterChainMap.getKeys();
      }
      
      public static function getCurrentChainArray(param1:uint) : Array
      {
         var _loc2_:CurrentChainTaskInfo = _masterChainMap.getValue(param1);
         if(_loc2_ == null)
         {
            return null;
         }
         return _loc2_.taskCurrentArray;
      }
      
      public static function getChainParentTask(param1:uint) : CurrentChainTaskInfo
      {
         var _loc3_:CurrentChainTaskInfo = null;
         var _loc2_:Array = _masterChainMap.getValues();
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_.taskCurrentArray.indexOf(param1) != -1)
            {
               return _loc3_;
            }
         }
         return null;
      }
      
      public static function getChainParentTaskID(param1:uint) : uint
      {
         return getChainParentTask(param1).taskCurrentParentID;
      }
      
      public static function getMasterTask(param1:uint) : CurrentChainTaskInfo
      {
         return _masterChainMap.getValue(param1);
      }
      
      public static function isForeFiveDailyTask() : Boolean
      {
         if(_dailyTaskList.length <= 5)
         {
            return true;
         }
         return false;
      }
      
      public static function isDailyTask(param1:int) : Boolean
      {
         var _loc2_:TaskConfigInfo = TasksXMLInfo.getTaskConfigInfoByID(param1);
         if(Boolean(_loc2_) && _loc2_.type == TASK_TYPE_DAILY)
         {
            return true;
         }
         return false;
      }
      
      private static function initTaskListen() : void
      {
         taskHash.eachValue(function(param1:TaskBufInfo):void
         {
            taskSetup(param1,false);
         });
      }
      
      private static function taskSetup(param1:TaskBufInfo, param2:Boolean = true) : void
      {
         var _loc4_:int = 0;
         var _loc6_:TaskConditionInfo = null;
         var _loc7_:ITasksConfigFun = null;
         var _loc8_:ITasksConfigFun = null;
         var _loc3_:TaskConditionListInfo = TasksXMLInfo.getCondition(param1.taskId);
         // OFFLINE-PATCH(里程碑5)：taskSetup diag —— 531 条件功能类是否创建
         if(param1.taskId == 531)
         {
            flash.external.ExternalInterface.call("__diag","TASKSETUP 531 cond=" + (_loc3_ == null ? "null" : _loc3_.conditionList.length) + " process=" + (_loc3_ == null ? "" : _loc3_.conditionList[0].process));
         }
         if(_loc3_ == null)
         {
            return;
         }
         var _loc5_:int = int(_loc3_.conditionList.length);
         _loc4_ = 0;
         while(_loc4_ < _loc5_)
         {
            _loc6_ = _loc3_.conditionList[_loc4_] as TaskConditionInfo;
            _loc7_ = setupListener(param1.taskId,_loc4_,_loc6_.process,_loc6_.params);
            param1.conditionFuncs[_loc4_] = _loc7_;
            _loc4_++;
         }
         _loc5_ = int(param1.conditionFuncs.length);
         _loc4_ = 0;
         while(_loc4_ < _loc5_)
         {
            _loc8_ = param1.conditionFuncs[_loc4_];
            if(isProcess(param1.taskId,_loc4_))
            {
               _loc8_.init(param2);
            }
            _loc4_++;
         }
      }
      
      private static function setupListener(param1:uint, param2:uint, param3:String, param4:String) : ITasksConfigFun
      {
         var _loc6_:ITasksConfigFun = null;
         var _loc5_:Class = Utils.getClass(PATH + param3);
         if(_loc5_)
         {
            _loc6_ = new _loc5_() as ITasksConfigFun;
            if(_loc6_)
            {
               _loc6_.setup(param1,param2,param4,TasksXMLInfo.getProSkip(param1,param2) == "1");
               return _loc6_;
            }
         }
         else
         {
            Logger.error(null,"没有找到对应的任务功能类");
         }
         return null;
      }
      
      public static function accept(param1:uint, param2:Boolean = false, param3:uint = 2201) : void
      {
         var _loc4_:SocketLoader = null;
         if(isAcceptable(param1))
         {
            _loc4_ = new SocketLoader(param3);
            _loc4_.extData = new TaskInfo(param1);
            Logger.debug(null,"accept task id:" + param1);
            acceptListener = Delegate.create(onAcceptServer,param2);
            _loc4_.addEventListener(SocketLoader.COMPLETE,acceptListener);
            _loc4_.load(param1);
         }
         else if(!isCountAccept())
         {
            AlertManager.showSimpleAlarm(CoreLanguageDefine.TASKSMANAGER_CHARACTER_COLLECTION[3]);
         }
      }
      
      private static function onAcceptServer(param1:SocketEvent, param2:Boolean) : void
      {
         var _loc10_:int = 0;
         var _loc11_:String = null;
         var _loc12_:Array = null;
         if(param1.headInfo.error != 0)
         {
            Logger.error(null,"接受任务出错：" + param1.headInfo.error);
            return;
         }
         var _loc3_:SocketLoader = param1.target as SocketLoader;
         var _loc4_:TaskInfo = _loc3_.extData as TaskInfo;
         _loc3_.removeEventListener(SocketLoader.COMPLETE,acceptListener);
         _loc3_.destroy();
         var _loc5_:ByteArray = param1.data as ByteArray;
         var _loc6_:uint = _loc5_.readUnsignedInt();
         var _loc7_:uint = 0;
         if(_loc5_.bytesAvailable >= 4)
         {
            _loc7_ = _loc5_.readUnsignedInt();
         }
         if(_loc4_.id != _loc6_)
         {
            _loc4_.id = _loc6_;
         }
         var _loc8_:CurrentChainTaskInfo = new CurrentChainTaskInfo();
         if(_loc7_ != 0)
         {
            _loc8_.taskCurrentParentID = _loc6_;
            _loc8_.setGroupId(_loc7_);
            _masterChainMap.add(_loc6_,_loc8_);
         }
         if(TasksXMLInfo.getType(_loc6_) == 6)
         {
            _loc8_ = getChainParentTask(_loc6_);
            if(_loc8_ != null && _loc8_.taskCurrentID == 0)
            {
               _loc10_ = _loc8_.taskCurrentArray.indexOf(_loc6_);
               _loc8_.taskCurrentID = _loc6_;
               _loc8_.taskCurrentChainNum = _loc10_ + 1;
            }
         }
         setTaskStatus(_loc4_.id,ALR_ACCEPT);
         addBufInfo(_loc4_.id);
         flash.external.ExternalInterface.call("__diag","ACCEPTSRV " + _loc4_.id + " step1 setStatus+addBuf ok");
         dispatchEvent(TaskEvent.ACCEPT,_loc4_.id);
         flash.external.ExternalInterface.call("__diag","ACCEPTSRV " + _loc4_.id + " step2 dispatch ok");
         if(isMainLineTask(_loc4_.id))
         {
            lastTask = _loc4_.id;
         }
         else
         {
            lastTask = 0;
         }
         SightManager.refreshTaskSign();
         flash.external.ExternalInterface.call("__diag","ACCEPTSRV " + _loc4_.id + " step3 sight ok");
         var _loc9_:TaskConfigInfo = TasksXMLInfo.getTaskConfigInfoByID(_loc4_.id);
         if(_loc9_)
         {
            flash.external.ExternalInterface.call("__diag","ACCEPTSRV " + _loc4_.id + " cfg alert=" + _loc9_.alert + " startTip=" + _loc9_.startTip + " autoStartTran=" + _loc9_.autoStartTran);
            _loc11_ = _loc9_.alert;
            if(_loc11_ != null && _loc11_ != "")
            {
               AlertManager.showTaskReciveAlarm(CoreLanguageDefine.TASKSMANAGER_CHARACTER_COLLECTION[5],ClientConfig.getTaskIcon(_loc4_.id));
            }
            if(_loc9_.startTip)
            {
               TextAlert.show(_loc9_.startTip);
            }
            if(_loc9_.autoStartTran)
            {
               CityMap.instance.tranChangeMapByStr(_loc9_.autoStartTran);
            }
         }
         if(_loc7_ != 0)
         {
            _loc12_ = RingTaskXMLInfo.getSlaveTask(_loc6_,_loc7_);
            flash.external.ExternalInterface.call("__diag","ACCEPTSRV " + _loc4_.id + " group=" + _loc7_ + " slave=" + (_loc12_ == null ? "null" : _loc12_.join(",")));
            accept(_loc12_[0]);
         }
         if(param2 == false)
         {
            if(_loc9_)
            {
               if(_loc9_.autoStartTran != null && _loc9_.autoStartTran != "")
               {
                  CityMap.instance.tranChangeMapByStr(_loc9_.autoStartTran);
               }
            }
         }
         // OFFLINE-PATCH(里程碑5)：531 接取后自动打开五日豪礼面板（触发 OPEN_MODULE → MODSHOW → 完成）
         if(_loc4_.id == 531)
         {
            setTimeout(function():void
            {
               flash.external.ExternalInterface.call("__diag","AUTO531 open FiveGiftPanel");
               ModuleManager.turnAppModule("FiveGiftPanel");
            },800);
         }
         flash.external.ExternalInterface.call("__diag","ACCEPTSRV " + _loc4_.id + " end ok");
         _loc4_ = null;
         param1 = null;
      }
      
      public static function acceptDaily() : void
      {
         if(isDailyAcceptabel())
         {
            SocketConnection.addCmdListener(CommandID.DAILY_TASK_ACCEPT,onAcceptServerDaily);
            SocketConnection.send(CommandID.DAILY_TASK_ACCEPT);
         }
      }
      
      public static function canAcceptBonusDailyTask() : Boolean
      {
         return _dailyTaskList.length == _dailyMax && canGetBonusTask();
      }
      
      public static function acceptBonusDailyTask() : void
      {
         SocketConnection.addCmdListener(CommandID.DAILY_TASK_ACCEPT,onAcceptServerDaily);
         SocketConnection.send(CommandID.DAILY_TASK_ACCEPT);
      }
      
      private static function canGetBonusTask() : Boolean
      {
         var _loc3_:DailyTaskInfo = null;
         var _loc1_:int = int(_dailyTaskList.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = _dailyTaskList[_loc2_] as DailyTaskInfo;
            if(_loc3_.taskState == DailyTaskInfo.STATE_QUIT)
            {
               return false;
            }
            _loc2_++;
         }
         return true;
      }
      
      private static function onAcceptServerDaily(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.DAILY_TASK_ACCEPT,onAcceptServerDaily);
         if(param1.headInfo.error != 0)
         {
            Logger.error(null,"接受任务出错：" + param1.headInfo.error);
         }
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         if(_loc3_ == 0)
         {
            AlertManager.showSimpleAlarm(CoreLanguageDefine.TASKSMANAGER_CHARACTER_COLLECTION[6]);
            return;
         }
         _dailyTaskList.push(new DailyTaskInfo(_loc3_,DailyTaskInfo.STATE_PROCESS));
         setTaskStatus(_loc3_,ALR_ACCEPT);
         addBufInfo(_loc3_);
         dispatchEvent(TaskEvent.ACCEPT,_loc3_);
         lastTask = 0;
         SightManager.refreshTaskSign();
         dispatchEvent(TaskEvent.OPEN,_loc3_);
      }
      
      public static function exeTaskPro(param1:uint, param2:int = -1, param3:int = -1) : void
      {
         var _loc6_:TaskConditionInfo = null;
         var _loc9_:ITasksConfigFun = null;
         if(-1 != param2)
         {
            if(getTaskProStatus(param1,param2) != STEP_PROCESS)
            {
               return;
            }
         }
         if(TasksManager.isReady(param1))
         {
            TextAlert.show(TasksXMLInfo.getName(param1) + TextFormatUtil.getRedText(CoreLanguageDefine.TASKSMANAGER_CHARACTER_COLLECTION[7]));
         }
         var _loc4_:TaskBufInfo = taskHash.getValue(param1);
         var _loc5_:TaskConditionListInfo = TasksXMLInfo.getCondition(param1);
         var _loc7_:int = int(_loc5_.conditionList.length);
         var _loc8_:int = 0;
         while(_loc8_ < _loc7_)
         {
            _loc6_ = _loc5_.conditionList[_loc8_] as TaskConditionInfo;
            if(param3 != -1 && (_loc6_.parent != "" && parseInt(_loc6_.parent) == param3) || param2 != -1 && _loc6_.id == param2)
            {
               _loc9_ = _loc4_.conditionFuncs[_loc8_];
               _loc9_.init(true);
            }
            _loc8_++;
         }
         SightManager.refreshTaskSign();
      }
      
      public static function taskProComplete(param1:uint, param2:uint, param3:Boolean = true) : void
      {
         var _loc4_:TaskConditionListInfo = null;
         var _loc5_:TaskBufInfo = null;
         var _loc6_:TaskConditionInfo = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:ITasksConfigFun = null;
         if(getTaskProStatus(param1,param2) != STEP_PROCESS)
         {
            return;
         }
         setTaskProStatus(param1,param2,STEP_COMPLETE);
         if(TasksManager.isReady(param1))
         {
            TextAlert.show(TasksXMLInfo.getName(param1) + TextFormatUtil.getRedText(CoreLanguageDefine.TASKSMANAGER_CHARACTER_COLLECTION[7]));
         }
         if(param3)
         {
            _loc4_ = TasksXMLInfo.getCondition(param1);
            _loc5_ = taskHash.getValue(param1);
            _loc7_ = int(_loc4_.conditionList.length);
            _loc8_ = 0;
            while(_loc8_ < _loc7_)
            {
               _loc6_ = _loc4_.conditionList[_loc8_] as TaskConditionInfo;
               if(_loc6_.parent != "" && uint(_loc6_.parent) == param2)
               {
                  _loc9_ = _loc5_.conditionFuncs[_loc8_];
                  _loc9_.init(param3);
               }
               _loc8_++;
            }
            _loc6_ = _loc4_.conditionList[param2] as TaskConditionInfo;
            if(_loc6_.alert != "")
            {
               AlertManager.showSimpleAlarm(_loc6_.alert);
            }
         }
         SightManager.refreshTaskSign();
      }
      
      public static function taskComplete(param1:uint, param2:uint = 1) : void
      {
         var _loc3_:String = null;
         var _loc4_:Array = null;
         var _loc5_:String = null;
         var _loc6_:uint = 0;
         if(getTaskStatus(param1) == ALR_ACCEPT)
         {
            _loc3_ = TasksXMLInfo.getPreStepForComplete(param1);
            if(_loc3_ != "")
            {
               _loc4_ = _loc3_.split(",");
               _loc5_ = _loc4_[0].split("_")[1];
               _loc6_ = uint(_loc4_[1]);
               ModuleManager.turnAppModule(_loc5_,"",{
                  "taskID":param1,
                  "summonType":_loc6_
               });
            }
            else
            {
               sendCompleteTask(param1,param2);
            }
         }
      }
      
      public static function summonTaskComplete(param1:uint, param2:uint = 0) : void
      {
         sendCompleteTask(param1,1,param2);
      }
      
      public static function quit(param1:uint) : void
      {
         var _loc2_:SocketLoader = null;
         Logger.debug(null,"task quit request:" + param1);
         if(getTaskStatus(param1) == ALR_ACCEPT)
         {
            if(TasksXMLInfo.getType(param1) == 6)
            {
               param1 = getChainParentTask(param1).taskCurrentParentID;
            }
            _loc2_ = new SocketLoader(CommandID.TASK_QUIT);
            _loc2_.extData = new TaskInfo(param1);
            _loc2_.addEventListener(SocketLoader.COMPLETE,onQuitServer);
            _loc2_.load(param1);
         }
      }
      
      private static function onQuitServer(param1:SocketEvent) : void
      {
         var _loc4_:CurrentChainTaskInfo = null;
         var _loc5_:int = 0;
         var _loc6_:uint = 0;
         Logger.debug(null,"放弃任务成功");
         var _loc2_:SocketLoader = param1.target as SocketLoader;
         var _loc3_:TaskInfo = _loc2_.extData as TaskInfo;
         _loc2_.removeEventListener(SocketLoader.COMPLETE,onQuitServer);
         _loc2_.destroy();
         if(TasksXMLInfo.getType(_loc3_.id) == 5)
         {
            _loc4_ = _masterChainMap.getValue(_loc3_.id);
            _loc5_ = 0;
            while(_loc5_ < _loc4_.taskCurrentArray.length)
            {
               setTaskStatus(_loc4_.taskCurrentArray[_loc5_],UN_ACCEPT);
               _loc5_++;
            }
            _loc4_.destroy();
            _masterChainMap.remove(_loc3_.id);
         }
         setTaskStatus(_loc3_.id,UN_ACCEPT);
         removeBufInfo(_loc3_.id,false);
         if(isDailyTask(_loc3_.id))
         {
            _loc6_ = dailyQuit();
         }
         dispatchEvent(TaskEvent.QUIT,_loc3_.id);
         SightManager.refreshTaskSign();
      }
      
      private static function dailyQuit() : uint
      {
         var _loc4_:DailyTaskInfo = null;
         var _loc1_:uint = 0;
         var _loc2_:uint = _dailyTaskList.length;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = _dailyTaskList[_loc3_];
            if(_loc4_.taskState == DailyTaskInfo.STATE_PROCESS)
            {
               _loc1_ = _loc4_.taskID;
               _loc4_.taskState = DailyTaskInfo.STATE_QUIT;
               break;
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      public static function getTaskStatus(param1:uint) : uint
      {
         if(param1 < 1)
         {
            param1 = 1;
         }
         var _loc2_:uint = param1 - 1;
         return taskList[_loc2_];
      }
      
      public static function setTaskStatus(param1:uint, param2:uint) : void
      {
         taskList[param1 - 1] = param2;
      }
      
      public static function getTasksByType(param1:int) : Array
      {
         var _loc4_:int = 0;
         var _loc2_:Array = taskHash.getKeys();
         var _loc3_:Array = [];
         for each(_loc4_ in _loc2_)
         {
            if(TasksXMLInfo.getType(_loc4_) == param1)
            {
               _loc3_.push(_loc4_);
            }
         }
         return _loc3_;
      }
      
      public static function setTaskTime(param1:uint, param2:uint) : void
      {
         taskTimeList[param1 - 1] = param2;
      }
      
      public static function getTaskTime(param1:uint) : uint
      {
         if(param1 < 1)
         {
            param1 = 1;
         }
         var _loc2_:uint = param1 - 1;
         return taskTimeList[_loc2_];
      }
      
      public static function getDailyTaskStatus(param1:uint) : uint
      {
         var _loc4_:DailyTaskInfo = null;
         var _loc2_:uint = _dailyTaskList.length;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = _dailyTaskList[_loc3_];
            if(_loc4_.taskID == param1)
            {
               return _loc4_.taskState;
            }
            _loc3_++;
         }
         return DailyTaskInfo.STATE_QUIT;
      }
      
      public static function addBufInfo(param1:uint) : void
      {
         var _loc2_:TaskBufInfo = new TaskBufInfo();
         _loc2_.create(param1);
         taskHash.add(param1,_loc2_);
         taskSetup(_loc2_);
      }
      
      public static function removeBufInfo(param1:uint, param2:Boolean) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:ITasksConfigFun = null;
         var _loc3_:TaskBufInfo = taskHash.getValue(param1);
         if(_loc3_)
         {
            _loc4_ = int(_loc3_.conditionFuncs.length);
            _loc5_ = 0;
            while(_loc5_ < _loc4_)
            {
               _loc6_ = _loc3_.conditionFuncs[_loc5_];
               if(param2)
               {
                  _loc6_.taskComplete();
               }
               _loc6_.uninit();
               _loc5_++;
            }
            taskHash.remove(param1);
         }
      }
      
      public static function resetBufInfo(param1:uint) : void
      {
         var _loc2_:TaskBufInfo = taskHash.getValue(param1);
         if(_loc2_)
         {
            _loc2_.resetClientBytes();
            SocketConnection.addCmdListener(CommandID.TASK_ADD_BUF,onTaskAddBuf);
            SocketConnection.send(CommandID.TASK_ADD_BUF,param1,_loc2_.clientBuf);
         }
      }
      
      public static function getTaskBufInfo(param1:uint) : TaskBufInfo
      {
         return taskHash.getValue(param1);
      }
      
      public static function getTaskProStatus(param1:uint, param2:uint) : uint
      {
         var _loc3_:TaskBufInfo = taskHash.getValue(param1);
         if(_loc3_)
         {
            return _loc3_.readClientBuf(param2 * 4);
         }
         return 0;
      }
      
      public static function getTaskProBytes(param1:uint, param2:uint) : ByteArray
      {
         var _loc3_:TaskBufInfo = taskHash.getValue(param1);
         if(_loc3_)
         {
            return _loc3_.readClientProBytes(param2);
         }
         return null;
      }
      
      public static function isTaskProComplete(param1:uint, param2:uint) : Boolean
      {
         var _loc4_:ITasksConfigFun = null;
         var _loc3_:TaskBufInfo = taskHash.getValue(param1);
         if(_loc3_)
         {
            _loc4_ = _loc3_.conditionFuncs[param2];
            if(_loc4_)
            {
               return _loc4_.isComplete;
            }
         }
         return false;
      }
      
      public static function setTaskProStatus(param1:uint, param2:uint, param3:uint, param4:Boolean = true) : void
      {
         var _loc5_:TaskBufInfo = taskHash.getValue(param1);
         if(_loc5_)
         {
            _loc5_.writeClientBuf(param3,param2 * 4);
            if(param4)
            {
               SocketConnection.addCmdListener(CommandID.TASK_ADD_BUF,onTaskAddBuf);
               SocketConnection.send(CommandID.TASK_ADD_BUF,param1,_loc5_.clientBuf);
            }
         }
         dispatchEvent(TaskEvent.PRO_COMPLETE,_loc5_.taskId,param2);
      }
      
      public static function setTaskProBytes(param1:uint, param2:uint, param3:ByteArray, param4:Boolean = true) : void
      {
         var _loc5_:TaskBufInfo = taskHash.getValue(param1);
         if(_loc5_)
         {
            _loc5_.writeClientProBytes(param2,param3);
            if(param4)
            {
               SocketConnection.addCmdListener(CommandID.TASK_ADD_BUF,onTaskAddBuf);
               SocketConnection.send(CommandID.TASK_ADD_BUF,param1,_loc5_.clientBuf);
            }
            dispatchEvent(TaskEvent.PRO_CHANGE,param1,param2);
         }
      }
      
      private static function onTaskAddBuf(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.TASK_ADD_BUF,onTaskAddBuf);
      }
      
      private static function sendCompleteTask(param1:uint, param2:uint, param3:uint = 0) : void
      {
         var _loc4_:int = int(TasksXMLInfo.getType(param1));
         var _loc5_:int = int(CommandID.TASK_COMPLETE);
         if(_loc4_ == 12 || _loc4_ == 13 || _loc4_ == 14 || _loc4_ == 15)
         {
            _loc5_ = int(CommandID.TASK_ACTIVITY_COMPLETE);
         }
         var _loc6_:SocketLoader = new SocketLoader(_loc5_);
         var _loc7_:TaskInfo = new TaskInfo(param1);
         _loc7_.rewardType = param2;
         _loc6_.extData = _loc7_;
         _loc6_.addEventListener(SocketLoader.COMPLETE,onCompleteTaskServer);
         if(_loc5_ == CommandID.TASK_ACTIVITY_COMPLETE)
         {
            _loc6_.load(param1);
         }
         else
         {
            _loc6_.load(param1,param2,param3);
         }
      }
      
      private static function onCompleteTaskServer(param1:SocketEvent) : void
      {
         var _loc5_:int = 0;
         var _loc9_:Object = null;
         var _loc10_:Object = null;
         var _loc11_:SingleEquipInfo = null;
         var _loc12_:CurrentChainTaskInfo = null;
         var _loc13_:uint = 0;
         var _loc14_:String = null;
         var _loc15_:Array = null;
         var _loc16_:int = 0;
         var _loc17_:Array = null;
         var _loc18_:String = null;
         var _loc2_:SocketLoader = param1.target as SocketLoader;
         var _loc3_:TaskInfo = _loc2_.extData as TaskInfo;
         _loc2_.removeEventListener(SocketLoader.COMPLETE,onCompleteTaskServer);
         _loc2_.destroy();
         var _loc4_:TaskCompleteInfo = param1.data as TaskCompleteInfo;
         var _loc6_:int = int(_loc4_.itemList.length);
         _loc5_ = 0;
         while(_loc5_ < _loc6_)
         {
            _loc9_ = _loc4_.itemList[_loc5_];
            ItemManager.addItem(_loc9_.itemID,_loc9_.itemCount);
            _loc5_++;
         }
         _loc6_ = int(_loc4_.equipList.length);
         _loc5_ = 0;
         while(_loc5_ < _loc6_)
         {
            _loc10_ = _loc4_.equipList[_loc5_];
            _loc11_ = new SingleEquipInfo();
            _loc11_.itemID = _loc10_.equipID;
            _loc11_.leftTime = _loc10_.onlyID;
            _loc11_.duration = ItemXMLInfo.getDuration(_loc11_.itemID) * 50;
            ItemManager.addEquip(_loc11_);
            _loc5_++;
         }
         if(_masterChainMap.containsKey(_loc4_.taskID))
         {
            setTaskStatus(_loc4_.taskID,UN_ACCEPT);
            _loc12_ = _masterChainMap.getValue(_loc4_.taskID);
            _loc13_ = _loc12_.taskCurrentArray.length;
            _loc5_ = 0;
            while(_loc5_ < _loc13_)
            {
               setTaskStatus(_loc12_.taskCurrentArray[_loc5_],UN_ACCEPT);
               _loc5_++;
            }
            _loc12_.destroy();
            _masterChainMap.remove(_loc4_.taskID);
            _loc14_ = TasksXMLInfo.getRingTaskCountLimit(_loc4_.taskID);
            if(_loc14_ != "")
            {
               ActivityExchangeTimesManager.updataTimesByOnce(_loc14_.split(",")[0]);
            }
         }
         else if(_loc4_.taskID == 3004 || param1.headInfo.commandID == CommandID.TASK_ACTIVITY_COMPLETE && TasksXMLInfo.getType(_loc4_.taskID) != 15)
         {
            setTaskStatus(_loc4_.taskID,UN_ACCEPT);
         }
         else
         {
            setTaskStatus(_loc4_.taskID,COMPLETE);
         }
         if(TasksXMLInfo.getType(_loc4_.taskID) == TASK_TYPE_CHAIN_SLAVE)
         {
            _loc15_ = _masterChainMap.getValues();
            for each(_loc12_ in _loc15_)
            {
               _loc16_ = _loc12_.taskCurrentArray.indexOf(_loc4_.taskID);
               if(_loc16_ != -1)
               {
                  _loc12_.taskCurrentID = 0;
                  break;
               }
            }
            _loc6_ = int(_loc12_.taskCurrentArray.length);
         }
         removeBufInfo(_loc4_.taskID,true);
         if(TasksXMLInfo.getType(_loc3_.id) == TASK_TYPE_SECRET_MAP)
         {
            setTaskStatus(_loc3_.id,UN_ACCEPT);
            _taskCompleteCountMap.add(_loc3_.id,1);
         }
         if(lastTask == _loc4_.taskID)
         {
            lastTask = 0;
         }
         if(isDailyTask(_loc4_.taskID))
         {
            setDailyComplete();
         }
         SightManager.refreshTaskSign();
         MainManager.actorInfo.coins += _loc4_.coin;
         ExpeditionMedalManager.expeditionPoint += _loc4_.expeditionGlory;
         ExpeditionMedalManager.medalPoint += _loc4_.courageMedallion;
         AlertRewardInfo(_loc4_);
         dispatchEvent(TaskEvent.COMPLETE,_loc4_.taskID);
         var _loc7_:uint = TasksXMLInfo.getNextAccept(_loc3_.id);
         if(_loc7_ != 0)
         {
            accept(_loc7_);
         }
         // OFFLINE-PATCH(里程碑5)：519 完成后自动接 531（live 链推进：桩只补 accepted，客户端须自行 accept 才会注册条件）
         if(_loc3_.id == 519)
         {
            setTimeout(function():void
            {
               try
               {
                  if(isAcceptable(531))
                  {
                     accept(531);
                     flash.external.ExternalInterface.call("__diag","AUTO531 accept 531");
                  }
                  else
                  {
                     flash.external.ExternalInterface.call("__diag","AUTO531 not acceptable status=" + getTaskStatus(531));
                  }
               }
               catch(e:*)
               {
                  flash.external.ExternalInterface.call("__diag","AUTO531 ERR " + e.toString());
               }
            },5000);
         }
         // OFFLINE-PATCH(里程碑5)：531 完成后自动接 522（章节面板 GO! 可点但离线自动触发更稳）
         if(_loc3_.id == 531)
         {
            try
            {
               if(isAcceptable(522))
               {
                  accept(522);
               }
               else
               {
                  flash.external.ExternalInterface.call("__diag","AUTO522 not acceptable parent=" + isParentAccept(522) + " lv=" + MainManager.actorInfo.lv);
               }
            }
            catch(e:*)
            {
               flash.external.ExternalInterface.call("__diag","AUTO522 ERR " + e.toString());
            }
         }
         switch(_loc4_.taskID)
         {
            case 7003:
               StatisticsManager.sendHttpStat("魅影之谜","任务id 7003 完成人数",null,MainManager.actorID);
               break;
            case 7004:
               StatisticsManager.sendHttpStat("魅影之谜","任务id 7004 完成人数",null,MainManager.actorID);
         }
         ScreenInfoManager.showTaskComplete();
         var _loc8_:String = TasksXMLInfo.getEndExtraStep(_loc3_.id);
         if(_loc8_ != "")
         {
            _loc17_ = _loc8_.split("|");
            for each(_loc18_ in _loc17_)
            {
               if(_loc18_)
               {
                  CityMap.instance.tranChangeMapByStr(_loc18_);
               }
            }
         }
      }
      
      private static function acceptChain(param1:uint) : void
      {
         var _loc3_:uint = 0;
         var _loc2_:CurrentChainTaskInfo = TasksManager.getChainParentTask(param1);
         if(_loc2_)
         {
            if(_loc2_.taskCurrentArray.length > _loc2_.taskCurrentChainNum)
            {
               _loc3_ = uint(_loc2_.taskCurrentArray[_loc2_.taskCurrentChainNum]);
               TasksManager.accept(_loc3_);
            }
            else
            {
               TasksManager.taskComplete(_loc2_.taskCurrentParentID);
            }
         }
      }
      
      public static function AlertRewardInfo(param1:TaskCompleteInfo) : void
      {
         var _loc2_:int = 0;
         var _loc3_:String = null;
         var _loc4_:String = null;
         if(param1.coin > 0 || param1.sp > 0 || param1.exp > 0 || param1.expeditionGlory > 0 || param1.courageMedallion > 0)
         {
            _loc3_ = CoreLanguageDefine.TASKSMANAGER_CHARACTER_COLLECTION[10];
            if(param1.coin > 0)
            {
               _loc3_ += CoreLanguageDefine.TASKSMANAGER_CHARACTER_COLLECTION[11] + param1.coin.toString();
            }
            if(param1.sp > 0)
            {
               _loc3_ += CoreLanguageDefine.TASKSMANAGER_CHARACTER_COLLECTION[12] + param1.sp.toString();
            }
            if(param1.exp > 0)
            {
               _loc3_ += CoreLanguageDefine.TASKSMANAGER_CHARACTER_COLLECTION[13] + param1.exp.toString();
            }
            if(param1.expeditionGlory > 0)
            {
               _loc3_ += CoreLanguageDefine.TASKSMANAGER_CHARACTER_COLLECTION[14] + param1.expeditionGlory.toString();
            }
            if(param1.courageMedallion > 0)
            {
               _loc3_ += CoreLanguageDefine.TASKSMANAGER_CHARACTER_COLLECTION[15] + param1.courageMedallion.toString();
            }
            TextAlert.show(_loc3_);
         }
         _loc2_ = 0;
         while(_loc2_ < param1.itemList.length)
         {
            if(ItemXMLInfo.getCatID(param1.itemList[_loc2_].itemID) == ItemXMLInfo.SKILLBOOK_CAT)
            {
               _loc4_ = ClientConfig.getItemTypeIcon(ItemXMLInfo.getSkillRole(param1.itemList[_loc2_].itemID));
            }
            else
            {
               _loc4_ = ClientConfig.getItemIcon(param1.itemList[_loc2_].itemID);
            }
            AlertManager.showSimpleItemAlarm(CoreLanguageDefine.TASKSMANAGER_CHARACTER_COLLECTION[10] + int(param1.itemList[_loc2_].itemCount).toString() + CoreLanguageDefine.SPECIAL_CHARACTER[0] + ItemXMLInfo.getName(param1.itemList[_loc2_].itemID),_loc4_);
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < param1.equipList.length)
         {
            AlertManager.showSimpleItemAlarm(CoreLanguageDefine.TASKSMANAGER_CHARACTER_COLLECTION[10] + ItemXMLInfo.getName(param1.equipList[_loc2_].equipID),ClientConfig.getItemIcon(param1.equipList[_loc2_].equipID));
            _loc2_++;
         }
      }
      
      public static function setDailyComplete() : uint
      {
         var _loc4_:DailyTaskInfo = null;
         var _loc1_:uint = 0;
         var _loc2_:uint = _dailyTaskList.length;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = _dailyTaskList[_loc3_];
            if(_loc4_.taskState == DailyTaskInfo.STATE_PROCESS)
            {
               _loc1_ = _loc4_.taskID;
               _loc4_.taskState = DailyTaskInfo.STATE_COMPLETE;
               break;
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      public static function get lastTask() : uint
      {
         return _lastTask;
      }
      
      public static function set lastTask(param1:uint) : void
      {
         _lastTask = param1;
      }
      
      public static function get dailyTaskList() : Array
      {
         return _dailyTaskList;
      }
      
      private static function getED() : EventDispatcher
      {
         if(_ed == null)
         {
            _ed = new EventDispatcher();
         }
         return _ed;
      }
      
      public static function addActionListener(param1:String, param2:String, param3:Function) : void
      {
         if(param2)
         {
            getED().addEventListener(param1 + StringConstants.SIGN + param2.toString(),param3);
         }
         else
         {
            getED().addEventListener(param1,param3);
         }
      }
      
      public static function removeActionListener(param1:String, param2:String, param3:Function) : void
      {
         if(param2)
         {
            getED().removeEventListener(param1 + StringConstants.SIGN + param2.toString(),param3);
         }
         else
         {
            getED().removeEventListener(param1,param3);
         }
      }
      
      public static function dispatchActionEvent(param1:String, param2:*) : void
      {
         var _loc3_:TaskActionEvent = null;
         if(getED().hasEventListener(param1))
         {
            _loc3_ = new TaskActionEvent(param1);
            _loc3_.param = param2;
            getED().dispatchEvent(_loc3_);
         }
         if(hasActionListener(param1,param2))
         {
            getED().dispatchEvent(new TaskActionEvent(param1,param2));
         }
      }
      
      public static function dispatchParamsEvent(param1:String, param2:Object) : void
      {
         var _loc3_:TaskActionEvent = null;
         if(getED().hasEventListener(param1))
         {
            _loc3_ = new TaskActionEvent(param1);
            _loc3_.param = param2;
            getED().dispatchEvent(_loc3_);
         }
      }
      
      public static function hasActionListener(param1:String, param2:String) : Boolean
      {
         return getED().hasEventListener(param1 + StringConstants.SIGN + param2.toString());
      }
      
      public static function addListener(param1:String, param2:Function) : void
      {
         getED().addEventListener(param1,param2);
      }
      
      public static function removeListener(param1:String, param2:Function) : void
      {
         getED().removeEventListener(param1,param2);
      }
      
      public static function dispatchEvent(param1:String, param2:uint, param3:uint = 0) : void
      {
         if(hasListener(param1))
         {
            getED().dispatchEvent(new TaskEvent(param1,param2,param3));
         }
      }
      
      public static function hasListener(param1:String) : Boolean
      {
         return getED().hasEventListener(param1);
      }
      
      public static function addCommonListener(param1:String, param2:Function) : void
      {
         getED().addEventListener(param1,param2);
      }
      
      public static function removeCommonListener(param1:String, param2:Function) : void
      {
         getED().removeEventListener(param1,param2);
      }
      
      public static function dispatchCommonEvent(param1:String, param2:* = null) : void
      {
         if(hasListener(param1))
         {
            getED().dispatchEvent(new TaskCommonEvent(param1,param2));
         }
      }
      
      public static function hasCommonListener(param1:String) : Boolean
      {
         return getED().hasEventListener(param1);
      }
      
      public static function isMainLineTask(param1:int) : Boolean
      {
         return comparTaskType(param1,TASK_TYPE_MAINLINE);
      }
      
      public static function isBranchlineTask(param1:int) : Boolean
      {
         return comparTaskType(param1,TASK_TYPE_BRANCHLINE);
      }
      
      public static function isOperAtionsTask(param1:int) : Boolean
      {
         return comparTaskType(param1,TASK_TYPE_OPERATIONS) || comparTaskType(param1,TASK_TYPE_OPERATIONS_2);
      }
      
      private static function comparTaskType(param1:int, param2:int) : Boolean
      {
         var _loc3_:TaskConfigInfo = TasksXMLInfo.getTaskConfigInfoByID(param1);
         if(Boolean(_loc3_) && _loc3_.type == param2)
         {
            return true;
         }
         return false;
      }
      
      public static function isRoleCanAccept(param1:int) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc5_:Array = null;
         var _loc3_:uint = MainManager.actorInfo.roleType;
         var _loc4_:TaskConfigInfo = TasksXMLInfo.getTaskConfigInfoByID(param1);
         if(_loc4_)
         {
            _loc5_ = _loc4_.roleTypeArr;
            if(_loc5_[0] == 0)
            {
               _loc2_ = true;
            }
            else
            {
               _loc2_ = _loc5_.indexOf(_loc3_.toString()) != -1;
            }
         }
         return _loc2_;
      }
      
      public static function isOutmoded(param1:int) : Boolean
      {
         var _loc2_:TaskConfigInfo = TasksXMLInfo.getTaskConfigInfoByID(param1);
         if(_loc2_)
         {
            return _loc2_.isOutmoded;
         }
         return false;
      }
      
      public static function isLevelAcceptable(param1:int, param2:uint = 3) : Boolean
      {
         if(MainManager.actorInfo.lv - TasksXMLInfo.getRoleLevel(param1) < 3)
         {
            return true;
         }
         return false;
      }
      
      public static function isIgnoreInThisClient(param1:int) : Boolean
      {
         var _loc2_:TaskConfigInfo = TasksXMLInfo.getTaskConfigInfoByID(param1);
         if(_loc2_)
         {
            return _loc2_.ignoreClientType == ClientConfig.clientType;
         }
         return false;
      }
      
      public static function setupTaskCompleteCount() : void
      {
         SocketConnection.addCmdListener(CommandID.CHAIN_COMPLETE_COUNT,onChainCompleteCount);
         SocketConnection.send(CommandID.CHAIN_COMPLETE_COUNT);
      }
      
      private static function onChainCompleteCount(param1:SocketEvent) : void
      {
         var _loc5_:uint = 0;
         var _loc6_:uint = 0;
         var _loc7_:CurrentChainTaskInfo = null;
         SocketConnection.removeCmdListener(CommandID.CHAIN_COMPLETE_COUNT,onChainCompleteCount);
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = _loc2_.readUnsignedInt();
            _loc6_ = _loc2_.readUnsignedInt();
            _loc7_ = _masterChainMap.getValue(_loc5_);
            if(_loc7_)
            {
               _loc7_.addCompleteCount(_loc5_,_loc6_);
               _taskCompleteCountMap.add(_loc5_,_loc6_);
            }
            _loc4_++;
         }
      }
      
      public static function getTaskTodayComplereNum(param1:int) : int
      {
         if(_taskCompleteCountMap.containsKey(param1))
         {
            return _taskCompleteCountMap.getValue(param1);
         }
         return 0;
      }
      
      public static function gotoTask(param1:Array) : String
      {
         var _loc4_:String = null;
         var _loc2_:uint = param1.length;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = getTranStr(param1[_loc3_]);
            if(_loc4_ != "")
            {
               CityMap.instance.tranChangeMapByStr(_loc4_);
               return _loc4_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public static function getTranStr(param1:uint) : String
      {
         var _loc3_:Array = null;
         var _loc4_:uint = 0;
         var _loc5_:int = 0;
         var _loc6_:TaskConditionInfo = null;
         if(TasksManager.isCompleted(param1))
         {
            return "";
         }
         var _loc2_:TaskConfigInfo = TasksXMLInfo.getTaskConfigInfoByID(param1);
         if(TasksManager.isAcceptable(param1))
         {
            return "NPC_" + _loc2_.startNpc;
         }
         if(!TasksManager.isReady(param1))
         {
            _loc3_ = _loc2_.condition.conditionList;
            _loc4_ = _loc3_.length;
            _loc5_ = 0;
            while(_loc5_ < _loc4_)
            {
               if(TasksManager.isProcess(param1,_loc5_))
               {
                  _loc6_ = _loc3_[_loc5_];
                  return _loc6_.tran;
               }
               _loc5_++;
            }
         }
         return "NPC_" + _loc2_.endNpc;
      }
      
      public static function getRookieChapterTask(param1:int) : Array
      {
         return _rookieChapterTasks[param1];
      }
      
      public static function getRookieChapterSwap(param1:int) : int
      {
         return _rookieChapterSwaps[param1];
      }
   }
}

