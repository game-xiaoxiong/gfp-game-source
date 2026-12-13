package com.gfp.core.info
{
   import com.gfp.core.manager.MainManager;
   import flash.utils.IDataInput;
   
   public class FightTeamMemberInfo
   {
      
      public var officeId:int;
      
      public var contributeExP:int;
      
      public var contributeCoin:int;
      
      public var userInfo:UserInfo;
      
      public function FightTeamMemberInfo(param1:IDataInput)
      {
         var _loc2_:uint = 0;
         var _loc3_:uint = 0;
         super();
         if(param1)
         {
            _loc2_ = param1.readUnsignedInt();
            _loc3_ = param1.readUnsignedInt();
            this.officeId = param1.readUnsignedInt();
            this.officeId == 0 && (this.officeId = 5);
            this.contributeCoin = param1.readUnsignedInt();
            this.contributeExP = param1.readUnsignedInt();
            if(_loc2_ == MainManager.actorInfo.userID && _loc3_ == MainManager.actorInfo.createTime)
            {
               this.userInfo = MainManager.actorInfo;
            }
            else
            {
               this.userInfo = new UserInfo();
               this.userInfo.userID = _loc2_;
               this.userInfo.createTime = _loc3_;
            }
         }
      }
   }
}

