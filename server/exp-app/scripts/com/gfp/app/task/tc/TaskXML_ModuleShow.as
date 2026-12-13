package com.gfp.app.task.tc
{
   import com.gfp.app.task.TaskXML_Base;
   import com.gfp.core.config.xml.TasksXMLInfo;
   import com.gfp.core.manager.ModuleManager;
   import com.gfp.core.manager.TasksManager;
   import com.gfp.core.ui.alert.TextAlert;
   import com.gfp.core.ui.events.UIEvent;
   
   public class TaskXML_ModuleShow extends TaskXML_Base
   {
      
      private var mNames:Array;
      
      public function TaskXML_ModuleShow()
      {
         super();
      }
      
      override public function setup(param1:uint, param2:uint, param3:String, param4:Boolean) : void
      {
         super.setup(param1,param2,param3,param4);
         this.mNames = param3.split("|");
      }
      
      override protected function addListener() : void
      {
         ModuleManager.event.addEventListener(UIEvent.OPEN_MODULE,this.onOpenModule);
      }
      
      protected function onOpenModule(param1:UIEvent) : void
      {
         // OFFLINE-PATCH(里程碑5)：ModuleShow diag —— 打印模块名与匹配结果
         var _loc2_:int = 0;
         var _matched:Boolean = false;
         var _data:String = String(param1.data);
         flash.external.ExternalInterface.call("__diag","MODSHOW task=" + this._taskID + " open=" + _data + " names=" + this.mNames.join("|"));
         while(_loc2_ < this.mNames.length)
         {
            if(_data.indexOf(this.mNames[_loc2_]) != -1)
            {
               _matched = true;
               this.setComplete();
               break;
            }
            _loc2_++;
         }
         flash.external.ExternalInterface.call("__diag","MODSHOW task=" + this._taskID + " matched=" + _matched);
      }
      
      private function setComplete() : void
      {
         TasksManager.taskProComplete(_taskID,_proID);
         // OFFLINE-PATCH(里程碑5)：条件完成后若整个任务就绪，自动交任务（531 五日豪礼礼品任务直接完成 → 触发 AUTO522）
         if(_taskID == 531 && TasksManager.isReady(_taskID))
         {
            flash.external.ExternalInterface.call("__diag","MODSHOW autoComplete " + _taskID);
            TasksManager.taskComplete(_taskID);
         }
         TextAlert.show(this.getTaskProcName(_taskID,_proID) + " (完成)");
         this.uninit();
      }
      
      private function getTaskProcName(param1:uint, param2:uint) : String
      {
         return TasksXMLInfo.getProDoc(param1,param2);
      }
      
      override public function uninit() : void
      {
         ModuleManager.event.removeEventListener(UIEvent.OPEN_MODULE,this.onOpenModule);
      }
      
      override public function get isComplete() : Boolean
      {
         return TasksManager.getTaskProStatus(_taskID,_proID) == TasksManager.STEP_COMPLETE;
      }
   }
}

