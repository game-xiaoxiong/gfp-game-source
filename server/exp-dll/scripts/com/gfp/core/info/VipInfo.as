package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class VipInfo
   {
      
      public var bVip:Boolean;
      
      public var vipLevel:uint;
      
      public var vipDuration:uint;
      
      public var vipExp:uint;
      
      public var isYearVip:Boolean;
      
      public function VipInfo(param1:IDataInput = null)
      {
         var _loc2_:uint = 0;
         super();
         if(param1)
         {
            _loc2_ = param1.readUnsignedInt();
            this.bVip = _loc2_ == 1 || _loc2_ == 3 || _loc2_ == 9;
            this.vipLevel = param1.readUnsignedInt();
            this.vipDuration = param1.readUnsignedInt();
            this.vipExp = param1.readUnsignedInt();
            this.isYearVip = _loc2_ == 9;
         }
      }
      
      public static function readForLogin(param1:IDataInput) : VipInfo
      {
         var _loc2_:VipInfo = new VipInfo();
         var _loc3_:uint = param1.readUnsignedInt();
         _loc2_.bVip = _loc3_ == 1 || _loc3_ == 3 || _loc3_ == 9;
         _loc2_.vipExp = param1.readUnsignedInt();
         _loc2_.vipLevel = param1.readUnsignedInt();
         _loc2_.vipDuration = param1.readUnsignedInt();
         _loc2_.isYearVip = _loc3_ == 9;
         return _loc2_;
      }
      
      public static function updateForUserInfo(param1:UserInfo, param2:VipInfo) : void
      {
         param1.isVip = param2.bVip;
         param1.vipLevel = param2.vipLevel;
         param1.vipExp = param2.vipExp;
         param1.vipDuration = param2.vipDuration;
         param1.isYearVip = param2.isYearVip;
      }
      
      public static function setFroObject(param1:VipInfo, param2:Object) : VipInfo
      {
         param1.bVip = param2["bVip"];
         param1.vipLevel = param2["vipLevel"];
         param1.vipDuration = param2["vipDuration"];
         param1.vipExp = param2["vipExp"];
         param1.isYearVip = param2["isYearVip"];
         return param1;
      }
   }
}

