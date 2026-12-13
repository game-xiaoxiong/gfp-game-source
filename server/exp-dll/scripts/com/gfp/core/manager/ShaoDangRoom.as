package com.gfp.core.manager
{
   import com.gfp.core.info.dailyActivity.RewardInfo;
   
   public class ShaoDangRoom
   {
      
      public var id:int;
      
      public var monster:Array;
      
      public var needTime:int;
      
      public var rewards:Vector.<RewardInfo>;
      
      public function ShaoDangRoom()
      {
         super();
      }
      
      public function setUp(param1:XML) : ShaoDangRoom
      {
         var _loc3_:RewardInfo = null;
         this.id = param1.@id;
         this.needTime = param1.@NeedTime;
         this.monster = String(param1.@Monster).split(" ");
         this.rewards = new Vector.<RewardInfo>();
         var _loc2_:XMLList = param1.Reward;
         for each(param1 in _loc2_)
         {
            _loc3_ = new RewardInfo();
            _loc3_.type = int(param1.@give_type);
            _loc3_.id = int(param1.@give_id);
            _loc3_.count = int(param1.@count);
            _loc3_.name = String(param1.@Name);
            _loc3_.roleType = int(param1.@role_type);
            _loc3_.gid = uint(param1.@Gid);
            this.rewards.push(_loc3_);
         }
         return this;
      }
   }
}

