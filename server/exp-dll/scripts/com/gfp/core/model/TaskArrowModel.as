package com.gfp.core.model
{
   import com.gfp.core.events.TaskEvent;
   import com.gfp.core.info.task.TaskArrowInfo;
   import com.gfp.core.manager.TasksManager;
   import com.gfp.core.ui.ViewSprite;
   import flash.display.MovieClip;
   
   public class TaskArrowModel extends ViewSprite
   {
      
      private var _sprite:MovieClip = new UI_ArrowDirectPanel();
      
      public var startInfo:TaskArrowInfo;
      
      public var endInfo:TaskArrowInfo;
      
      public function TaskArrowModel(param1:XML)
      {
         this.mouseEnabled = false;
         this.mouseChildren = false;
         this.configXml(param1);
         super();
      }
      
      private function configXml(param1:XML) : void
      {
         x = parseInt(param1.@x);
         y = parseInt(param1.@y);
         rotation = parseInt(param1.@direct);
         this.startInfo = new TaskArrowInfo();
         var _loc2_:XML = param1.start[0];
         this.startInfo.type = parseInt(_loc2_.@type);
         this.startInfo.taskId = parseInt(_loc2_.@tid);
         this.startInfo.proId = parseInt(_loc2_.@pid);
         this.endInfo = new TaskArrowInfo();
         var _loc3_:XML = param1.end[0];
         this.endInfo.type = parseInt(_loc3_.@type);
         this.endInfo.taskId = parseInt(_loc3_.@tid);
         this.endInfo.proId = parseInt(_loc3_.@pid);
         this.checkInitStatus();
      }
      
      private function checkInitStatus() : void
      {
         if(!this.isArrowNeedHide())
         {
            if(this.startInfo.type == TaskArrowInfo.ACCEPT)
            {
               if(TasksManager.isAccepted(this.startInfo.taskId))
               {
                  this.show();
               }
            }
            else if(this.startInfo.type == TaskArrowInfo.PROGRESS)
            {
               if(TasksManager.isAccepted(this.startInfo.taskId) && TasksManager.isTaskProComplete(this.startInfo.taskId,this.startInfo.proId))
               {
                  this.show();
               }
            }
            else if(this.startInfo.type == TaskArrowInfo.COMPLETE)
            {
               if(TasksManager.isCompleted(this.startInfo.taskId))
               {
                  this.show();
               }
            }
         }
      }
      
      private function isArrowNeedHide() : Boolean
      {
         if(this.endInfo.type == TaskArrowInfo.ACCEPT)
         {
            if(TasksManager.isAccepted(this.endInfo.taskId))
            {
               return true;
            }
         }
         else if(this.endInfo.type == TaskArrowInfo.PROGRESS)
         {
            if(TasksManager.isAccepted(this.endInfo.taskId) && TasksManager.isTaskProComplete(this.endInfo.taskId,this.endInfo.proId))
            {
               return true;
            }
         }
         else if(this.endInfo.type == TaskArrowInfo.COMPLETE)
         {
            if(TasksManager.isCompleted(this.endInfo.taskId))
            {
               return true;
            }
         }
         return false;
      }
      
      public function show() : void
      {
         addChild(this._sprite);
      }
      
      public function hide() : void
      {
         if(this._sprite.parent == this)
         {
            this.removeChild(this._sprite);
         }
      }
      
      private function get needAccept() : Boolean
      {
         return this.startInfo.type == TaskArrowInfo.ACCEPT || this.endInfo.type == TaskArrowInfo.ACCEPT;
      }
      
      private function get needPro() : Boolean
      {
         return this.startInfo.type == TaskArrowInfo.PROGRESS || this.endInfo.type == TaskArrowInfo.PROGRESS;
      }
      
      private function get needComplete() : Boolean
      {
         return this.startInfo.type == TaskArrowInfo.COMPLETE || this.endInfo.type == TaskArrowInfo.COMPLETE;
      }
      
      override protected function addEvent() : void
      {
         super.addEvent();
         if(this.needPro)
         {
            TasksManager.addListener(TaskEvent.PRO_COMPLETE,this.onTaskProComp);
         }
         if(this.needAccept)
         {
            TasksManager.addListener(TaskEvent.ACCEPT,this.onTaskAccept);
         }
         if(this.needComplete)
         {
            TasksManager.addListener(TaskEvent.COMPLETE,this.onTaskComplete);
         }
      }
      
      override protected function removeEvent() : void
      {
         super.removeEvent();
         if(this.needPro)
         {
            TasksManager.removeListener(TaskEvent.PRO_COMPLETE,this.onTaskProComp);
         }
         if(this.needAccept)
         {
            TasksManager.removeListener(TaskEvent.ACCEPT,this.onTaskAccept);
         }
         if(this.needComplete)
         {
            TasksManager.removeListener(TaskEvent.COMPLETE,this.onTaskComplete);
         }
      }
      
      private function onTaskAccept(param1:TaskEvent) : void
      {
         if(this.startInfo.type == TaskArrowInfo.ACCEPT && this.startInfo.taskId == param1.taskID)
         {
            this.show();
         }
         if(this.endInfo.type == TaskArrowInfo.ACCEPT && this.endInfo.taskId == param1.taskID)
         {
            this.hide();
         }
      }
      
      private function onTaskProComp(param1:TaskEvent) : void
      {
         if(this.startInfo.type == TaskArrowInfo.PROGRESS && this.startInfo.taskId == param1.taskID && this.startInfo.proId == param1.proID)
         {
            this.show();
         }
         if(this.endInfo.type == TaskArrowInfo.PROGRESS && this.endInfo.taskId == param1.taskID && this.endInfo.proId == param1.proID)
         {
            this.hide();
         }
      }
      
      private function onTaskComplete(param1:TaskEvent) : void
      {
         if(this.startInfo.type == TaskArrowInfo.COMPLETE && this.startInfo.taskId == param1.taskID)
         {
            this.show();
         }
         if(this.endInfo.type == TaskArrowInfo.COMPLETE && this.endInfo.taskId == param1.taskID)
         {
            this.hide();
         }
      }
   }
}

