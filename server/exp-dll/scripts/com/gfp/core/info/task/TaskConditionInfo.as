package com.gfp.core.info.task
{
   public class TaskConditionInfo
   {
      
      public var id:int;
      
      public var name:String;
      
      public var parent:String;
      
      public var process:String;
      
      public var params:String;
      
      public var alert:String;
      
      public var doc:String;
      
      public var visible:String;
      
      public var autoExec:Boolean;
      
      public var skip:String;
      
      public var tran:String;
      
      public var tran2:String;
      
      public var params2:String;
      
      public function TaskConditionInfo(param1:XML = null)
      {
         super();
         if(param1 == null)
         {
            return;
         }
         this.id = parseInt(String(param1.@id));
         this.autoExec = int(param1.@autoExec) == 1;
         this.name = String(param1.@name);
         this.parent = String(param1.@parent);
         this.process = String(param1.@proc);
         this.params = String(param1.@params);
         this.params2 = String(param1.@params2);
         this.alert = String(param1.@alert);
         this.doc = String(param1.@doc);
         this.visible = String(param1.@visible);
         this.skip = String(param1.@skip);
         this.tran = param1.@tran;
         this.tran2 = param1.@tran2;
      }
   }
}

