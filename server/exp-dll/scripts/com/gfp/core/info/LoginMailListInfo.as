package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class LoginMailListInfo
   {
      
      public var mailList:Array;
      
      public function LoginMailListInfo(param1:IDataInput)
      {
         super();
         this.mailList = new Array();
         var _loc2_:uint = param1.readUnsignedInt();
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            this.mailList.push(new LoginMailInfo(param1));
            _loc3_++;
         }
      }
      
      public function getMailList() : Array
      {
         return this.mailList.sort(this.sortOnDate);
      }
      
      private function sortOnDate(param1:LoginMailInfo, param2:LoginMailInfo) : Number
      {
         var _loc3_:uint = param1.mailTime;
         var _loc4_:uint = param2.mailTime;
         if(_loc3_ > _loc4_)
         {
            return -1;
         }
         if(_loc3_ < _loc4_)
         {
            return 1;
         }
         return 0;
      }
   }
}

