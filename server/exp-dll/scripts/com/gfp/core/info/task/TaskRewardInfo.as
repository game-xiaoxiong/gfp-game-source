package com.gfp.core.info.task
{
   import com.gfp.core.config.xml.ItemXMLInfo;
   
   public class TaskRewardInfo
   {
      
      public var id:uint;
      
      public var name:String;
      
      public var count:uint;
      
      public var role:uint;
      
      public function TaskRewardInfo(param1:XML = null)
      {
         super();
         if(!param1)
         {
            return;
         }
         this.id = param1.@id;
         this.name = param1.@name;
         this.count = param1.@count;
         this.role = param1.@role;
      }
      
      public function toString() : String
      {
         return "id:" + this.id + " 物品名称：" + ItemXMLInfo.getName(this.id) + "  数量：" + this.count;
      }
   }
}

