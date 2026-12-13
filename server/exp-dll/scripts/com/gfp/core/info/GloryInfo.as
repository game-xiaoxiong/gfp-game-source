package com.gfp.core.info
{
   import com.gfp.core.info.task.TaskRewardInfo;
   
   public class GloryInfo
   {
      
      public var type:int = -1;
      
      public var typeName:String = "";
      
      public var id:uint;
      
      public var name:String = "";
      
      public var badgeID:uint;
      
      public var titleID:uint;
      
      public var point:uint;
      
      public var propType:String = "";
      
      public var desc:String = "";
      
      public var creatTime:uint;
      
      public var current:uint;
      
      public var total:uint;
      
      public var hasGet:Boolean;
      
      public var awards:Vector.<TaskRewardInfo>;
      
      public var iconID:int;
      
      public var effectId:String;
      
      public var labelID:int;
      
      public var awardPos:int = 0;
      
      public var outOfPrint:Boolean;
      
      public function GloryInfo(param1:XML)
      {
         var _loc2_:XMLList = null;
         var _loc3_:XML = null;
         var _loc4_:TaskRewardInfo = null;
         super();
         this.type = uint(param1.parent().@type);
         this.typeName = String(param1.parent().@name);
         this.id = uint(param1.@id);
         this.name = String(param1.@name);
         this.badgeID = uint(param1.@badgeID);
         this.titleID = uint(param1.@titleID);
         this.point = uint(param1.@honorPoint);
         this.propType = String(param1.@propType);
         this.desc = String(param1.describe[0]);
         this.total = uint(param1.@total);
         this.effectId = param1.@effectId;
         this.iconID = int(param1.@iconID);
         this.labelID = int(param1.@labelID);
         this.awardPos = int(param1.@awardPos);
         this.outOfPrint = int(param1.@outOfPrint) > 0;
         if(param1.hasOwnProperty("award"))
         {
            this.awards = new Vector.<TaskRewardInfo>();
            _loc2_ = param1.award[0].item;
            for each(_loc3_ in _loc2_)
            {
               _loc4_ = new TaskRewardInfo(_loc3_);
               this.awards.push(_loc4_);
            }
         }
      }
   }
}

