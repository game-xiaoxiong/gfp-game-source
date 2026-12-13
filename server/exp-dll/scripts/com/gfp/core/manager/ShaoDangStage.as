package com.gfp.core.manager
{
   public class ShaoDangStage
   {
      
      public var stageID:int;
      
      public var minLv:int;
      
      public var diff:int;
      
      public var exe:int;
      
      public var rooms:Vector.<ShaoDangRoom>;
      
      public var hl:int;
      
      public var maxTimes:int;
      
      public var canBuyHL:Boolean;
      
      public var canBuyTimes:Boolean;
      
      public var CountSwapId:int;
      
      public function ShaoDangStage()
      {
         super();
      }
      
      public function setUp(param1:XML) : ShaoDangStage
      {
         this.stageID = param1.@StageId;
         this.minLv = param1.@MinLv;
         this.diff = param1.@Diff;
         this.exe = param1.@exe;
         if(String(param1.@HL) != "")
         {
            this.hl = int(param1.@HL);
         }
         else
         {
            this.hl = 5;
         }
         if(String(param1.@MaxTime) != "")
         {
            this.maxTimes = int(param1.@MaxTime);
         }
         else
         {
            this.maxTimes = -1;
         }
         if(String(param1.@canBuyHL) != "")
         {
            this.canBuyHL = int(param1.@canBuyHL) == 1;
         }
         else
         {
            this.canBuyHL = true;
         }
         this.CountSwapId = parseInt(param1.@CountSwapId);
         if(String(param1.@canBuyTime) != "")
         {
            this.canBuyTimes = int(param1.@canBuyTime) == 1;
         }
         else
         {
            this.canBuyTimes = true;
         }
         this.rooms = new Vector.<ShaoDangRoom>();
         var _loc2_:XMLList = param1.Room;
         for each(param1 in _loc2_)
         {
            this.rooms.push(new ShaoDangRoom().setUp(param1));
         }
         return this;
      }
   }
}

