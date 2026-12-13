package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class NicknameChangeInfo
   {
      
      private var _userId:uint;
      
      private var _createTime:uint;
      
      private var _nickName:String;
      
      public function NicknameChangeInfo(param1:IDataInput)
      {
         super();
         this._userId = param1.readUnsignedInt();
         this._createTime = param1.readUnsignedInt();
         this._nickName = param1.readUTFBytes(16);
      }
      
      public function get userId() : uint
      {
         return this._userId;
      }
      
      public function get createTime() : uint
      {
         return this._createTime;
      }
      
      public function get nickName() : String
      {
         return this._nickName;
      }
   }
}

