package com.gfp.core.info.task
{
   public class TaskParentInfo
   {
      
      public var fixedArr:Array = new Array();
      
      public var flexibleArr:Array = new Array();
      
      public function TaskParentInfo(param1:String = null)
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         super();
         if(param1 == null || param1 == "")
         {
            return;
         }
         if(param1.indexOf(",") != -1)
         {
            _loc2_ = param1.split(",");
            _loc3_ = 0;
            while(_loc3_ < _loc2_.length)
            {
               if(String(_loc2_[_loc3_]).indexOf("|") == -1)
               {
                  this.fixedArr.push(_loc2_[_loc3_]);
               }
               else
               {
                  this.flexibleArr = String(_loc2_[_loc3_]).split("|");
               }
               _loc3_++;
            }
         }
         else if(param1.indexOf("|") != -1)
         {
            this.flexibleArr = param1.split("|");
         }
         else
         {
            this.fixedArr.push(param1);
         }
      }
   }
}

