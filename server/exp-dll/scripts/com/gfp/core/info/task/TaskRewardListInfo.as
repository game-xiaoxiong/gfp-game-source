package com.gfp.core.info.task
{
   public class TaskRewardListInfo
   {
      
      public var cash:uint = 0;
      
      public var exp:uint = 0;
      
      public var fixed:Array = new Array();
      
      public var selected:Array = new Array();
      
      public function TaskRewardListInfo(param1:XML = null)
      {
         var _loc4_:XMLList = null;
         super();
         if(param1 == null)
         {
            return;
         }
         var _loc2_:XML = param1.elements("normal")[0];
         if(_loc2_)
         {
            this.exp = _loc2_.@exp;
            this.cash = _loc2_.@cash;
         }
         var _loc3_:XMLList = param1.elements("fixed");
         for each(_loc2_ in _loc3_)
         {
            this.fixed.push(new TaskRewardInfo(_loc2_));
         }
         _loc4_ = param1.elements("selected");
         for each(_loc2_ in _loc4_)
         {
            this.selected.push(new TaskRewardInfo(_loc2_));
         }
      }
      
      public function getStr() : String
      {
         var _loc2_:TaskRewardInfo = null;
         var _loc3_:TaskRewardInfo = null;
         var _loc1_:String = "";
         for each(_loc2_ in this.fixed)
         {
            _loc1_ += "\t\t" + _loc2_.toString() + "\r";
         }
         for each(_loc3_ in this.selected)
         {
            _loc1_ += "\t\t" + _loc3_.toString() + "\r";
         }
         return _loc1_;
      }
   }
}

