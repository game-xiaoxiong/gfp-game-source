package com.gfp.core.action
{
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   
   public class TimeQueue
   {
      
      private var source:Array;
      
      private var time:int;
      
      private var handle:Function;
      
      private var isRunning:Boolean = false;
      
      private var timeOutId:int = 0;
      
      private var complete:Function;
      
      public function TimeQueue(param1:int, param2:Function, param3:Function)
      {
         super();
         this.source = new Array();
         this.time = param1;
         this.handle = param2;
         this.complete = param3;
      }
      
      public function addQueue(param1:Object) : void
      {
         this.source.push(param1);
         if(this.isRunning)
         {
            if(this.timeOutId == 0)
            {
               this.timeOutId = setTimeout(this.timeout,this.time);
            }
         }
         else
         {
            this.isRunning = true;
            this.exeNext();
         }
      }
      
      private function timeout() : void
      {
         this.exeNext();
      }
      
      private function exeNext() : void
      {
         if(this.timeOutId != 0)
         {
            clearTimeout(this.timeOutId);
            this.timeOutId = 0;
         }
         if(this.source.length > 0)
         {
            this.handle(this.source.shift());
            this.timeOutId = setTimeout(this.timeout,this.time);
         }
         else
         {
            this.isRunning = false;
            this.complete();
         }
      }
      
      public function destory() : void
      {
         if(this.timeOutId != 0)
         {
            clearTimeout(this.timeOutId);
            this.timeOutId = 0;
         }
         this.source.length = 0;
         this.source = null;
      }
   }
}

