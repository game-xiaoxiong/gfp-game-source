package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.events.DataEvent;
   import com.gfp.core.events.TaskActionEvent;
   import com.gfp.core.events.data.TaskActionEventParam;
   import com.gfp.core.net.SocketConnection;
   import com.gfp.core.utils.StringConstants;
   import com.gfp.core.utils.TickManager;
   import com.gfp.core.utils.TimeUtil;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.utils.ByteArray;
   import org.taomee.net.SocketEvent;
   
   public class AutoLootManager extends EventDispatcher
   {
      
      private static var _instance:AutoLootManager;
      
      public static const ON_PROCESS:String = "on_process";
      
      public static const LOOT_END:String = "loot_end";
      
      public static const LOOT_CANCELD:String = "loot_end";
      
      public static const LOOT_START:String = "loot_start";
      
      private static const SWAP_ITEM_MAPPING:Object = {10475:2741260};
      
      public static var debugInfoOn:Boolean = false;
      
      public var debugPanel:Sprite;
      
      private var _startTime:Number;
      
      private var _stageId:int;
      
      private var _maxCount:int;
      
      private var _count:int;
      
      private var _difficulty:int;
      
      private var _lootInfos:Array;
      
      private var _duration:Number;
      
      private var _state:int;
      
      private var _traceRecord:Array;
      
      public function AutoLootManager()
      {
         super();
         this._lootInfos = [];
         this._startTime = 0;
         this._traceRecord = [];
      }
      
      public static function get instance() : AutoLootManager
      {
         if(_instance == null)
         {
            _instance = new AutoLootManager();
         }
         return _instance;
      }
      
      public static function convertSwapToItem(param1:uint) : int
      {
         return int(SWAP_ITEM_MAPPING[param1]);
      }
      
      public function get startTime() : Number
      {
         return this._startTime;
      }
      
      public function get isProcessing() : Boolean
      {
         return this._state == 1;
      }
      
      public function get duration() : Number
      {
         return this._duration;
      }
      
      public function get stageId() : int
      {
         return this._stageId;
      }
      
      public function get maxCount() : int
      {
         return this._maxCount;
      }
      
      public function get currentCount() : int
      {
         return this._maxCount - this._count + 1;
      }
      
      public function get count() : int
      {
         return this._count;
      }
      
      public function get leftCombatNum() : int
      {
         return this.maxCount * ShaoDangXMLInfo.getSDStage(this._stageId,this._difficulty).rooms.length - this._lootInfos.length;
      }
      
      public function getAwardInfos() : Array
      {
         return this._lootInfos;
      }
      
      public function start(param1:uint, param2:uint, param3:int, param4:Boolean = false) : void
      {
         this._stageId = param1;
         this._difficulty = param2;
         this._count = param3;
         if(!param4)
         {
            this._maxCount = param3;
         }
         this._startTime = TimeUtil.getServerSecond();
         SocketConnection.addCmdListener(CommandID.AUTO_LOOT_START,this._lootOKHandler);
         SocketConnection.addErrorListener(CommandID.AUTO_LOOT_START,this._lootErrorHandler);
         SocketConnection.send(CommandID.AUTO_LOOT_START,0,param1,param2);
      }
      
      private function _lootErrorHandler(param1:SocketEvent) : void
      {
         SocketConnection.removeErrorListener(CommandID.AUTO_LOOT_START,this._lootErrorHandler);
         SocketConnection.removeCmdListener(CommandID.AUTO_LOOT_START,this._lootOKHandler);
         this._state = 0;
         this._stageId = 0;
         this._difficulty = 0;
         this._count = 0;
         this._maxCount = 0;
         this._startTime = 0;
      }
      
      private function _lootOKHandler(param1:SocketEvent) : void
      {
         this._state = 1;
         SocketConnection.removeErrorListener(CommandID.AUTO_LOOT_START,this._lootErrorHandler);
         SocketConnection.removeCmdListener(CommandID.AUTO_LOOT_START,this._lootOKHandler);
         var _loc2_:ShaoDangStage = ShaoDangXMLInfo.getSDStage(this._stageId,this._difficulty);
         var _loc3_:int = _loc2_.rooms[0].needTime * 1000;
         this._duration = _loc2_.rooms.length * _loc3_ * this._count / 1000;
         TickManager.instance.addRender(this._getResultOnTimer,_loc3_);
         dispatchEvent(new Event(LOOT_START));
      }
      
      private function _getResultOnTimer() : void
      {
         if(debugInfoOn)
         {
            this._traceRecord.push("第" + this.currentCount + "次扫荡开始获取结果,剩余战斗场次" + this.leftCombatNum + "次");
         }
         SocketConnection.addErrorListener(CommandID.AUTO_LOOT_RESULT,this._getResultErrorHandler);
         SocketConnection.addCmdListener(CommandID.AUTO_LOOT_RESULT,this._getResultHandler);
         SocketConnection.send(CommandID.AUTO_LOOT_RESULT);
      }
      
      private function _getResultErrorHandler(param1:SocketEvent) : void
      {
         SocketConnection.removeErrorListener(CommandID.AUTO_LOOT_RESULT,this._getResultErrorHandler);
         SocketConnection.removeCmdListener(CommandID.AUTO_LOOT_RESULT,this._getResultHandler);
         if(debugInfoOn)
         {
            this._traceRecord.push("第" + this.currentCount + "次扫荡获取结果失败,剩余战斗场次" + this.leftCombatNum + "次");
         }
      }
      
      private function _getResultHandler(param1:SocketEvent) : void
      {
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc14_:int = 0;
         var _loc15_:int = 0;
         var _loc16_:String = null;
         SocketConnection.removeErrorListener(CommandID.AUTO_LOOT_RESULT,this._getResultErrorHandler);
         SocketConnection.removeCmdListener(CommandID.AUTO_LOOT_RESULT,this._getResultHandler);
         var _loc2_:ByteArray = param1.data as ByteArray;
         _loc2_.position = 0;
         var _loc3_:Object = {};
         var _loc4_:Boolean = _loc2_.readUnsignedInt() == 1;
         var _loc5_:int = int(_loc2_.readUnsignedInt());
         _loc3_.currentCount = this.currentCount;
         _loc3_.roomId = _loc2_.readUnsignedInt();
         _loc3_.gfd = _loc2_.readUnsignedInt();
         _loc3_.playerExp = _loc2_.readUnsignedInt();
         _loc3_.summonExp = _loc2_.readUnsignedInt();
         var _loc6_:int = int(_loc2_.readUnsignedInt());
         if(_loc6_ > 0)
         {
            _loc3_.items = {};
         }
         _loc9_ = 0;
         while(_loc9_ < _loc6_)
         {
            _loc7_ = int(_loc2_.readUnsignedInt());
            _loc8_ = int(_loc2_.readUnsignedInt());
            _loc3_.items[_loc7_] = _loc8_;
            _loc9_++;
         }
         var _loc10_:int = int(_loc2_.readUnsignedInt());
         if(_loc10_ > 0)
         {
            _loc3_.items = _loc3_.items || {};
         }
         _loc9_ = 0;
         while(_loc9_ < _loc10_)
         {
            _loc11_ = convertSwapToItem(_loc2_.readUnsignedInt());
            _loc12_ = int(_loc2_.readUnsignedInt());
            if(_loc11_ > 0)
            {
               _loc3_.items[_loc11_] = _loc12_;
            }
            _loc9_++;
         }
         var _loc13_:int = int(_loc2_.readUnsignedInt());
         if(_loc13_ > 0)
         {
            _loc3_.monsters = _loc3_.monsters || [];
         }
         _loc9_ = 0;
         while(_loc9_ < _loc13_)
         {
            _loc14_ = int(_loc2_.readUnsignedInt());
            _loc15_ = int(_loc2_.readUnsignedInt());
            _loc3_.monsters[_loc14_] = _loc15_;
            _loc9_++;
         }
         if(_loc3_.monsters)
         {
            for(_loc16_ in _loc3_.monsters)
            {
               TasksManager.dispatchActionEvent(TaskActionEvent.TASK_AUTO_LOOT_MONSTER_WANTED,new TaskActionEventParam([_loc16_,_loc3_.monsters[_loc16_]]));
            }
         }
         TasksManager.dispatchActionEvent(TaskActionEvent.TASK_TOLLGATE_PASSED,String(_loc5_));
         TasksManager.dispatchActionEvent(TaskActionEvent.TASK_TOLLGATE_DIFFICLTY,_loc5_ + StringConstants.SIGN + this._difficulty);
         this._lootInfos.push(_loc3_);
         if(debugInfoOn)
         {
            this._traceRecord.push("第" + this.currentCount + "次扫荡第" + _loc3_.roomId + "场战斗获取结果成功,是否结束:" + (_loc4_ ? "是" : "否") + "。是否完全结束:" + (_loc4_ && this._count == 1 ? "是" : "否"));
         }
         if(_loc4_)
         {
            TickManager.instance.removeRender(this._getResultOnTimer);
            if(this._count > 1)
            {
               --this._count;
               this.start(this._stageId,this._difficulty,this._count,true);
               dispatchEvent(new DataEvent(ON_PROCESS,_loc3_));
            }
            else
            {
               this._state = 2;
               dispatchEvent(new Event(LOOT_END));
               this._lootInfos.length = 0;
               this._traceRecord.length = 0;
               this._stageId = 0;
               this._count = 0;
               this._maxCount = 0;
               this._duration = 0;
               this._difficulty = 0;
               this._startTime = 0;
            }
         }
         else
         {
            dispatchEvent(new DataEvent(ON_PROCESS,_loc3_));
         }
      }
      
      public function finishAll() : void
      {
      }
      
      public function cancel() : void
      {
         if(debugInfoOn)
         {
            this._traceRecord.push("第" + this.currentCount + "次扫荡尝试取消扫荡,剩余战斗场次" + this.leftCombatNum + "次");
         }
         SocketConnection.addErrorListener(CommandID.AUTO_LOOT_START,this._cancelErrorHandler);
         SocketConnection.addCmdListener(CommandID.AUTO_LOOT_START,this._cancelOKHandler);
         SocketConnection.send(CommandID.AUTO_LOOT_START,0,0,0);
      }
      
      private function _cancelErrorHandler(param1:SocketEvent) : void
      {
         SocketConnection.removeErrorListener(CommandID.AUTO_LOOT_START,this._cancelErrorHandler);
         SocketConnection.removeCmdListener(CommandID.AUTO_LOOT_START,this._cancelOKHandler);
         if(debugInfoOn)
         {
            this._traceRecord.push("第" + this.currentCount + "取消扫荡失败,剩余战斗场次" + this.leftCombatNum + "次");
         }
      }
      
      private function _cancelOKHandler(param1:SocketEvent) : void
      {
         TickManager.instance.removeRender(this._getResultOnTimer);
         SocketConnection.removeErrorListener(CommandID.AUTO_LOOT_START,this._cancelErrorHandler);
         SocketConnection.removeCmdListener(CommandID.AUTO_LOOT_START,this._cancelOKHandler);
         if(debugInfoOn)
         {
            this._traceRecord.push("第" + this.currentCount + "取消扫荡成功,剩余战斗场次" + this.leftCombatNum + "次");
         }
         this._state = this._lootInfos.length > 0 ? 2 : 0;
         this._stageId = 0;
         this._count = 0;
         this._maxCount = 0;
         this._duration = 0;
         this._difficulty = 0;
         this._startTime = 0;
         if(this._lootInfos.length > 0)
         {
            dispatchEvent(new Event(LOOT_END));
         }
         else
         {
            dispatchEvent(new Event(LOOT_CANCELD));
         }
         this._lootInfos.length = 0;
         this._traceRecord.length = 0;
      }
      
      public function claimed() : void
      {
         this._state = 0;
      }
      
      public function get state() : int
      {
         return this._state;
      }
      
      public function get difficulty() : int
      {
         return this._difficulty;
      }
      
      public function get traceRecord() : Array
      {
         return this._traceRecord;
      }
   }
}

